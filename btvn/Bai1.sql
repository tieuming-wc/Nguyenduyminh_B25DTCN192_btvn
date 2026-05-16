CREATE DATABASE session01;
use session01;

CREATE TABLE Books(
	BookID int primary key auto_increment,
    Title NVARCHAR(255) NOT NULL,
    Author NVARCHAR(255) NOT NULL,
    Price DECIMAL(10,2),
    PublicationDate DATE
);

-- Viết câu lệnh T-SQL để chọn tên sách và tác giả của những cuốn sách có giá lớn hơn 50 
SELECT Title, Author
FROM Books
WHERE Price > 50;