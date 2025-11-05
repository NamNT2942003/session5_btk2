DROP SCHEMA IF EXISTS btk2 CASCADE;
CREATE SCHEMA btk2;
SET search_path TO btk2;

CREATE TABLE products(
                         product_id SERIAL PRIMARY KEY ,
                         product_name VARCHAR(50)  ,
                         category VARCHAR (50)

);

CREATE TABLE orders(
                       order_id SERIAL PRIMARY KEY,
                       product_id INT REFERENCES products(product_id),
                       quantity   INT,
                       total_price float
);
-- 3. Chèn dữ liệu cho products
INSERT INTO products (product_id, product_name, category) VALUES
                                                              (1, 'Laptop Dell', 'Electronics'),
                                                              (2, 'IPhone 15', 'Electronics'),
                                                              (3, 'Bàn học gỗ', 'Furniture'),
                                                              (4, 'Ghế xoay', 'Furniture');

-- 4. Chèn dữ liệu cho orders
INSERT INTO orders (order_id, product_id, quantity, total_price) VALUES
                                                                     (101, 1, 2, 2200),
                                                                     (102, 2, 3, 3300),
                                                                     (103, 3, 5, 2500),
                                                                     (104, 4, 4, 1600),
                                                                     (105, 1, 1, 1100);

--Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
--Hiển thị: product_name, total_revenue
-- Dùng WITH (Common Table Expression) để tạo một "bảng tạm"
WITH product_revenues AS (
    -- 1. Đây là truy vấn con đầu tiên, tính toán tất cả doanh thu
    SELECT
        p.product_name,
        sum(o.total_price) AS total_revenue
    FROM
        orders o
            JOIN
        products p ON p.product_id = o.product_id
    GROUP BY
        p.product_name
)

SELECT
    product_name,
    total_revenue
FROM
    product_revenues
WHERE
    total_revenue = ( SELECT MAX(total_revenue) FROM product_revenues
    );




--Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category
SELECT p.category,sum(o.total_price) as total_revenue FROM orders o join products p on p.product_id = o.product_id
group by p.category;
--Dùng INTERSECT để tìm ra nhóm category có sản phẩm bán chạy nhất (ở câu 1) cũng nằm trong danh sách nhóm có tổng doanh thu lớn hơn 3000
SELECT
    p.product_name,
    sum(o.total_price) AS total_revenue
FROM
    orders o
        JOIN
    products p ON p.product_id = o.product_id
GROUP BY
    p.product_name

INTERSECT

SELECT
    p.product_name,
    sum(o.total_price) AS total_revenue
FROM
    orders o
        JOIN
    products p ON p.product_id = o.product_id
GROUP BY
    p.product_name
HAVING sum(o.total_price) > 3000





