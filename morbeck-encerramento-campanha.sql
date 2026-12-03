-- Encerramento de campanha + histórico de contatos
-- Power Fit e Morbeck de uma vez. Pode rodar mais de uma vez sem problema.

-- Power Fit
alter table powerfit_campanhas add column if not exists fechamento jsonb;
alter table powerfit_campanhas add column if not exists encerrada_em bigint;
alter table powerfit_campanhas add column if not exists encerrada_por text;
alter table powerfit_campanha_cards add column if not exists origem_campanha_id text;
alter table powerfit_campanha_cards add column if not exists origem_campanha_nome text;
alter table powerfit_campanha_cards add column if not exists movido_em bigint;
alter table powerfit_campanha_interacoes add column if not exists registrado_por text;

-- Morbeck
alter table morbeck_campanhas add column if not exists fechamento jsonb;
alter table morbeck_campanhas add column if not exists encerrada_em bigint;
alter table morbeck_campanhas add column if not exists encerrada_por text;
alter table morbeck_campanha_cards add column if not exists origem_campanha_id text;
alter table morbeck_campanha_cards add column if not exists origem_campanha_nome text;
alter table morbeck_campanha_cards add column if not exists movido_em bigint;
alter table morbeck_campanha_interacoes add column if not exists registrado_por text;

notify pgrst, 'reload schema';
