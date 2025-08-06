-- Database schema for Dallas Property Scraper
-- Run this in your Supabase SQL editor

-- Properties table
CREATE TABLE IF NOT EXISTS properties (
    id SERIAL PRIMARY KEY,
    account_number VARCHAR(50) UNIQUE NOT NULL,
    address TEXT NOT NULL,
    improvement_value DECIMAL(12,2),
    land_value DECIMAL(12,2),
    total_market_value DECIMAL(12,2),
    year_built INTEGER,
    living_area INTEGER,
    cad_url TEXT,
    subdivision VARCHAR(255),
    block VARCHAR(50),
    city_block VARCHAR(50),
    lot1 VARCHAR(50),
    lot2 VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Owners table
CREATE TABLE IF NOT EXISTS owners (
    id SERIAL PRIMARY KEY,
    owner_name VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Ownership history table
CREATE TABLE IF NOT EXISTS ownership_history (
    id SERIAL PRIMARY KEY,
    property_account_number VARCHAR(50) NOT NULL,
    owner_id INTEGER NOT NULL,
    start_year INTEGER NOT NULL,
    end_year INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    FOREIGN KEY (property_account_number) REFERENCES properties(account_number) ON DELETE CASCADE,
    FOREIGN KEY (owner_id) REFERENCES owners(id) ON DELETE CASCADE
);

-- Value history table
CREATE TABLE IF NOT EXISTS value_history (
    id SERIAL PRIMARY KEY,
    property_account_number VARCHAR(50) NOT NULL,
    year INTEGER NOT NULL,
    total_market_value DECIMAL(12,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    FOREIGN KEY (property_account_number) REFERENCES properties(account_number) ON DELETE CASCADE
);

-- Exemptions table
CREATE TABLE IF NOT EXISTS exemptions (
    id SERIAL PRIMARY KEY,
    property_account_number VARCHAR(50) NOT NULL,
    code VARCHAR(10) NOT NULL,
    start_year INTEGER NOT NULL,
    end_year INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    FOREIGN KEY (property_account_number) REFERENCES properties(account_number) ON DELETE CASCADE
);

-- Property documents table
CREATE TABLE IF NOT EXISTS property_documents (
    id SERIAL PRIMARY KEY,
    property_account_number VARCHAR(50) NOT NULL,
    document_type VARCHAR(100),
    grantor TEXT,
    grantee TEXT,
    filing_date DATE,
    instrument_number VARCHAR(50),
    book_and_page VARCHAR(50),
    summary TEXT,
    document_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    FOREIGN KEY (property_account_number) REFERENCES properties(account_number) ON DELETE CASCADE
);

-- Indexes for better performance
CREATE INDEX IF NOT EXISTS idx_properties_account_number ON properties(account_number);
CREATE INDEX IF NOT EXISTS idx_owners_name ON owners(owner_name);
CREATE INDEX IF NOT EXISTS idx_ownership_history_property ON ownership_history(property_account_number);
CREATE INDEX IF NOT EXISTS idx_value_history_property ON value_history(property_account_number);
CREATE INDEX IF NOT EXISTS idx_exemptions_property ON exemptions(property_account_number);
CREATE INDEX IF NOT EXISTS idx_property_documents_property ON property_documents(property_account_number);

-- Enable Row Level Security (RLS) - optional for security
-- ALTER TABLE properties ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE owners ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE ownership_history ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE value_history ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE exemptions ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE property_documents ENABLE ROW LEVEL SECURITY;