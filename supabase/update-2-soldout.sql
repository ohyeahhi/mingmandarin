-- =========================================================
--  업데이트 #2 : 관리자 페이지에서 품절 켜고 끄기 + 황금향 3종 품절 처리
--  SQL Editor 에서 Run 하세요. (비밀번호·주문 데이터는 그대로예요)
-- =========================================================

create or replace function public.admin_set_sold_out(p_password text, p_id text, p_sold_out boolean) returns jsonb
language plpgsql security definer set search_path = public as $$
begin
  perform mm_check_admin(p_password);
  update products set sold_out = coalesce(p_sold_out, false) where id = p_id;
  if not found then raise exception '상품을 찾지 못했어요: %', p_id; end if;
  return jsonb_build_object('ok', true, 'soldOut', coalesce((select jsonb_agg(id) from products where sold_out), '[]'::jsonb));
end $$;

grant execute on function public.admin_set_sold_out(text, text, boolean) to anon, authenticated;

-- 황금향 3종 품절 (다시 팔 때는 관리자 페이지 '상품별 주문'에서 [판매중]으로 바꾸면 돼요)
update public.products set sold_out = true where id in ('small5', 'home5', 'gift5');
