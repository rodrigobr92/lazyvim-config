-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- My easy keymaps
vim.keymap.set("n", "ç", "", { desc = "Easy Keymaps", noremap = true, silent = true })

vim.keymap.set("n", "çh", "^", { desc = "Move beggining line", noremap = true, silent = true })
vim.keymap.set("n", "çl", "$", { desc = "Move end line", noremap = true, silent = true })
vim.keymap.set("n", "çk", "gg", { desc = "Move beggining file", noremap = true, silent = true })
vim.keymap.set("n", "çj", "G", { desc = "Move end file", noremap = true, silent = true })

-- Easy paste without replace
vim.keymap.set("x", "çv", [["_dP]], { desc = "Paste without replacing buffer" })

-- Easy save file
vim.keymap.set({ "n", "v" }, "çs", ":w<CR>", { desc = "Save file", noremap = true, silent = true })

-- Remove buffer
vim.keymap.set({ "n", "v" }, "çw", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer", noremap = true, silent = true })

-- New file
vim.keymap.set("n", "çn", "<cmd>enew<cr>", { desc = "New file", noremap = true, silent = true })

-- Open lazygit
vim.keymap.set("n", "çg", function()
  Snacks.lazygit()
end, { desc = "Git", noremap = true, silent = true })

-- Remove marks
vim.keymap.set("n", "çm", ":delm!<CR>", { desc = "Remove marks", noremap = true, silent = true })

-- Toggle fold
vim.keymap.set({ "n", "v" }, "çz", "za", { desc = "Toggle fold", noremap = true, silent = true })

-- Format
vim.keymap.set(
  { "n", "v" },
  "çf",
  LazyVim.pick("grep", { root = true }),
  { desc = "format", noremap = true, silent = true }
)

-- commenting
vim.keymap.set({ "n", "v" }, "çc", "<cmd>normal gcc<cr>fa<bs>", { desc = "Comment" })

-- Find files by name
vim.keymap.set(
  { "n", "v" },
  "ço",
  LazyVim.pick("files", { root = true }),
  { desc = "Open files", noremap = true, silent = true }
)

-- Search and replace word
vim.keymap.set("n", "çr", [[:%s/\<<C-r><C-w>\>//gcI<Left><Left><Left><Left>]], { desc = "search and replace word" })

-- Open dashboard
vim.keymap.set("n", "çq", function()
  vim.cmd("%bdelete!") -- Close all buffers
  Snacks.dashboard() -- open dashboard
end, { desc = "Close session & open dashboard" })

-- Stlit config
vim.keymap.set({ "n", "v" }, "çt", "", { desc = "Split config", noremap = true, silent = true })

-- Vertical Split
vim.keymap.set({ "n", "v" }, "çtv", ":vsplit<CR>", { desc = "Vertical Split", noremap = true, silent = true })

vim.keymap.set({ "n", "v" }, "çtu", function()
  vim.cmd("vertical resize +25") -- Increase width by 5 columns
end, { desc = "Scale up split size", noremap = true, silent = true })

vim.keymap.set({ "n", "v" }, "çtd", function()
  vim.cmd("vertical resize -25") -- Increase width by 5 columns
end, { desc = "Scale down split size", noremap = true, silent = true })

vim.keymap.set({ "n", "v" }, "çte", function()
  local cur_win = vim.api.nvim_get_current_win()
  local new_width = math.floor(vim.o.columns / vim.fn.winnr("$")) -- Calculate width for even vertical split
  -- Resize current window and its vertical neighbors
  vim.api.nvim_win_set_width(cur_win, new_width)
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if win ~= cur_win and vim.api.nvim_win_get_config(win).row == vim.api.nvim_win_get_config(cur_win).row then
      vim.api.nvim_win_set_width(win, new_width)
    end
  end
end, { desc = "Resize splits evenly" })

vim.keymap.set("n", "J", "mzJ`z", { desc = "Merge lines without moving cursor to the end" })

vim.keymap.set("n", "Q", "<nop>", { desc = "" })

-- vim.keymap.set({ "n", "v" }, "d", '"_d', { desc = "Delete without copying" })

if vim.g.neovide then
  vim.keymap.set({ "n", "v" }, "<C-.>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.05<CR>")
  vim.keymap.set({ "n", "v" }, "<C-,>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.05<CR>")
  vim.keymap.set({ "n", "v" }, "<C-0>", ":lua vim.g.neovide_scale_factor = 1<CR>")
end
