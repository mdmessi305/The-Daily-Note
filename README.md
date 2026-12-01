# The Daily Note — MVP

A responsive, installable PWA starter for mess/room management.

## Included in this starter
- Dashboard: members, meal totals, deposits, expenses and current-month balance
- Member list and basic member records
- Daily meal entries by member
- Deposit and shared expense records
- English/Bangla interface toggle
- CSV exports (Excel-compatible)
- Printable statement (browser Print → Save as PDF)
- JSON backup and restore
- PWA manifest and service worker for Android "Add to Home screen"

## Run locally
Because the app uses a service worker, run it from a local web server:
```bash
python -m http.server 8000
```
Open `http://localhost:8000`.

## Deploy
Upload the project folder to a static host such as Vercel, Netlify or Cloudflare Pages. No build command is required; the output directory is the project root.

## Important current limitations
This is an MVP prototype. Records are stored in the browser's localStorage on one device. The demo does **not** yet include secure login, role-based authorization, shared multi-device live data, or automatic cloud backup. Do not enter sensitive or important real financial data until a backend and authentication have been configured.

## Next production milestone
Connect Supabase or Firebase for:
1. Email/password authentication and Admin/Member roles
2. Shared database tables for messes, members, meal entries, deposits and expenses
3. Row-level security so each mess can only access its own data
4. Cloud backup and restore
5. Server-side monthly summaries and audit trail

A database design and starter SQL are in `supabase-schema.sql`.
