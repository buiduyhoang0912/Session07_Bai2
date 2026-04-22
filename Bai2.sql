/*
lỗi Syntax: "Every derived table must have its own alias" là lỗi chưa có bí danh , chỉ cần thêm bí danh cho from là được
*/
-- thực thi
select sum(total_spent)
from(
	select sutudent_id , sum(amount) as total_spent
	from payments
	group by student_id
	having sum(amount) > 100000
) as c