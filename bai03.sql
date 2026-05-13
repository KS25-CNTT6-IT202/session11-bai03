/*
	XÁC ĐỊNH KIỂU DỮ LIỆU ĐẦU VÀO VÀ ĐẦU RA
-đầu vào:
	p_total_cost decimal hoặc int -> tổng chi phí
    p_ptient_type varchar -> diện bệnh nhân ('BHYT', 'VIP', 'NOR')
- dầu ra:
	p_final_amount decimal hoặc int -> Số tiền cuối cùng phải thu
    p_message varchar -> Thông báo trạng thái
    
    GIẢI PHÁP VÀ CÁC BƯỚC THỰC HIỆN
1. Kiểm tra dữ liệu đầu vào p_total_cost: Nếu nhỏ hơn 0 thì trả về p_final_amount = 0 và p_message = 'Lỗi: Chi phí không hợp lệ'
2. Nếu hợp lệ thì tính toán theo quy tắc: 
	'BHYT': giảm 80% → bệnh nhân trả 20%.
	'VIP': giảm 10%.
	'THUONG': trả 100%.
3. Gán kết quả vào p_final_amount và thông báo 'Đã tính toán xong'.


*/
-- mã nguồn hoàn thành 
DELIMITER //

CREATE PROCEDURE CalculateFinalAmount(
    IN p_total_cost DECIMAL(15,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(15,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    -- Kiểm tra dữ liệu đầu vào
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN
                SET p_final_amount = p_total_cost * 0.2;
            WHEN 'VIP' THEN
                SET p_final_amount = p_total_cost * 0.9;
            WHEN 'THUONG' THEN
                SET p_final_amount = p_total_cost;
            ELSE
                SET p_final_amount = p_total_cost;
        END CASE;
        SET p_message = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;
