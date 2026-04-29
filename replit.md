# Agaah Lab

A Flutter web application with a clinical/technical aesthetic, using Supabase for backend services.

## Architecture

- **Framework**: Flutter (SDK ^3.5.0, using Flutter 3.32.0 / Dart 3.8.0)
- **Backend**: Supabase (authentication + PostgreSQL database)
- **Styling**: Roboto Mono font, Material Design 3 with sharp edges, Paper White/Charcoal palette

## Project Structure

```
lib/
  main.dart                     - App entry point, Supabase initialization
  screens/
    induction_screen.dart       - Registration/login screen with personal ID generation
    agaah_station_screen.dart   - Main workspace after authentication
    agaah_station.dart          - Re-export file for agaah_station_screen.dart
web/                            - Flutter web platform files
build/web/                      - Compiled Flutter web output (not committed)
```

## Environment Variables

Stored in `.env` (also bundled as a Flutter asset):
- `SUPABASE_URL` - Supabase project URL
- `SUPABASE_ANON_KEY` - Supabase anonymous/publishable key

## Supabase Schema

- `profiles` table: `id`, `full_name`, `personal_id`, `credibility_score`
- `ustad_prompts` table: `id`, `trigger_event`, `prompt_english`, `prompt_urdu`
- Anonymous sign-in must be enabled in Supabase Authentication settings

## Running the App

The workflow `Start application` runs `bash start.sh` which:
1. Builds the Flutter web app to `build/web/`
2. Serves the static files via `serve.js` on port 5000

## Flutter Installation

Flutter SDK (3.32.0) is manually installed to `/home/runner/flutter/`.
- Download: `https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.32.0-stable.tar.xz`
- Extract to `/home/runner/`

## Key Files

- `start.sh` - Build and serve script
- `serve.js` - Node.js static file server on port 5000
- `pubspec.yaml` - Flutter dependencies (supabase_flutter, flutter_dotenv, google_fonts)
