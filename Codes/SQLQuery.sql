CREATE DATABASE TransactionDB;
GO
USE TransactionDB;
GO

CREATE TABLE Core_Transactions
(
	TransactionID INT Identity(1,1) Primary Key,
	CardNumber VARCHAR(20),
	TxnDate DATE NOT NULL,
	Amount Decimal(12,2) NOT NULL,
	CustomerID Varchar(20) NOT NULL
)

CREATE TABLE Stg_Core_Transactions
(
	StageID INT Identity(1,1) Primary Key,
	CardNumber VARCHAR(20),
	TxnDate DATE NOT NULL,
	Amount Decimal(12,2) NOT NULL,
	CustomerID Varchar(20) NOT NULL,
	LoadDate DateTime default getdate(),
)

CREATE TABLE Stg_Legacy_Transactions
(
	StageID INT Identity(1,1) Primary Key,
	CardNumber VARCHAR(20),
	TxnDate DATE NOT NULL,
	Amount Decimal(12,2) NOT NULL,
	CustomerID Varchar(20) NOT NULL,
	LoadDate DateTime default getdate()
)

CREATE TABLE Error_Log
(
	ErrorID INT Identity(1,1) Primary Key,
	CardNumber Varchar(20),
	CustomerID Varchar(20),
	SourceName NVarchar(20),
	ErrorMessage NVarchar(200),
	ErrorTime DateTime default getDate()
)


INSERT INTO Core_Transactions (CardNumber, TxnDate, Amount, CustomerID)
VALUES
('1234567890123456', '2026-07-01', 1250.50, 'CUST001'),
('9876543210987654', '2026-07-03', 499.99, 'CUST002'),
('4567891234567890', '2026-07-05', 25000.00, 'CUST003'),
('1111222233334444', '2026-07-08', 89.75, 'CUST004'),
('5555666677778888', '2026-07-10', 3150.00, 'CUST005');


select * from Core_Transactions;
go

select * from Stg_Core_Transactions;
go

select * from Stg_Legacy_Transactions;
go

select * from Error_Log;
GO

truncate table Stg_Legacy_Transactions;
go

truncate table Stg_Core_Transactions;
go

