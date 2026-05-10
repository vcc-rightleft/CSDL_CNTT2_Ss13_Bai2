UPDATE Appointments SET status = 'Completed' WHERE appointment_id = 104;

DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám này!';
    END IF;
END //
DELIMITER ;