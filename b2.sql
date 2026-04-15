-- Phân tích logic:
--  Vấn đề đầu tiên nằm ở tính toàn vẹn dữ liệu của cột Email. 
-- Việc cho phép NULL và thiếu ràng buộc UNIQUE sẽ khiến hệ thống gặp rủi ro lớn khi khách hàng đăng ký mà không có phương thức liên lạc, hoặc nhiều tài khoản dùng chung một email, gây hỗn loạn khi gửi thông báo đơn hàng.

-- Tiếp theo là cột Age, việc sử dụng kiểu INT mà không có ràng buộc kiểm soát (CHECK hoặc UNSIGNED) cho phép dữ liệu âm lọt vào hệ thống (ví dụ: tuổi = -5), gây sai lệch cho các báo cáo thống kê khách hàng.
-- Cuối cùng, tương tự như bảng sản phẩm, việc thiếu AUTO_INCREMENT tại CustomerID sẽ làm tăng độ phức tạp cho mã nguồn ứng dụng và dễ dẫn đến lỗi trùng lặp mã khách hàng trong môi trường có nhiều người đăng ký cùng lúc.


use bt;
create table `customers`(
	customerID int primary key,
    fullName varchar(100),
    email varchar(100),
    age int
);

alter table `customers`
modify column customerID int auto_increment,
modify column fullName varchar(100) not null,
modify column email varchar(100) not null unique,
modify column age int check(age > 0 ),
add column created_at timestamp default current_timestamp;



