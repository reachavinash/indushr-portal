-- Run this in your Supabase SQL Editor to create the HRMS tables

-- 1. Employees table
CREATE TABLE IF NOT EXISTS employees (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  emp_code TEXT NOT NULL UNIQUE,
  full_name TEXT NOT NULL,
  department TEXT NOT NULL,
  designation TEXT NOT NULL,
  base_salary NUMERIC NOT NULL,
  leave_balance INTEGER NOT NULL DEFAULT 18,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Leave Requests table
CREATE TABLE IF NOT EXISTS leave_requests (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  emp_name TEXT NOT NULL,
  leave_type TEXT NOT NULL CHECK (leave_type IN ('CL', 'SL')),
  days INTEGER NOT NULL CHECK (days > 0),
  reason TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'Pending' CHECK (status IN ('Pending', 'Approved', 'Rejected')),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Disable RLS for demo mode (no login screen required)
ALTER TABLE employees DISABLE ROW LEVEL SECURITY;
ALTER TABLE leave_requests DISABLE ROW LEVEL SECURITY;
