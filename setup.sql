-- רשימת קניות משפחתית: הדביקי את כל הקובץ ב-Supabase > SQL Editor ולחצי Run

create table if not exists shopping_items (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  cat text not null default 'אחר',
  qty int not null default 1,
  done boolean not null default false,
  added_by text,
  created_at timestamptz not null default now()
);

create table if not exists shopping_catalog (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  cat text not null default 'אחר',
  created_at timestamptz not null default now()
);

alter table shopping_items enable row level security;
alter table shopping_catalog enable row level security;

drop policy if exists "family edit items" on shopping_items;
create policy "family edit items" on shopping_items for all to anon, authenticated using (true) with check (true);
drop policy if exists "family edit catalog" on shopping_catalog;
create policy "family edit catalog" on shopping_catalog for all to anon, authenticated using (true) with check (true);

-- עדכון חי בין הטלפונים
do $$ begin
  begin alter publication supabase_realtime add table shopping_items; exception when duplicate_object then null; end;
  begin alter publication supabase_realtime add table shopping_catalog; exception when duplicate_object then null; end;
end $$;

-- המוצרים מהקבלה של יוחננוף
insert into shopping_catalog (name, cat) values
('עגבניות','ירקות ופירות'),('מלפפונים','ירקות ופירות'),('עגבניות שרי','ירקות ופירות'),('חצילים','ירקות ופירות'),
('קישואים','ירקות ופירות'),('תפוחי אדמה','ירקות ופירות'),('בצל יבש','ירקות ופירות'),('בצל ירוק','ירקות ופירות'),
('שום','ירקות ופירות'),('בטטה','ירקות ופירות'),('פלפל חריף','ירקות ופירות'),('דלעת','ירקות ופירות'),
('כוסברה','ירקות ופירות'),('פטרוזיליה','ירקות ופירות'),('שמיר','ירקות ופירות'),('נקטרינה','ירקות ופירות'),
('שזיף אדום','ירקות ופירות'),('אפרסק','ירקות ופירות'),('קולורבי','ירקות ופירות'),('ענבים לבנים','ירקות ופירות'),
('ענבים אדומים','ירקות ופירות'),('מנגו','ירקות ופירות'),('מלון','ירקות ופירות'),('אבטיח','ירקות ופירות'),
('אסאדו ללא עצם','בשר ועוף'),('אונטריב','בשר ועוף'),('שניצל עוף','בשר ועוף'),('פרגיות','בשר ועוף'),('כרעיים','בשר ועוף'),
('כנפיים','בשר ועוף'),('פיקניה','בשר ועוף'),('כבד','בשר ועוף'),('לבבות','בשר ועוף'),('בשר לחמין','בשר ועוף'),
('גבינה לבנה 9%','חלב וגבינות'),('בולגרית 5% פרוסה','חלב וגבינות'),('גבינה צהובה פרוסה','חלב וגבינות'),
('מנצ''גו פרוס','חלב וגבינות'),('פקורינו פרוס','חלב וגבינות'),('שמנת 15%','חלב וגבינות'),('יוגורט ביו 3%','חלב וגבינות'),
('חלב 3%','חלב וגבינות'),('גבינה 5%','חלב וגבינות'),
('עדשים ירוקות','מזווה'),('אורז יסמין','מזווה'),('פתיתי אורז','מזווה'),('בצלצלי שאלוט','מזווה'),
('זיתים בלימון','מזווה'),('טחינה גולמית','מזווה'),('ממרח טחינה','מזווה'),
('קוקה קולה זירו','שתייה'),
('מגבות נייר','ניקיון ובית'),('תבניות אלומיניום','ניקיון ובית'),('נייר אפייה','ניקיון ובית'),
('סבון כלים','ניקיון ובית'),('אקונומיקה','ניקיון ובית')
on conflict (name) do nothing;
