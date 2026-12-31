create table if not exists public.learning_submissions (
  id uuid primary key default gen_random_uuid(),
  entry_type text not null check (entry_type in ('quiz', 'reflection', 'examiner')),
  respondent_name text not null default '' check (char_length(respondent_name) <= 100),
  role text not null default '' check (role in ('', 'Penguji 1', 'Penguji 2')),
  status text not null default '' check (status in ('', 'Berhasil', 'Sebagian berhasil', 'Belum berhasil')),
  score integer check (score is null or score between 0 and 100),
  positives text not null default '' check (char_length(positives) <= 2000),
  issues text not null default '' check (char_length(issues) <= 2000),
  suggestions text not null default '' check (char_length(suggestions) <= 2000),
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

alter table public.learning_submissions enable row level security;

revoke all on public.learning_submissions from anon, authenticated;
grant insert on public.learning_submissions to anon, authenticated;
grant select on public.learning_submissions to authenticated;

drop policy if exists "Anyone can submit learning feedback" on public.learning_submissions;
create policy "Anyone can submit learning feedback"
  on public.learning_submissions
  for insert
  to anon, authenticated
  with check (true);

drop policy if exists "Only Nayla can view submissions" on public.learning_submissions;
create policy "Only Nayla can view submissions"
  on public.learning_submissions
  for select
  to authenticated
  using (lower(coalesce(auth.jwt() ->> 'email', '')) = 'nayla.assiffas@gmail.com');
