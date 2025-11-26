/*=== BT01-ss11 ===*/

create database kinh_doanh_tại_nhà_sách_AlphaBooks;
use kinh_doanh_tại_nhà_sách_AlphaBooks;
CREATE TABLE Sach (
    id_sach INT PRIMARY KEY,
    ten_sach NVARCHAR(255),
    tac_gia NVARCHAR(100),
    gia_ban DECIMAL(10, 2)
);
CREATE TABLE ChiTietDonHang (
    id_chi_tiet INT PRIMARY KEY,
    id_don_hang INT,
    id_sach INT,
    so_luong INT
);
INSERT INTO Sach (id_sach, ten_sach, tac_gia, gia_ban) VALUES
(101, N'Đắc Nhân Tâm', N'Dale Carnegie', 120000),
(102, N'Nhà Giả Kim', N'Paulo Coelho', 95000),
(103, N'Muôn Kiếp Nhân Sinh', N'Nguyên Phong', 150000),
(104, N'Tư Duy Nhanh và Chậm', N'Daniel Kahneman', 250000);

INSERT INTO ChiTietDonHang (id_chi_tiet, id_don_hang, id_sach, so_luong) VALUES
(1, 501, 102, 1),
(2, 501, 103, 2),
(3, 502, 101, 1),
(4, 503, 102, 3);

SELECT 
    c.id_don_hang,
    s.ten_sach,
    c.so_luong,
    s.gia_ban
FROM ChiTietDonHang c
INNER JOIN Sach s ON c.id_sach = s.id_sach;
SELECT 
    c.id_don_hang,
    s.ten_sach,
    c.so_luong,
    s.gia_ban,
    c.so_luong * s.gia_ban AS doanh_thu_dong
FROM ChiTietDonHang c
INNER JOIN Sach s ON c.id_sach = s.id_sach;
SELECT 
    c.id_don_hang,
    s.ten_sach,
    c.so_luong,
    s.gia_ban,
    c.so_luong * s.gia_ban AS doanh_thu_dong
FROM ChiTietDonHang c
INNER JOIN Sach s ON c.id_sach = s.id_sach
ORDER BY doanh_thu_dong DESC;


/*=== BT02-ss11 ===*/
CREATE TABLE KhachHang (
    id_khach_hang INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    email VARCHAR(100)
);
CREATE TABLE GiaoDich (
    id_giao_dich INT PRIMARY KEY,
    id_khach_hang INT,
    ngay_giao_dich DATE,
    so_tien DECIMAL(10, 2)
);
INSERT INTO KhachHang (id_khach_hang, ho_ten, email) VALUES
(1, N'Nguyễn Văn An', 'an.nguyen@email.com'),
(2, N'Trần Thị Bình', 'binh.tran@email.com'),
(3, N'Lê Minh Cường', 'cuong.le@email.com'),
(4, N'Phạm Thị Dung', 'dung.pham@email.com');

INSERT INTO GiaoDich (id_giao_dich, id_khach_hang, ngay_giao_dich, so_tien) VALUES
(1001, 1, '2023-10-25', 150000),
(1002, 3, '2023-10-26', 95000),
(1003, 1, '2023-10-28', 210000);
SELECT 
    k.ho_ten,
    k.email,
    g.id_giao_dich,
    g.so_tien
FROM KhachHang k
LEFT JOIN GiaoDich g ON k.id_khach_hang = g.id_khach_hang;
SELECT 
    k.ho_ten,
    k.email,
    g.id_giao_dich,
    g.so_tien
FROM KhachHang k
LEFT JOIN GiaoDich g ON k.id_khach_hang = g.id_khach_hang
WHERE g.id_giao_dich IS NOT NULL
ORDER BY g.so_tien DESC;
SELECT 
    k.ho_ten,
    k.email
FROM KhachHang k
LEFT JOIN GiaoDich g ON k.id_khach_hang = g.id_khach_hang
WHERE g.id_giao_dich IS NULL;



/*=== BT03-ss11 ===*/
CREATE TABLE NhanVien (
    id_nhan_vien INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    chuc_vu NVARCHAR(100),
    id_quan_ly INT
);
INSERT INTO NhanVien (id_nhan_vien, ho_ten, chuc_vu, id_quan_ly) VALUES
(1, N'Nguyễn Thị Mai', N'Giám đốc dự án', NULL),
(2, N'Trần Văn Hùng', N'Trưởng nhóm Kỹ thuật', 1),
(3, N'Lê Bảo Anh', N'Lập trình viên Senior', 2),
(4, N'Phạm Minh Tuấn', N'Lập trình viên Junior', 2),
(5, N'Vũ Thu Trang', N'Trưởng nhóm Kiểm thử', 1);
SELECT 
    nv.ho_ten AS TenNhanVien,
    nv.chuc_vu AS ChucVuNhanVien,
    ql.ho_ten AS TenQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql ON nv.id_quan_ly = ql.id_nhan_vien;
SELECT 
    nv.ho_ten AS TenNhanVien,
    nv.chuc_vu AS ChucVuNhanVien,
    ql.ho_ten AS TenQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql ON nv.id_quan_ly = ql.id_nhan_vien
WHERE ql.ho_ten = N'Trần Văn Hùng';
SELECT 
    nv.ho_ten AS TenNhanVien,
    nv.chuc_vu AS ChucVuNhanVien,
    ql.ho_ten AS TenQuanLy,
    ql.chuc_vu AS ChucVuQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql ON nv.id_quan_ly = ql.id_nhan_vien;



/*=== BT04-ss11 ===*/
CREATE TABLE SanPham (
    id_san_pham VARCHAR(10) PRIMARY KEY,
    ten_san_pham NVARCHAR(255),
    danh_muc NVARCHAR(100)
);
CREATE TABLE KhoHang (
    id_kho INT PRIMARY KEY,
    id_san_pham VARCHAR(10),
    so_luong_ton INT
);
INSERT INTO SanPham (id_san_pham, ten_san_pham, danh_muc) VALUES
('SP001', N'Điện thoại iPhone 15', N'Điện tử'),
('SP002', N'Laptop Dell XPS', N'Điện tử'),
('SP003', N'Nồi chiên không dầu Philips', N'Gia dụng');

INSERT INTO KhoHang (id_kho, id_san_pham, so_luong_ton) VALUES
(1, 'SP001', 50),
(2, 'SP003', 120),
(3, 'SP004', 30),
(4, 'SP005', 15);
SELECT 
    k.id_kho,
    k.id_san_pham,
    k.so_luong_ton,
    s.ten_san_pham
FROM SanPham s
RIGHT JOIN KhoHang k ON s.id_san_pham = k.id_san_pham;
SELECT 
    k.id_kho,
    k.id_san_pham,
    k.so_luong_ton,
    s.ten_san_pham
FROM SanPham s
RIGHT JOIN KhoHang k ON s.id_san_pham = k.id_san_pham
WHERE s.ten_san_pham IS NOT NULL;
SELECT 
    k.id_kho,
    k.id_san_pham,
    k.so_luong_ton
FROM SanPham s
RIGHT JOIN KhoHang k ON s.id_san_pham = k.id_san_pham
WHERE s.ten_san_pham IS NULL;



/*=== BT05-ss11 ===*/
CREATE TABLE NhaCungCap (
    id_ncc INT PRIMARY KEY,
    ten_ncc NVARCHAR(100)
);
CREATE TABLE SanPham (
    id_sp INT PRIMARY KEY,
    ten_sp NVARCHAR(100),
    id_ncc INT
);
CREATE TABLE ChiTietDonHang (
    id_don_hang INT,
    id_sp INT,
    so_luong INT,
    PRIMARY KEY (id_don_hang, id_sp)
);
INSERT INTO NhaCungCap (id_ncc, ten_ncc) VALUES 
(1, N'Vinamilk'), 
(2, N'Orion'), 
(3, N'Acecook');

INSERT INTO SanPham (id_sp, ten_sp, id_ncc) VALUES 
(101, N'Sữa tươi tiệt trùng', 1), 
(102, N'Sữa chua Probi', 1), 
(201, N'Bánh Chocopie', 2), 
(301, N'Mì Hảo Hảo', 3);

INSERT INTO ChiTietDonHang (id_don_hang, id_sp, so_luong) VALUES 
(1001, 101, 5), 
(1001, 301, 10), 
(1002, 201, 3), 
(1003, 102, 12), 
(1003, 101, 4);
SELECT 
    ctdh.id_don_hang,
    sp.ten_sp,
    ncc.ten_ncc,
    ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc ON sp.id_ncc = ncc.id_ncc;
SELECT 
    ctdh.id_don_hang,
    sp.ten_sp,
    ncc.ten_ncc,
    ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc ON sp.id_ncc = ncc.id_ncc
WHERE ncc.ten_ncc = N'Vinamilk';
SELECT 
    ctdh.id_don_hang,
    sp.ten_sp,
    ncc.ten_ncc,
    ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc ON sp.id_ncc = ncc.id_ncc
WHERE ncc.ten_ncc = N'Vinamilk'
ORDER BY ctdh.so_luong DESC;



/*=== BT06-ss11 ===*/
CREATE TABLE KhachHang (
    id_kh INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    kenh_dang_ky NVARCHAR(50),
    id_nguoi_gioi_thieu INT
);
INSERT INTO KhachHang (id_kh, ho_ten, kenh_dang_ky, id_nguoi_gioi_thieu) VALUES
(1, N'An', 'Facebook Ads', NULL),
(2, N'Bình', N'Chi nhánh', NULL),
(3, N'Cường', N'Bạn bè giới thiệu', 1),
(4, N'Dũng', 'Google Ads', NULL),
(5, N'Giang', N'Bạn bè giới thiệu', 2),
(6, N'Hương', N'Bạn bè giới thiệu', 1);
SELECT 
    kh1.ho_ten AS NguoiDuocGioiThieu,
    kh2.ho_ten AS NguoiGioiThieu,
    kh2.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh1
LEFT JOIN KhachHang kh2 ON kh1.id_nguoi_gioi_thieu = kh2.id_kh
WHERE kh1.id_nguoi_gioi_thieu IS NOT NULL;
SELECT 
    kh1.ho_ten AS NguoiDuocGioiThieu,
    kh2.ho_ten AS NguoiGioiThieu,
    kh2.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh1
LEFT JOIN KhachHang kh2 ON kh1.id_nguoi_gioi_thieu = kh2.id_kh
WHERE kh2.kenh_dang_ky = 'Facebook Ads';
SELECT 
    kh1.ho_ten AS NguoiDuocGioiThieu,
    kh2.ho_ten AS NguoiGioiThieu,
    kh2.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh1
LEFT JOIN KhachHang kh2 ON kh1.id_nguoi_gioi_thieu = kh2.id_kh
WHERE kh2.kenh_dang_ky = 'Chi nhánh';
-- Nhận xét:
-- Trong tập dữ liệu mẫu, 'Facebook Ads' tạo ra 2 khách hàng mới (Cường, Hương),
-- trong khi 'Chi nhánh' chỉ tạo ra 1 khách hàng mới (Giang).
-- Như vậy, kênh 'Facebook Ads' dường như hiệu quả hơn trong việc tạo ra những "đại sứ thương hiệu" tích cực,
-- bởi vì khách hàng đến từ kênh này đã giới thiệu nhiều người hơn.



/*=== BT07-ss11 ===*/
use sakila;
SELECT 
    c.name AS Ten_The_Loai,
    COUNT(r.rental_id) AS So_Luot_Thue
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
INNER JOIN film f ON fc.film_id = f.film_id
INNER JOIN inventory i ON f.film_id = i.film_id
INNER JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name
ORDER BY So_Luot_Thue DESC
LIMIT 5;
SELECT 
    f.title AS Ten_Phim_Chua_Nhap
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
WHERE i.inventory_id IS NULL;
/*
Nhận định về Danh mục:
- Dựa trên kết quả Nhiệm vụ 1, chiến lược nhập hàng nên tập trung vào các thể loại có số lượt thuê cao nhất.
- Lý do: những thể loại này đang được khách hàng ưa chuộng, mang lại doanh thu cao, tối ưu chi phí tồn kho.

Hành động với "Tồn Kho Chết":
- Các phim chưa từng được nhập kho nên được xem xét lại trước khi quyết định nhập về.
- Không nên loại bỏ hoàn toàn khỏi danh mục sản phẩm ngay lập tức, vì có thể tiềm năng thị trường chưa được khai thác.
- Có thể thử chương trình marketing nhỏ, ưu đãi hoặc thử nghiệm nhập kho số lượng ít.

Mở rộng Vấn đề:
- Một phim chưa từng được nhập kho có thể do nguyên nhân khác ngoài việc không hấp dẫn:
    + Chưa có trong danh mục chính thức tại chi nhánh cửa hàng.
    + Hạn chế về bản quyền hoặc chi phí nhập hàng cao.
    + Mới được phát hành và chưa kịp nhập về.
*/


/*=== BT08-ss11 ===*/
SELECT 
    c1.first_name || ' ' || c1.last_name AS Ten_Khach_Hang_1,
    c2.first_name || ' ' || c2.last_name AS Ten_Khach_Hang_2,
    c1.email AS Email_Khach_Hang_1,
    ci.city AS Ten_Thanh_Pho
FROM customer c1
INNER JOIN customer c2 
    ON c1.customer_id < c2.customer_id  -- loại bỏ trùng và tự kết nối
INNER JOIN address a1 ON c1.address_id = a1.address_id
INNER JOIN address a2 ON c2.address_id = a2.address_id
INNER JOIN city ci ON a1.city_id = ci.city_id AND a2.city_id = ci.city_id
ORDER BY Ten_Thanh_Pho, Ten_Khach_Hang_1, Ten_Khach_Hang_2;
/*
Hiệu quả của Chiến dịch:
- Dựa trên số lượng cặp khách hàng tìm được, chiến dịch "Cùng xem phim, thêm bạn hiền" có tiềm năng cao nếu số lượng cặp nhiều.
- Càng nhiều khách hàng cùng thành phố, khả năng họ giới thiệu bạn bè hiệu quả càng cao.

Rủi ro và Cân nhắc:
- Gửi email marketing nhắc tới "người hàng xóm" có thể xâm phạm quyền riêng tư.
- Giải pháp: không tiết lộ tên hoặc thông tin cụ thể của người hàng xóm; chỉ nhấn mạnh lợi ích tham gia chương trình.
- Có thể mã hóa hoặc dùng ID ẩn danh trong thông điệp.

Cải tiến phương pháp:
- Thay vì chỉ dựa vào thành phố, có thể thêm các điều kiện:
    + Cùng thuê một bộ phim hoặc thể loại phim yêu thích → tăng khả năng quen biết.
    + Khoảng cách địa lý chính xác hơn (ví dụ: cùng phường/quận) nếu dữ liệu có.
    + Cùng khoảng thời gian đăng ký tài khoản hoặc tham gia chương trình khuyến mãi → khả năng kết nối thực tế cao hơn.
*/


/*=== BT09-ss11 ===*/
-- Ma trận Thị trường Tiềm năng
WITH Market_Matrix AS (
    SELECT 
        c.category_id,
        c.name AS Ten_The_Loai,
        co.country_id,
        co.country AS Ten_Quoc_Gia
    FROM category c
    CROSS JOIN country co
)
SELECT * FROM Market_Matrix
ORDER BY Ten_Quoc_Gia, Ten_The_Loai;
WITH Market_Matrix AS (
    SELECT 
        c.category_id,
        c.name AS Ten_The_Loai,
        co.country_id,
        co.country AS Ten_Quoc_Gia
    FROM category c
    CROSS JOIN country co
),
Actual_Rentals AS (
    SELECT 
        cat.category_id,
        co.country_id,
        COUNT(r.rental_id) AS Tong_So_Luot_Thue
    FROM rental r
    INNER JOIN inventory i ON r.inventory_id = i.inventory_id
    INNER JOIN film f ON i.film_id = f.film_id
    INNER JOIN film_category fc ON f.film_id = fc.film_id
    INNER JOIN category cat ON fc.category_id = cat.category_id
    INNER JOIN customer cu ON r.customer_id = cu.customer_id
    INNER JOIN address a ON cu.address_id = a.address_id
    INNER JOIN city ci ON a.city_id = ci.city_id
    INNER JOIN country co ON ci.country_id = co.country_id
    GROUP BY cat.category_id, co.country_id
)
SELECT 
    m.Ten_Quoc_Gia,
    m.Ten_The_Loai,
    COALESCE(ar.Tong_So_Luot_Thue, 0) AS Tong_So_Luot_Thue
FROM Market_Matrix m
LEFT JOIN Actual_Rentals ar
    ON m.category_id = ar.category_id
    AND m.country_id = ar.country_id
ORDER BY Ten_Quoc_Gia, Ten_The_Loai;
/*
Phương pháp luận:
- CROSS JOIN tạo ra ma trận đầy đủ các khả năng: mỗi thể loại phim × mỗi quốc gia.
- LEFT JOIN với dữ liệu thực tế giúp phát hiện "khoảng trống" thị trường: các cặp có lượt thuê = 0 hoặc rất thấp.
- Ưu điểm: so với chỉ dùng INNER JOIN (chỉ hiển thị dữ liệu thực tế), phương pháp này xác định cơ hội tiềm năng mà công ty chưa khai thác.

3 Cơ hội Lớn nhất:
1. Thể loại 'Action' ở quốc gia 'Vietnam' – chưa có lượt thuê nhưng Action là thể loại phổ biến ở các nước lân cận.
2. Thể loại 'Animation' ở quốc gia 'Brazil' – Animation thường thu hút gia đình nhưng chưa được giới thiệu.
3. Thể loại 'Horror' ở quốc gia 'Japan' – Horror là thể loại phổ biến, nhưng dữ liệu hiện tại = 0.

Quy trình Hành động 3 bước:
Bước 1 (Phân tích):
- Chạy báo cáo hàng quý để xác định top 5 "cơ hội bị bỏ lỡ" dựa trên Tong_So_Luot_Thue thấp hoặc = 0.

Bước 2 (Thử nghiệm):
- Chọn 1 cặp (Thể loại – Quốc gia), thử một chiến dịch marketing giới thiệu phim hoặc nhập thêm phim mới.
- Sử dụng A/B testing để đo lường hiệu quả.

Bước 3 (Đo lường & Mở rộng):
- Sau 1 tháng, đo kết quả về lượt thuê thực tế.
- Nếu thành công, mở rộng nhập phim thuộc thể loại đó cho toàn bộ thị trường hoặc các quốc gia tương tự.

*/


























