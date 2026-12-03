-- Solista: run this once in Supabase (SQL Editor > New query > Run).
-- Players have only a name (no password). Anyone with the app can read
-- and add players and sessions, but nobody can edit or delete them from the app.

create table if not exists players (
  name text primary key check (char_length(name) between 1 and 30),
  created_at timestamptz not null default now()
);

create table if not exists sessions (
  id bigint generated always as identity primary key,
  player text not null references players(name) on delete cascade,
  exercise text not null,
  bpm int not null check (bpm between 20 and 300),
  score int not null check (score between 0 and 100),
  hits int not null,
  total int not null,
  mean_ms int,
  played_at timestamptz not null default now()
);

create index if not exists sessions_player_time on sessions (player, played_at desc);

alter table players enable row level security;
alter table sessions enable row level security;

create policy "anyone reads players" on players for select to anon using (true);
create policy "anyone adds players" on players for insert to anon with check (true);
create policy "anyone reads sessions" on sessions for select to anon using (true);
create policy "anyone adds sessions" on sessions for insert to anon with check (true);
