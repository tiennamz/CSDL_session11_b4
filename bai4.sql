/*
cách 1:
	+ like '%keyword%'
Cách 2:
	+ like 'keyword%' + index(mặc định id và phone đã là index rồi)
-- Chọn Cách 2 do cách 2 vì có thể giúp tối ưu hiệu năng qua index:


1. DELIMITER //
2. CREATE PROCEDURE procedure_name
	-- viết câu lệnh truy vấn
	- b2.1: tạo store produce
	- b2.2: truyền vào các tham số (in gồm id hc phone; out gồm tổng nợ và trạng thái)
3.begin
	
	-- ktra tính hợp lệ các tham số đầu vào
	-- viết câu lệnh truy vấn
	-- trả về kqua nếu có dữ liệu và k có dữ liệu
4.end //
5.DELIMITER
*/

DELIMITER //
CREATE PROCEDURE GetPatientDebt (
	IN keyword VARCHAR(100),
    OUT p_total_due decimal(10,2),
    out messenger VARCHAR(255)
)

main_block: BEGIN
	DECLARE count_patient INT;
    -- ktra dữ liệu nhập vào
    IF (keyword IS NULL) THEN SET messenger = 'Không đc truy xuất';
		LEAVE main_block;
     END IF;	
	SELECT COUNT(*) INTO count_patient
    FROM patient_invoices pi
    JOIN patients p
    ON p.patient_id = pi.patient_id
    WHERE p.patient_id LIKE CONCAT(keyword, '%') OR phone LIKE CONCAT(keyword, '%');
   
   IF(count_patient = 0) THEN SET messenger = 'không tìm thấy', p_total_due = 0;
		
   ELSE 
   
	SELECT *
    FROM patient_invoices pi
    JOIN patients p
    ON p.patient_id = pi.patient_id
    WHERE p.patient_id LIKE CONCAT(keyword, '%') OR phone LIKE CONCAT(keyword, '%');
    
    SELECT SUM(total_due) INTO p_total_due
    FROM patient_invoices pi
    JOIN patients p
    ON p.patient_id = pi.patient_id
    WHERE p.patient_id LIKE CONCAT(keyword, '%') OR phone LIKE CONCAT(keyword, '%');
    END IF;
END //

DELIMITER ;

CALL GetPatientDebt('0901', @due, @messenger_error);
CALL GetPatientDebt(1, @due, @messenger_error);
CALL GetPatientDebt(NULL, @due, @messenger_error);
CALL GetPatientDebt('001', @due, @messenger_error);

SELECT @due;
SELECT @messenger_error;





