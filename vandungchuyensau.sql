-- BÀI TẬP: LOGIC GÁN ĐƠN TỰ ĐỘNG (DRIVER MATCHING)
-- 
-- 1. Phân tích sắp xếp đa tầng:
--    - Ưu tiên 1: Khoảng cách (distance_km) càng nhỏ càng tốt -> ASC (Tăng dần).
--    - Ưu tiên 2: Nếu khoảng cách bằng nhau, ai điểm cao hơn thắng -> DESC (Giảm dần). 
-- Kiểm tra tính hợp lệ: Sử dụng câu lệnh if (min_trust_score < 0).
-- bẫy dữ liệu : Nếu điểm âm, hệ thống sẽ tự động gán lại giá trị mặc định an toàn 
--               (ví dụ: 80) hoặc trả về lỗi thông báo cho Admin.

SELECT  * FROM Drivers 
WHERE status = 'AVAILABLE' AND trust_core >= 80 
ORDER BY 
	distance_km ASC, 
    trust_score DESC ;  