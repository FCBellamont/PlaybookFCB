-- Einmalig im Supabase SQL Editor ausführen
create table if not exists protokoll_abschnitte (
  id bigint generated always as identity primary key,
  datei text not null,
  datum date,
  art text not null default 'Sonstige',
  nr int not null,
  text text not null
);
create index if not exists protokoll_datei_idx on protokoll_abschnitte (datei, nr);

alter table protokoll_abschnitte enable row level security;
create policy "Vorstand liest" on protokoll_abschnitte for select to authenticated using (true);
create policy "Vorstand schreibt" on protokoll_abschnitte for insert to authenticated with check (true);
create policy "Vorstand löscht" on protokoll_abschnitte for delete to authenticated using (true);

-- Danach: Authentication > Users > "Add user" für jedes Vorstandsmitglied (E-Mail + Passwort)
-- Und unter Authentication > Providers > Email die Selbstregistrierung ausschalten ("Allow new users to sign up").
