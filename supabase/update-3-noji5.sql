-- =========================================================
--  업데이트 #3 : 노지감귤 5kg (20,000원) 상품 추가
--  SQL Editor 에서 Run 하세요. (주문·비밀번호·품절 상태는 그대로예요)
-- =========================================================

insert into public.products (id, name, price, sort) values
  ('noji5', '노지감귤 5kg', 20000, 2)
on conflict (id) do update set name = excluded.name, price = excluded.price, sort = excluded.sort;

-- 목록 순서 정리 (노지감귤 10kg → 5kg → 황금향)
update public.products set sort = 3 where id = 'small5';
update public.products set sort = 4 where id = 'home5';
update public.products set sort = 5 where id = 'gift5';
