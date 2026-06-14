CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    account_name VARCHAR(50),
    balance NUMERIC
);

INSERT INTO
    accounts (account_name, balance)
VALUES
    ('Nguyen Van A', 5000.00),
    ('Tran Thi B', 2000.00);

CREATE OR REPLACE PROCEDURE p_transaction(
    p_from_account INT,
    p_to_account INT,
    p_amount NUMERIC
) AS $$
DECLARE
    v_from_balance NUMERIC;
BEGIN
    SELECT balance INTO v_from_balance
    FROM accounts
    WHERE account_id = p_from_account;

    IF v_from_balance < p_amount THEN
        ROLLBACK;
    ELSE
        UPDATE accounts
        SET balance = balance - p_amount
        WHERE account_id = p_from_account;

        UPDATE accounts
        SET balance = balance + p_amount
        WHERE account_id = p_to_account;

        COMMIT;
    END IF;
END;
$$ LANGUAGE plpgsql;

CALL p_transaction(1, 2, 1000.00);

CALL p_transaction(1, 2, 6000.00);

SELECT * FROM accounts;
