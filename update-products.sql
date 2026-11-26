-- עדכון מוצרים קבועים (להריץ רק אם setup.sql כבר הורץ קודם)
delete from shopping_catalog where name in ('חלב 1%','יוגורט ביו');
insert into shopping_catalog (name, cat) values
('כנפיים','בשר ועוף'),('פיקניה','בשר ועוף'),('כבד','בשר ועוף'),('לבבות','בשר ועוף'),('בשר לחמין','בשר ועוף'),
('חלב 3%','חלב וגבינות'),('יוגורט ביו 3%','חלב וגבינות'),('גבינה לבנה 9%','חלב וגבינות')
on conflict (name) do update set cat = excluded.cat;
