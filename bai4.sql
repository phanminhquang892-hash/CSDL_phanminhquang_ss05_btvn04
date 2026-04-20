-- cách 1 dùng or
select order_id, status, reason
from orders
where reason = 'KHACH_HUY'
   or reason = 'QUAN_DONG_CUA'
   or reason = 'KHONG_CO_TAI_XE'
   or reason = 'BOM_HANG';
   
-- cách 2 dùng in
select order_id, status, reason
from orders
where reason in (
  'KHACH_HUY','QUAN_DONG_CUA','KHONG_CO_TAI_XE','BOM_HANG'
);

/*
Tiêu chí			OR								IN
Code 			 Dài, lặp lại nhiều				 Ngắn, rõ ràng
lý do nhiều	 	Viết rất dài, khó quản lý		 Chỉ thêm vào list
Hiệu năng	 	tương đương				 		 tương đương

if list_reason is empty then
    return []   
end if

Cần kiểm tra mảng đầu vào ở tầng Backend để tránh tạo câu lệnh IN () 
gây lỗi cú pháp; đồng thời sử dụng toán tử IN giúp câu lệnh ngắn gọn, 
dễ mở rộng và phù hợp với danh sách điều kiện động
*/

