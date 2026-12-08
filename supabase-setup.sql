-- ============================================================
--  하이아칸 · 히코네가족 홈페이지 — Supabase 설정 스크립트
--  Supabase 대시보드 → SQL Editor 에 이 파일 전체를 붙여넣고 RUN 하세요.
--  (테이블 하나 + 접근 정책만 만듭니다. 여러 번 실행해도 안전합니다.)
-- ============================================================

-- 1) 파티 / 공략 / 자유게시판 글을 모두 담는 테이블
create table if not exists public.club_items (
  id         text        primary key,
  kind       text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now()
);

-- kind 값: 'party' | 'guide' | 'free' | 'notice' | 'poll' | 'raffle' | 'stats'(방문자 수 통계 행 site-stats-visits)

create index if not exists club_items_kind_idx
  on public.club_items (kind);

create index if not exists club_items_updated_at_idx
  on public.club_items (updated_at desc);

-- 2) RLS(행 수준 보안) 켜기
alter table public.club_items enable row level security;

-- 3) 로그인 없는 클럽원(anon)도 읽고 쓰게 허용
drop policy if exists "club_items_anon_select" on public.club_items;
create policy "club_items_anon_select"
  on public.club_items for select
  to anon
  using (true);

drop policy if exists "club_items_anon_insert" on public.club_items;
create policy "club_items_anon_insert"
  on public.club_items for insert
  to anon
  with check (true);

drop policy if exists "club_items_anon_update" on public.club_items;
create policy "club_items_anon_update"
  on public.club_items for update
  to anon
  using (true)
  with check (true);

drop policy if exists "club_items_anon_delete" on public.club_items;
create policy "club_items_anon_delete"
  on public.club_items for delete
  to anon
  using (true);

-- 4) 권한 부여 (Supabase 기본값과 같지만 명시해 둡니다)
grant select, insert, update, delete on public.club_items to anon;
grant select, insert, update, delete on public.club_items to authenticated;

-- ============================================================
--  확인용: 테이블이 만들어졌는지 보기
-- ============================================================
-- select kind, count(*) from public.club_items group by kind;
