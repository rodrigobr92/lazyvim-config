-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.winbar = "%=%m %f"
vim.g.have_nerd_font = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2

vim.opt.wrap = true

vim.opt.scrolloff = 8

if vim.g.neovide then
  vim.g.neovide_scale_factor = 0.8
  vim.g.neovide_opacity = 0.95
  vim.g.neovide_hide_mouse_when_typing = true
  vim.g.neovide_refresh_rate = 240
end
