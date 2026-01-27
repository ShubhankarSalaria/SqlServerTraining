Use buggu;
Go 
Create PROCEDURE GetUsersByCity
	@City VARCHAR(50)
As
BEGIN
	SELECT *
	FROM dbo.Customers
	WHERE City = @City;
END
Go

EXEC GetUsersByCity  'Chennai';

create PROCEDURE [dbo].[GetActiveCustomersByNameAndCity]
	@Name VARCHAR(100),
	@City VARCHAR(50)
AS
Begin
	SELECT * from Customers 
	WHERE FullName = @Name AND City = @City;
END

Exec GetActiveCustomersByNameAndCity 'Anita Ravi', 'Chennai';

# crud operation 


go 
use buggu;
select * from dbo.Customers;
INSERT INTO Customers
                         (CustomerId, FullName, City, Segment, IsActive, CreatedOn)
VALUES        (107, 'John Doe', 'New York', 'Retail', 1, '2024-06-01');

UPDATE       Customers
SET                FullName = 'Ravi Sharma'
WHERE        (CustomerId = 107);

Delete from Customers 
WHERE CustomerId = 107;

alter PROCEDURE [dbo].[changeCustomersNamebyNameAndCity]
    @Action VARCHAR(10),
    @Name VARCHAR(100)=null,
    @Id int=null
As
Begin
    if @Action = 'UPDATE'
        begin
        UPDATE Customers 
        set FullName='shubh'
        where (FullName = @Name AND CustomerId= @Id);
        end
    else if @Action = 'SELECT'
        begin
        select * from Customers 
        end
END
Exec changeCustomersNamebyNameAndCity 'SELECT';

Select * from dbo.Customers ;