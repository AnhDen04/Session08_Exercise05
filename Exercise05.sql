CREATE TABLE employees
(
    id         SERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary     NUMERIC(10, 2),
    bonus      NUMERIC(10, 2) DEFAULT 0
);

INSERT INTO employees (name, department, salary)
VALUES ('Nguyen Van A', 'HR', 4000),
       ('Tran Thi B', 'IT', 6000),
       ('Le Van C', 'Finance', 10500),
       ('Pham Thi D', 'IT', 8000),
       ('Do Van E', 'HR', 12000);

--Bổ sung cột status
ALTER TABLE employees
    ADD COLUMN status VARCHAR(50);

--Tạo procedure update_employee_status
CREATE OR REPLACE PROCEDURE update_employee_status(
    IN p_emp_id INT,
    OUT p_status TEXT
)
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_salary NUMERIC(10, 2);
BEGIN
    --1. Lấy mức lương của nhân viên
    SELECT salary
    INTO v_salary
    FROM employees
    WHERE id = p_emp_id;
    --2. Nếu nhân viên không tồn tại
    IF v_salary ISNULL THEN
        RAISE EXCEPTION 'Employee not found';
    end if;
    --3. Lương nhân viên
    IF v_salary < 5000 THEN
        p_status := 'Junior';
    ELSEIF v_salary >= 5000 AND v_salary <= 10000 THEN
        p_status := 'Mid-levl';
    ELSE
        p_status := 'Senior';
    end if;
    --Update
    UPDATE employees
    SET status = p_status
    WHERE id = p_emp_id;
end;
$$;

DO
$$
    DECLARE
        v_kq_status TEXT;
    BEGIN
        CALL update_employee_status(1, v_kq_status);
        RAISE NOTICE 'Nhân viên được cập nhật thành: %', v_kq_status;

        CALL update_employee_status(2, v_kq_status);
        RAISE NOTICE 'Nhân viên được cập nhật thành: %', v_kq_status;

        CALL update_employee_status(3, v_kq_status);
        RAISE NOTICE 'Nhân viên được cập nhật thành: %', v_kq_status;
    end;
$$;

SELECT * FROM employees;



