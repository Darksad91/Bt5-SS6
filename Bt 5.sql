-- 1. Bẫy dữ liệu logic (NOT IN vs NULL):
-- Trong toán học SQL, `NULL` mang ý nghĩa là "Không xác định" (Unknown). Khi bạn sử dụng `NOT IN (A, B, NULL)`, cơ sở dữ liệu sẽ diễn dịch thành một chuỗi mệnh đề AND: `(room_id != A) AND (room_id != B) AND (room_id != NULL)`. 
-- Điểm chết người nằm ở chỗ: mọi phép so sánh với `NULL` (`!= NULL` hay `= NULL`) đều không trả về `TRUE` hay `FALSE`, mà trả về `UNKNOWN`. Vì có một điều kiện `UNKNOWN` trong chuỗi `AND`, toàn bộ mệnh đề `WHERE` sẽ thất bại (không bao giờ đạt `TRUE`). Kết quả là hệ thống trả về 0 dòng.

-- 2. Thiết kế giải pháp an toàn:
-- Hướng 1 (Sửa Subquery): Thêm điều kiện loại trừ NULL ngay trong truy vấn con: `WHERE room_id NOT IN (SELECT room_id FROM Bookings WHERE room_id IS NOT NULL)`.
-- Hướng 2 (Dùng LEFT JOIN / NOT EXISTS): Đây là cách tiếp cận "Anti-Join" chuẩn mực và tối ưu hơn. Ta lấy toàn bộ phòng ghép với bảng đặt phòng. Những phòng chưa từng được đặt sẽ không có dữ liệu ghép nối tương ứng (mang giá trị NULL ở bảng Bookings).

-- 3. Code hoàn chỉnh (Sử dụng LEFT JOIN):

SELECT 
    r.room_id, 
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;