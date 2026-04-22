CREATE DATABASE btvn01_ss07;
USE btvn01_ss07;

/*
LỖI: Subquery returns more than 1 row
"=" chỉ so sánh 1 giá trị (scalar)
Subquery trả về nhiều dòng -> thành tập hợp (set)
=> scalar = set (sai) -> gây lỗi
- Cách sửa:
Dùng IN để so sánh với nhiều giá trị
price IN (SELECT price FROM Courses WHERE instructor_id = 5)
*/

-- Cách sửa đúng (Thực thi). Dùng IN thay vì '='
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);