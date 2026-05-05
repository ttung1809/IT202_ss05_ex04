-- Giải pháp 1: Sử dụng liên tiếp các toán tử = kết hợp với logic OR
-- Nhận vào danh sách nguyên nhân thất bại, trả về các đơn hàng không thành công

SELECT *
FROM Orders
WHERE cancel_reason = 'KHACH_HUY'
   OR cancel_reason = 'QUAN_DONG_CUA'
   OR cancel_reason = 'KHONG_CO_TAI_XE'
   OR cancel_reason = 'BOM_HANG';
   
   -- Giải pháp 2: Sử dụng toán tử tập hợp IN (...)
-- Gọn hơn, dễ mở rộng khi thêm nguyên nhân mới

SELECT *
FROM Orders
WHERE cancel_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');