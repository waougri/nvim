-- ~/.config/nvim/lua/config/lazy.lua

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", repo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Set leader keys before plugins load
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load all plugins from config/plugins.lua
require("lazy").setup({
  spec = { { import = "plugins.plugs" } },
  install = { colorscheme = { "catppuccin", "nordic" } },
  checker = { enabled = true },
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
    },
  },
})

-- LSP capabilities
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Neo-tree default setup
vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>")
require("neo-tree").setup({
  close_if_last_window = false,
  popup_border_style = "NC",
  enable_git_status = true,
  enable_diagnostics = true,
  default_component_configs = {
    indent = { indent_size = 2, padding = 1, with_markers = true, indent_marker = "│", last_indent_marker = "└" },
    icon = { folder_closed = "", folder_open = "", folder_empty = "󰜌" },
  },
  window = { position = "left", width = 35 },
})

-- Mason LSP auto-setup
require("mason-lspconfig").setup {
  ensure_installed = { "lua_ls", "vimls", "clangd", "jdtls" },
}

-- Fidget for LSP progress
require("fidget").setup()

-- Lualine
require('lualine').setup({
  options = { theme = 'nordic', section_separators = '', component_separators = '' }
})

-- CMP completion
require("cmp").setup()

-- Error lens
require("error-lens").setup()

-- Default settings
vim.wo.number = true
vim.wo.relativenumber = true
vim.cmd([[colorscheme nordic]])

