CREATE TABLE users (
    id INT,
    name VARCHAR(50)
);

CREATE TABLE transactions (
    id INT,
    user_id INT,
    amount INT
);

INSERT INTO users VALUES
(1,'Ali'),(2,'Vali');

INSERT INTO transactions VALUES
(1,1,600),(2,1,500),(3,2,300);

SELECT u.name, SUM(t.amount) AS total_amount
FROM users u
INNER JOIN transactions t ON u.id = t.user_id
GROUP BY u.name
HAVING SUM(t.amount) > 1000;
