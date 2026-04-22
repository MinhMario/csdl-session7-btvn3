-- NOT IN: Chạy subquery → lấy toàn bộ danh sách 5 triệu student_id ra → so sánh từng cái.
-- NOT EXISTS: Với mỗi student, tìm thấy 1 row khớp là dừng ngay (short-circuit) → không cần quét hết.

SELECT * FROM Student s
WHERE NOT EXISTS(
	SELECT student_id FROM Payment p
	WHERE s.student_id=p.student_id AND YEAR(p.payment_date)=2024
);