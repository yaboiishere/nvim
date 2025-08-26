-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- nmap <leader>GG :Git<CR>
-- nmap <leader>GP :Git push<CR>
--
-- translate to lua

vim.keymap.set("n", "<leader>GG", ":Git<CR>", { desc = "Git" })
vim.keymap.set("n", "<leader>GP", ":Git push<CR>", { desc = "Git Push" })

-- nmap ]h <Plug>(GitGutterNextHunk)
-- nmap [h <Plug>(GitGutterPrevHunk)
--
vim.keymap.set("n", "]h", ":GitGutterNextHunk<CR>", { desc = "GitGutter Next Hunk" })
vim.keymap.set("n", "[h", ":GitGutterPrevHunk<CR>", { desc = "GitGutter Previous Hunk" })

-- function! ToggleGstatus() abort
--   for l:winnr in range(1, winnr('$'))
--     if !empty(getwinvar(l:winnr, 'fugitive_status'))
--       exe l:winnr 'close'
--       return
--     endif
--   endfor
--   keepalt Git
-- endfunction
-- nnoremap gs :call ToggleGstatus()<CR>

-- keymap("n", "[e", "<cmd>Lspsaga diagnostic_jump_prev<CR>")
-- keymap("n", "]e", "<cmd>Lspsaga diagnostic_jump_next<CR>")
-- keymap("n", "<leader>ee", "<cmd>Lspsaga diagnostic_jump_next<CR>")
-- keymap("n", "<leader>eq", "<cmd>Lspsaga diagnostic_jump_prev<CR>")
