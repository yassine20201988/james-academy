-- JAMES Academy — schéma Supabase
-- À exécuter une seule fois dans : Supabase Dashboard → SQL Editor → New query → Run

-- Table : une ligne par utilisateur, toute la progression en JSON
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Sécurité niveau ligne : chacun ne lit et n'écrit QUE sa propre ligne
alter table public.profiles enable row level security;

drop policy if exists "own row select" on public.profiles;
drop policy if exists "own row insert" on public.profiles;
drop policy if exists "own row update" on public.profiles;

create policy "own row select" on public.profiles
  for select using (auth.uid() = id);
create policy "own row insert" on public.profiles
  for insert with check (auth.uid() = id);
create policy "own row update" on public.profiles
  for update using (auth.uid() = id) with check (auth.uid() = id);
