# Dallas Property Scraper

A comprehensive web scraping system for Dallas County property assessment data and clerk records, with data storage in Supabase.

## Features

- **Property Assessment Scraping**: Extracts property details, values, ownership history, and exemptions
- **Clerk Record Scraping**: Finds related legal documents using property legal descriptions
- **Data Storage**: Stores all data in Supabase with proper relationships
- **Data Deduplication**: Uses upsert operations to avoid duplicate records
- **Error Handling**: Comprehensive error handling and logging

## Prerequisites

- Node.js 18+ 
- Supabase account and project
- Dallas County property access (for actual scraping)

## Setup

### 1. Install Dependencies

```bash
npm install
```

### 2. Environment Configuration

Copy the example environment file and configure your Supabase credentials:

```bash
cp .env.example .env
```

Edit `.env` with your Supabase project details:
```
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_anon_key
```

### 3. Database Setup

Run the SQL schema in your Supabase SQL editor:

```bash
# Copy the contents of database-schema.sql and run it in Supabase
```

### 4. Build the Project

```bash
npm run build
```

## Usage

### Development Mode

```bash
npm run dev
```

### Production Mode

```bash
npm run build
npm start
```

## Project Structure

```
├── main.ts                          # Main entry point
├── scrapers/
│   └── dallas/
│       ├── assessment-scraper.ts    # Property assessment scraper
│       └── clerk-scraper.ts         # Clerk records scraper
├── package.json                     # Dependencies and scripts
├── tsconfig.json                    # TypeScript configuration
├── database-schema.sql              # Database schema
└── .env.example                     # Environment variables template
```

## Database Schema

The system uses these Supabase tables:

- **properties**: Core property information
- **owners**: Owner records
- **ownership_history**: Historical ownership data
- **value_history**: Property value changes over time
- **exemptions**: Tax exemption records
- **property_documents**: Clerk document records

## Configuration

### Adding Properties to Scrape

Edit the `propertiesToScrape` array in `main.ts`:

```typescript
const propertiesToScrape = [
    { addressNumber: '9920', streetName: 'Gulf Palm' },
    // Add more properties here
];
```

## TODO

- [ ] Implement actual web scraping logic in assessment-scraper.ts
- [ ] Implement actual web scraping logic in clerk-scraper.ts
- [ ] Add rate limiting and respect robots.txt
- [ ] Add retry logic for failed requests
- [ ] Add data validation and sanitization
- [ ] Add unit tests
- [ ] Add logging to file
- [ ] Add progress tracking for large datasets

## Legal Considerations

- Ensure compliance with website terms of service
- Implement appropriate rate limiting
- Respect robots.txt files
- Consider data usage rights and privacy laws

## License

MIT License - see LICENSE file for details