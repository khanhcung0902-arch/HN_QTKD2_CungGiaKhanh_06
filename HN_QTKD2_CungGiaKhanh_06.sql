-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL
-- Câu 1. Tạo CSDL và các bảng 
create database CinemaManagement;
use CinemaManagement;

create table Movies(
	MovieId varchar(10) primary key,
	MovieTitle varchar(100) not null,
	Genre varchar(50),
	Duration int
);

create table Customers(
	CustomerId varchar(10) primary key,
	FullName varchar(100) not null,
	PhoneNumber varchar(15) unique,
	BirthYear int
);

create table Tickets(
	MovieId varchar(10),
	foreign key (MovieId) references Movies(MovieId),
	CustomerId varchar(10),
	foreign key (CustomerId) references Customers(CustomerId),
	ShowDate date,
	Price decimal(10,2)
);

-- PHẦN 2: THAO TÁC DỮ LIỆU
-- Câu 2: Thêm dữ liệu
insert into Movies
values
	('P01', 'ATicketsngers: Endgame', 'Hanh Dong', 180),
	('P02', 'The Notebook', 'Tinh Cam', 120),
	('P03', 'Spider-Man: No Way Home', 'Hanh Dong', 150);

insert into Customers
values
	('KH01', 'Nguyen Van Tuan', '0912345678', 1995),
	('KH02', 'Tran Thi Hoa', '0923456789', 2000),
	('KH03', 'Le Van Nam', '0934567890', 1998),
	('KH04', 'Pham Thi Lan', '0945678901', 2002),
	('KH05', 'Hoang Van Binh', '0956789012', 1990);

insert into Tickets
values
	('P01', 'KH01', '2023-11-01', 100000),
	('P01', 'KH02', '2023-11-01', 100000),
	('P02', 'KH01', '2023-11-02', 80000),
	('P03', 'KH02', '2023-11-03', 90000),
	('P03', 'KH03', '2023-11-03', 90000),
	('P01', 'KH04', '2023-11-05', 100000),
	('P02', 'KH05', '2023-11-06', 80000);

-- Câu 3: Cập nhật dữ liệu
-- Cập nhật thời lượng (Duration) của Movies có mã 'P02' thành 130 phút.
set sql_safe_updates = 0;
update Movies
set Duration = '130'
where MovieId = 'P02';
-- Giảm giá vé (Price) xuống còn 50000 cho khách hàng 'KH01' xem phim 'P02'.
update Tickets
set Price = 50000
where CustomerId = 'KH01' and MovieId = 'P02';
-- Xóa vé xem phim của khách hàng 'KH05' xem phim 'P02'.
delete from Tickets
where CustomerId = 'KH05' and MovieId = 'P02';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 4: Truy vấn cơ bản
-- 1. Lấy danh sách các phim (MovieId, MovieTitle) thuộc thể loại 'Hanh Dong'.
select MovieId, MovieTitle
from Movies
where Genre = 'Hanh Dong';
-- 2. Lấy danh sách các khách hàng (FullName, PhoneNumber) sinh sau năm 2000.
select FullName, PhoneNumber
from Customers
where BirthYear > 2000;
-- 3. Lấy danh sách các vé (MovieId, CustomerId, ShowDate) có giá vé lớn hơn hoặc bằng 100000.
select MovieId, CustomerId, ShowDate
from Tickets
where Price >= 100000;
-- 4. Tìm kiếm các khách hàng có FullName chứa chữ "Van".
select *
from Customers
where FullName like '%Van%';
-- 5. Lấy danh sách vé, sắp xếp theo ngày chiếu tăng dần
select *
from Tickets
order by ShowDate;
-- 6. Lấy ra thông tin của 1 phim có thời lượng dài nhất.
select *
from Movies
order by Duration desc
limit 1;

-- Câu 5: Truy vấn nâng cao
-- 1. Thống kê tổng doanh thu của từng bộ phim (MovieId) dựa trên bảng Tickets.
select MovieId, sum(Price) as TotalPrice
from Tickets
group by MovieId;
-- 2. Đếm số lượng khách hàng đã mua vé theo từng ngày chiếu (ShowDate). Hiển thị: ShowDate, SoLuongKhach.
select ShowDate, count(CustomerId) as SoLuongKhach
from Tickets
group by ShowDate;
-- 3. Tìm những bộ phim (MovieId) đã bán được ít nhất 3 vé.
select MovieId, count(CustomerId) as SoVe
from Tickets
group by MovieId
having count(CustomerId) >= 3;