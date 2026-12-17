create table if not exists public.profiles (
  username text primary key,
  display_name text not null,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

grant select, insert on table public.profiles to anon, authenticated;

drop policy if exists "Public can read profile names" on public.profiles;
create policy "Public can read profile names"
  on public.profiles for select
  to anon, authenticated
  using (true);

drop policy if exists "Public can create or update profile names" on public.profiles;
create policy "Public can create or update profile names"
  on public.profiles for insert
  to anon, authenticated
  with check (true);
