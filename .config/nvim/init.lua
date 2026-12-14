vim.opt.termguicolors = false
vim.cmd.colorscheme("vim")

vim.opt.number = true

-- ── readable highlights for the monochrome terminal palette ──────
-- the terminal (kitty) maps every "colour" to a light grey, so any highlight that puts a
-- coloured background behind default text became light-on-light. These
-- redefine those groups: problems are underlined, the rest is light text
-- on dark grey.  cterm 0 = #111, 8 = #484848, 7 = #bdbdbd, 15 = #f5f5f5,
-- 235-240 = dark greys (#262626 … #585858).
local function mono_highlights()
  local hl = function(name, opts) vim.api.nvim_set_hl(0, name, opts) end
  -- errors: bold underlined white text, no block behind it
  hl("Error",             { ctermfg = 15, bold = true, underline = true })
  hl("ErrorMsg",          { ctermfg = 15, bold = true })
  hl("NvimInternalError", { ctermfg = 15, bold = true })
  -- spelling: just an underline
  hl("SpellBad",   { undercurl = true })
  hl("SpellCap",   { underline = true })
  hl("SpellRare",  { underline = true })
  hl("SpellLocal", { underline = true })
  -- matching bracket
  hl("MatchParen", { ctermfg = 15, ctermbg = 238, bold = true })
  -- diffs
  hl("DiffAdd",    { ctermfg = 15, ctermbg = 236 })
  hl("DiffChange", { ctermbg = 235 })
  hl("DiffDelete", { ctermfg = 8 })
  hl("DiffText",   { ctermfg = 0, ctermbg = 7 })
  -- misc
  hl("Conceal",      { ctermfg = 8 })
  hl("CursorColumn", { ctermbg = 235 })
  hl("ColorColumn",  { ctermbg = 235 })
  hl("PmenuSbar",    { ctermbg = 236 })
  hl("PmenuThumb",   { ctermbg = 7 })
end
mono_highlights()
vim.api.nvim_create_autocmd("ColorScheme", { callback = mono_highlights })
