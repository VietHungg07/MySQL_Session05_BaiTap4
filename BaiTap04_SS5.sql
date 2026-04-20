/*
Tiêu chí			         	Dùng OR	  						Dùng IN
Code sạch				Dài, rối khi nhiều điều kiện		Ngắn gọn, dễ đọc
Khả năng mở rộng		Thêm 20 nguyên nhân = viết 20 OR	Chỉ cần thêm vào list
Hiệu năng SQL Engine	Có thể kém hơn khi nhiều OR			Tối ưu hơn (engine thường convert thành lookup set)

*/
--  giải pháp 1:
SELECT *
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';
-- giải pháp 2:
SELECT *
FROM Orders
WHERE reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);