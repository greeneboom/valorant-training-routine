create table routines (
  user_id uuid primary key references auth.users on delete cascade,
  data jsonb not null
);
alter table routines enable row level security;
create policy "own routine" on routines for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
grant select, insert, update on routines to authenticated;
