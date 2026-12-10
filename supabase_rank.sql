-- 블록 탈출 랭킹 표 (도쿠팡과 같은 Supabase 프로젝트에 한 번만 실행)
create table if not exists public.block_escape_rank (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 10),
  device text not null check (char_length(device) between 4 and 40),
  cleared int not null check (cleared between 0 and 50),
  stars int not null check (stars between 0 and 150),
  moves int not null check (moves >= 0)
);
alter table public.block_escape_rank enable row level security;
create policy "block_escape_rank read" on public.block_escape_rank for select to anon using (true);
create policy "block_escape_rank insert" on public.block_escape_rank for insert to anon with check (true);
create index if not exists block_escape_rank_order on public.block_escape_rank (cleared desc, stars desc, moves asc, created_at asc);
