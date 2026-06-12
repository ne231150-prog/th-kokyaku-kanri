create table stores (
  id uuid primary key default gen_random_uuid(),
  store_login_id text unique not null,
  password text not null,
  created_at timestamp with time zone default now()
);

create table customers (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references stores(id) on delete cascade,
  customer_code text not null,
  name text not null,
  staff_name text,
  phone text,
  age_group text,
  gender text,
  tops_size text,
  bottoms_size text,
  favorite_color text,
  preference text,
  memo text,
  next_action_date text,
  next_suggestion text,
  created_at timestamp with time zone default now()
);

create table purchases (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references stores(id) on delete cascade,
  customer_id uuid references customers(id) on delete cascade,
  purchase_date text,
  product_name text,
  price numeric default 0,
  image_url text,
  created_at timestamp with time zone default now()
);

create table conversations (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references stores(id) on delete cascade,
  customer_id uuid references customers(id) on delete cascade,
  talk_date text,
  summary text,
  detail text,
  next_action text,
  created_at timestamp with time zone default now()
);

alter table stores enable row level security;
alter table customers enable row level security;
alter table purchases enable row level security;
alter table conversations enable row level security;

-- プロトタイプ用。実運用ではSupabase Auth＋RLSを厳格化してください。
create policy "prototype stores" on stores for all using (true) with check (true);
create policy "prototype customers" on customers for all using (true) with check (true);
create policy "prototype purchases" on purchases for all using (true) with check (true);
create policy "prototype conversations" on conversations for all using (true) with check (true);
