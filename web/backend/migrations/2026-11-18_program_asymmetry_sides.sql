-- Deficit side per movement for each VALD program, e.g. {"shoulder|push": "L"}.
--
-- asymmetry_values only keeps the size of each left/right gap, so a later program
-- could say "was 14.3%" but not which side it was. The check step now reads the
-- side from the VALD export and the approve step stores it here. Older programs
-- stay NULL (their side was never kept).
--
-- Run once in the Supabase SQL editor BEFORE deploying the code that reads it:
-- /api/check selects this column and fails if it does not exist.

ALTER TABLE programs ADD COLUMN IF NOT EXISTS asymmetry_sides JSONB;
