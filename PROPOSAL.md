# PROPOSAL — ShelfMate

## The user and the sentence
A university student finds a book in the Open Library catalogue and tracks it on a personal shelf (want to read / reading / returned) with a due date for library loans.

## Features
Each feature is a folder under `lib/features/`, owner: me (solo project).

| Feature | What it does |
| --- | --- |
| `catalogue` | search-as-you-type over Open Library with infinite scroll, book detail, file cache for offline |
| `shelf` | personal shelf: CRUD of entries (add, change status, due date, note, delete) |
| `account` | login / sign out (token gate), profile & settings (theme), about |

## Screens (8)
1. Welcome (first launch: what the app does + "Sign in")
2. Login (fields with validation, error under the field)
3. Catalogue — search + infinite list (loading / empty / error / data + stale banner)
4. Book detail (description, authors, "Add to shelf" or current status)
5. My shelf — list with status chips (four states)
6. Shelf entry form — add / edit (status, due date, note; validation)
7. Settings (theme: system / light / dark, sign out)
8. About (version, mode, environment, host)

## Data
- **Catalogue (public API):** Open Library — `search.json?q=…&page=…&limit=…`, `works/{id}.json` for details. No API key.
- **Collection (CRUD backend):** MockAPI.io (or local Mockoon as fallback), resource `shelf`; base URL goes to TEAM.md.
- **Book:** `workKey`, `title`, `authors` (list — nested), `firstPublishYear?`, `coverId?`, `description?` (nullable; detail only).
- **ShelfEntry:** `id`, `workKey`, `title`, `coverId?`, `status` (enum), `dueDate?`, `note?`, `addedAt`.
- **Join (F5):** `BookOnShelf(book, entry?)` — the detail screen and the catalogue list show whether a book is already on my shelf; done in a model, with a test.

## Storage and device
- token → secure storage
- theme mode + last search query → shared preferences
- catalogue cache (last results, book details) → file, with write time for the stale banner
- device feature: camera (photo of the physical book / loan slip, attached to a shelf entry) — may be swapped for another device feature after approval

## Split
Solo: I own all features (`catalogue`, `shelf`, `account`), `core/`, tests and release, and I demo all of them. (To be confirmed with the instructor — see TEAM.md.)

## Risks
1. Open Library is slow or down → catalogue falls back to the file cache; fakes carry a static list of books so the demo works offline.
2. MockAPI free tier limits (resources / requests) → switch to a local Mockoon with the same routes.
