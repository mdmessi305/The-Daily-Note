-- Starter schema for The Daily Note (Supabase / PostgreSQL)
-- Review and apply with a developer before production use.
create extension if not exists pgcrypto;

create table if not exists public.messes (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.mess_members (
  id uuid primary key default gen_random_uuid(),
  mess_id uuid not null references public.messes(id) on delete cascade,
  user_id uuid references auth.users(id) on delete set null,
  full_name text not null,
  phone text,
  role text not null default 'member' check (role in ('admin','member')),
  created_at timestamptz not null default now()
);

create table if not exists public.meal_entries (
  id uuid primary key default gen_random_uuid(),
  mess_id uuid not null references public.messes(id) on delete cascade,
  member_id uuid not null references public.mess_members(id) on delete cascade,
  meal_date date not null,
  meal_count numeric(8,2) not null default 1 check (meal_count >= 0),
  note text,
  created_at timestamptz not null default now()
);

create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  mess_id uuid not null references public.messes(id) on delete cascade,
  member_id uuid references public.mess_members(id) on delete set null,
  transaction_date date not null,
  type text not null check (type in ('deposit','expense')),
  amount numeric(12,2) not null check (amount > 0),
  category text,
  description text not null,
  created_at timestamptz not null default now()
);

-- Enable RLS before exposing these tables to client applications.
alter table public.messes enable row level security;
alter table public.mess_members enable row level security;
alter table public.meal_entries enable row level security;
alter table public.transactions enable row level security;

-- Production RLS policies must be added after deciding invitation,
-- membership and admin workflows. Do not expose tables with RLS enabled
-- but no tested access policies and do not use a service-role key in a browser.
