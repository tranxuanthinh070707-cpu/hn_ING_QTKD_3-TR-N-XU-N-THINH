-- Câu 1. Tạo CSDL và các bảng 
-- Viết lệnh tạo một CSDL mới tên là QuanLyPhongGym và sử dụng nó.
-- Tạo 3 bảng dưới đây với đầy đủ các cột, kiểu dữ liệu và ràng buộc. Trong đó bảng DangKy là thực thể yếu (ghi nhận việc hội viên đăng ký các lớp học). 
create database QuanLyPhongGym;
USE QuanLyPhongGym;
 create table HoiVien (
 MaHV VARCHAR(10) PRIMARY KEY,
HoTen VARCHAR(100) NOT NULL,
NgaySinh DATE,
GioiTinh ENUM('Nam', 'Nu'),
SoDienThoai VARCHAR(15)UNIQUE
 );

create table LopHoc (
MaLop VARCHAR(10) PRIMARY KEY ,
TenLop VARCHAR(100) NOT NULL,
LichHoc VARCHAR(100), 
HocPhi DECIMAL(10, 2)
);

create table DangKy (
MaHV  VARCHAR(10) , 
MaLop VARCHAR(10), 
NgayDangKy DATE,
TrangThai ENUM('DaThanhToan', 'ChuaThanhToan'), 
PRIMARY KEY  ( MaHV, MaLop ),
FOREIGN KEY (MaHV) REFERENCES HoiVien(MaHV),
FOREIGN KEY (MaLop) REFERENCES LopHoc(MaLop)



);


-- Câu 2: Thêm dữ liệu 
-- Viết các lệnh để thêm dữ liệu mẫu vào 3 bảng như sau:


insert into HoiVien
values
('HV01', 'Nguyen Van A', '1995-01-10', 'Nam', '0901111111'),
('HV02', 'Tran Thi B', '1998-05-20', 'Nu', '0902222222'),
('HV03', 'Le Van C', '1992-08-15', 'Nam', '0903333333'),
('HV04', 'Pham Thi D', '2000-12-01', 'Nu', '0904444444'),
('HV05', 'Hoang Van E', '1996-03-30', 'Nam', '0905555555');

insert into LopHoc
values
('L01', 'Yoga Co Ban', '2-4-6 18h', 500000),
('L02', 'Boxing Pro', '3-5-7 19h', 1000000),
('L03', 'Cardio Hiem', 'CN 09h', 200000);

insert into DangKy
values
('HV01', 'L01', '2023-10-01', 'DaThanhToan'),
('HV01', 'L02', '2023-10-05', 'ChuaThanhToan'),
('HV02', 'L01', '2023-10-02', 'DaThanhToan'),
('HV03', 'L02', '2023-10-10', 'DaThanhToan'),
('HV03', 'L03', '2023-10-12', 'DaThanhToan'),
('HV04', 'L01', '2023-10-15', 'ChuaThanhToan'),
('HV05', 'L02', '2023-10-20', 'DaThanhToan');

-- Câu 3: Cập nhật dữ liệu 

-- Cập nhật lịch học (LichHoc) của lớp 'L03' thành 'T7-CN 08h'.
update LichHoc
set  NgayDangKy = 'T7-CN 08h'
where MaHV = 'L03';
-- Đổi trạng thái (TrangThai) của hội viên 'HV01' đăng ký lớp 'L02' thành 'DaThanhToan'.
UPDATE HoiVien
SET TrangThai = 'DaThanhToan'
WHERE MaHV = 'HV01' AND MaLop ='L02';

-- Hủy đăng ký của hội viên 'HV04' tại lớp 'L01'.
delete from DangKy
WHERE TenLop = 'L01';

-- Câu 4: Truy vấn cơ bản (30 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:
-- Lấy danh sách các hội viên (MaHV, HoTen, SoDienThoai) là 'Nu'.
SELECT MaHV, HoTen, SoDienThoai
from HoiVien
where GioiTinh = 'nu'
-- Lấy danh sách các lớp học (MaLop, TenLop, HocPhi) có học phí trên 400000.
SELECT MaLop, TenLop, HocPhi 
FROM LopHoc 
WHERE HocPhi > 10000;
-- Lấy danh sách đăng ký (MaHV, MaLop, NgayDangKy) có trạng thái là 'ChuaThanhToan'.

SELECT MaHV, MaLop, NgayDangKy 
FROM DangKy 
WHERE TrangThai LIKE  '%ChuaThanhToan%';

-- Tìm các hội HoTen chứa chữ "Van";
SELECT 
 CONCAT( MaHV,'' ,HoTen)  AS MaHVHoTen,
SoDienThoai,
 GioiTinh 
 FROM HoiVien
 WHERE
 HoTen  LIKE N'%van%';

-- Lấy danh sách các lớp học, sắp xếp theo HocPhi giảm dần.

   sELECT * FROM LopHoc  
   order by  HocPhi 
   DESC LIMIT 3;

 



