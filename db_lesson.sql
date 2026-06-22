--Q1--

--CREATE TABLE departments (
--    department_id INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '部署ID',
--    PRIMARY KEY (department_id),
--    name VARCHAR(20) NOT NULL COMMENT '部署名',
--    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '作成日時',
--    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
--        ON UPDATE CURRENT_TIMESTAMP COMMENT '更新日時'
--) COMMENT='部署';


--Q2--

--ALTER TABLE people
--ADD COLUMN department_id INT UNSIGNED NULL
--AFTER email;


--Q3--

--INSERT INTO departments (name)
--  VALUES
--  ('営業'),
--  ('開発'),
--  ('経理'),
--  ('人事'),
--  ('情報システム');

--INSERT INTO people (name, department_id)
--  VALUES
--  ('歩', 1),
--  ('ポーン', 1),
--  ('香車', 1),
--  ('ルーク', 2),
--  ('桂馬', 2),
--  ('ナイト', 2),
--  ('角行', 2),
--  ('ビショップ', 3),
--  ('飛車', 4),
--  ('クイーン', 5);

--INSERT INTO reports (person_id, content)
--  VALUES
--  (7, "あいうえおかきくけこ"),
--  (8, "さしすせそたちつてと"),
--  (9, "たちつてとなにぬねの"),
--  (10, "はひふへほまみむめも"),
--  (11, "やいゆえよらりるれろ"),
--  (12, "わいうえをがぎぐげご"),
--  (13, "がぎぐげござじずぜぞ"),
--  (14, "だぢづでどばびぶべぼ"),
--  (15, "ぱぴぷぺぽあいうえお"),
--  (16, "かきくけこさしすせそ");


--Q4--

--UPDATE people SET 
--department_id = 5 
--WHERE person_id <= 6;


--Q5--

--SELECT name, age 
--FROM people 
--WHERE gender = 1 
--ORDER BY age DESC;


--Q6--

--テーブル・レコード・カラムという3つの単語を適切に使用して、下記のSQL文を日本語で説明してください。

--SELECT
  --`name`, `email`, `age`
--FROM
  --`people`
--WHERE
  --`department_id` = 1
--ORDER BY
  --`created_at`;

  --説明--
  --上記のSQL文は、peopleテーブルにあるレコードのうち、
  --department_idの値が1のレコードのカラム(name,email,age)を
  --created_atの値を基準に昇順で表示させるものである。


--Q7--

--SELECT name 
--FROM people 
--WHERE age between 20 and 29 AND gender = 2 
--OR age between 40 and 49 AND gender = 1;


--Q8--

--SELECT name 
--FROM people 
--WHERE department_id = 1;


--Q9--

--SELECT AVG(age) average_age 
--FROM people 
--WHERE department_id = 2 AND gender = 2;


--Q10--

--SELECT p.name, d.name, r.content
--FROM people p
--JOIN departments d ON p.department_id = d.department_id
--JOIN reports r ON p.person_id = r.person_id;


--Q11--

--SELECT p.name
--FROM people p
--LEFT JOIN reports r ON p.person_id = r.person_id
--WHERE r.content IS NULL;