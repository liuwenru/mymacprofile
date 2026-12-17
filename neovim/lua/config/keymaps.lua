-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

if vim.env.TMUX then
  -- Process the release first to finish the selection, then copy and restore it.
  vim.keymap.set("x", "<LeftRelease>", '<LeftRelease>"+ygv', { desc = "Copy mouse selection to system clipboard" })
end
