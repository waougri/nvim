-- ~/.config/nvim/lua/config/plugins.lua

return {
  -- Colorschemes
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function() vim.cmd.colorscheme("catppuccin") end,
  },
  {
    'AlexvZyl/nordic.nvim',
    lazy = false,
    priority = 1000,
    config = function() require('nordic').load() end,
  },

  -- UI & aesthetics
  { 'nvim-lualine/lualine.nvim', dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function() 
      require('lualine').setup({
        options = { theme = 'nordic', section_separators = '', component_separators = '' }
      }) 
    end
  },
  { 'lukas-reineke/indent-blankline.nvim', version ="2.20.8" , config = function()
      require('indent_blankline').setup({ show_end_of_line = true, space_char_blankline = " " }) 
    end
  },
  { 'akinsho/bufferline.nvim', dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
      require('bufferline').setup({
        options = { numbers = "none", separator_style = "slant" }
      })
    end
  },
  { 'goolord/alpha-nvim', config = function()
      require('alpha').setup(require('alpha.themes.startify').config)
    end
  },
  { 'rcarriga/nvim-notify', config = function()
      vim.notify = require('notify')
    end
  },
  { 'folke/twilight.nvim', config = function() require('twilight').setup() end },
  { 'norcalli/nvim-colorizer.lua', config = function() require('colorizer').setup() end },

  -- File explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("neo-tree").setup({
        close_if_last_window = false,
        popup_border_style = "NC",
        enable_git_status = true,
        enable_diagnostics = true,
        default_component_configs = {
          indent = { indent_size = 2, padding = 1, with_markers = true, indent_marker = "│", last_indent_marker = "└", expander_collapsed = "", expander_expanded = "" },
          icon = { folder_closed = "", folder_open = "", folder_empty = "󰜌" },
        },
        window = {
          position = "left",
          width = 35,
          mappings = {
            ["<space>"] = "toggle_node",
            ["<cr>"] = "open",
            ["d"] = "delete",
            ["r"] = "rename",
            ["a"] = "add",
            ["A"] = "add_directory",
            ["x"] = "cut_to_clipboard",
            ["y"] = "copy_to_clipboard",
            ["p"] = "paste_from_clipboard",
            ["q"] = "close_window",
          },
        },
      })
    end
  },

  -- Telescope & extensions
  { 'nvim-telescope/telescope.nvim', dependencies = { 'nvim-lua/plenary.nvim' },
    config = function() 
      require('telescope').setup{} 
    end
  },
  { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },

  -- LSP & Autocompletion
  { 'neovim/nvim-lspconfig' },
  { 'williamboman/mason.nvim', config = function() require('mason').setup() end },
  { 'williamboman/mason-lspconfig.nvim', config = function()
      require('mason-lspconfig').setup({ ensure_installed = { "lua_ls", "vimls", "clangd", "jdtls" } })
    end
  },
  { 'hrsh7th/nvim-cmp', dependencies = {
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-buffer',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-cmdline',
      'saadparwaiz1/cmp_luasnip',
      'L3MON4D3/LuaSnip',
    },
    config = function()
      local cmp = require('cmp')
      local luasnip = require('luasnip')
      cmp.setup({
        snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
        mapping = cmp.mapping.preset.insert({
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
          ['<Tab>'] = cmp.mapping.select_next_item(),
          ['<S-Tab>'] = cmp.mapping.select_prev_item(),
        }),
        sources = cmp.config.sources({ { name = 'nvim_lsp' }, { name = 'luasnip' } }, { { name = 'buffer' }, { name = 'path' } }),
        window = {
          completion = cmp.config.window.bordered({ max_width = 80, max_height = 15 }),
          documentation = cmp.config.window.bordered({ max_width = 80, max_height = 20 }),
        },
      })
    end
  },

  -- LSP helpers
  { 'folke/neodev.nvim' },
  { 'j-hui/fidget.nvim', config = function() require('fidget').setup() end },
  { 'folke/which-key.nvim', config = function() require("which-key").setup() end },
  { 'chikko80/error-lens.nvim', event = "BufRead", dependencies = { "nvim-telescope/telescope.nvim" }, config = function() require('error-lens').setup() end },

  -- Git
  { 'lewis6991/gitsigns.nvim', config = function() require('gitsigns').setup() end },

  -- Floating terminal
  { 'akinsho/toggleterm.nvim', version = "*", config = function()
      require('toggleterm').setup({ size = 20, open_mapping = [[<c-\>]], direction = 'float', close_on_exit = true })
    end
  },

  -- Treesitter + extras
  { 'nvim-treesitter/nvim-treesitter', build = ":TSUpdate", config = function()
      require('nvim-treesitter.configs').setup({
        ensure_installed = { "c", "cpp", "lua", "python", "java", "json", "bash" },
        highlight = { enable = true },
        indent = { enable = true },
        incremental_selection = { enable = true },
        textobjects = { enable = true },
      })
    end
  },
  { 'nvim-treesitter/nvim-treesitter-textobjects', after = 'nvim-treesitter' },

  -- Productivity / QoL
  { 'numToStr/Comment.nvim', config = function() require('Comment').setup() end },
  { 'nvim-surround', tag = "*", config = function() require('nvim-surround').setup() end },
  { 'folke/trouble.nvim', dependencies = "nvim-tree/nvim-web-devicons", config = function() require('trouble').setup() end },
  { 'folke/zen-mode.nvim', config = function() require('zen-mode').setup() end },
  { 'folke/todo-comments.nvim', dependencies = "nvim-lua/plenary.nvim", config = function() require('todo-comments').setup() end },
	-- ~/.config/nvim/lua/plugins/plugs.lua
  -- ... other plugins

  -- Surround plugin


}

