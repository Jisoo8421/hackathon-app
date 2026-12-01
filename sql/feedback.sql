create table public.feedback (
  id bigint generated always as identity primary key,
  nickname text not null,
  body text not null,
  created_at timestamptz not null default now()
);

grant select, insert, delete on public.feedback to anon;

revoke delete on public.feedback from anon;

grant select, insert, delete on public.feedback to authenticated;

alter table public.feedback enable row level security;

create policy "누구나 피드백을 읽는다" on public.feedback
  for select to anon, authenticated
  using (true);

create policy "누구나 피드백을 남긴다" on public.feedback
  for insert to anon, authenticated
  with check (true);

create policy "주인만 피드백을 지운다" on public.feedback
  for delete to authenticated
  using ((select auth.uid()) = '비밀');

select id, email from auth.users;
