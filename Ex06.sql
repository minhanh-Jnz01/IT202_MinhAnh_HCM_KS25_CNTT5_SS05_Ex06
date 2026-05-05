-- Or có độ ưu tiên thấp hơn And  ví dụ như A and B or C
-- vậy chỉ cần C đúng thì trả về true toàn bộ nên nếu muốn 
-- khóa chặt bẫy nên dùng () để nhóm.

-- Công thức offset = (page -1) * pagesize
-- Nếu page == null hoặc NaN -> page = 1
-- nếu page <= 0 -> = 1
-- nếu pagesize <= 0 thì nên gáng mặc định

select *,
case 
 when  total_amount > 4000000 then 'Nguy hiểm'
 else 'Bình thường'
 end as Alert_Level
 from orders
 where total_amount between 2000000 and 5000000
and  status != 'CANCELLED'
and ( note like 'gấp%'
 or user_id is null
)
order by total_amount desc 
limit 20 offset 40;
 