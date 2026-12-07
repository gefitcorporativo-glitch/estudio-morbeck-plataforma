-- RODAR NO SUPABASE DA RETENÇÃO (projeto xpvedihpejivnkssryhc), SQL Editor.
-- Dá aos logins de gestão da Morbeck (Nelson e Thaíse) um perfil de treinador(a) e de consultor(a)
-- com o MESMO login. O login continua entrando como gestor; estes perfis só servem para
-- montar planners como treinador(a) e usar o Painel de vendas como consultor(a).
-- Não mexe em RLS. Pode rodar mais de uma vez sem duplicar.

insert into treinadores (user_id, academia_id, nome, email, tipo)
select g.user_id, g.academia_id, g.nome || ' (gestor)', u.email, 'gestor'
from gestores g
join auth.users u on u.id = g.user_id
where u.email in ('nr.morbeck@gefit.com.br', 'thaise@morbeck.com.br')
  and not exists (select 1 from treinadores t where t.user_id = g.user_id);

insert into consultores (user_id, academia_id, nome, email, ativo)
select g.user_id, g.academia_id, g.nome || ' (gestor)', u.email, true
from gestores g
join auth.users u on u.id = g.user_id
where u.email in ('nr.morbeck@gefit.com.br', 'thaise@morbeck.com.br')
  and not exists (select 1 from consultores c where c.user_id = g.user_id);

-- Conferência: devem aparecer 2 linhas em cada.
select 'treinador' as perfil, nome, email, tipo::text from treinadores where tipo = 'gestor'
union all
select 'consultor', nome, email, ativo::text from consultores where nome like '%(gestor)';
