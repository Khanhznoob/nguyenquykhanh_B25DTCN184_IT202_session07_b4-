-- Trong SQL, NULL không phải là 0, cũng không phải rỗng, nó là Unknown . trong where thì những gì là TRUE mới được hiển thị Vì kết quả luôn trả về UNKNOWN nên không có dòng nào thỏa mãn điều kiện. Đó là lý do tại sao tập hợp trả về bị rỗng!
-- Mệnh đề cần vá: WHERE course_id IS NOT NULL

SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL
);