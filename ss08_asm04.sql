create or replace procedure calculate_discount (
	p_id int,
	out p_final_price numeric(10,2)
)
language plpgsql
as $$
	-- Lấy price và discount_percent của sản phẩm
declare 
	v_price numeric(10,2);
	v_discount_percent int;
begin 
	select price, discount_percent
	into v_price, v_discount_percent
	from products
	where id = p_id;

	-- Nếu phần trăm giảm giá > 50, thì giới hạn chỉ còn 50%
	if v_discount_percent > 50 then
		v_discount_percent := 50;
	end if;
	
	-- Tính giá sau giảm
	p_final_price := v_price - (v_price * v_discount_percent / 100);

	-- Cập nhật lại cột price trong bảng products thành giá sau giảm
	update products
	set price = p_final_price
	where id = p_id;
end;
$$;

do $$
declare
	p_final_price numeric(10,2);
begin 
	call calculate_discount(2, p_final_price);
	raise notice 'Giá sau giảm: %',p_final_price;
end;
$$;
