return {
  -- Detect tabstop and shiftwidth automatically
  'tpope/vim-sleuth',

  -- Navigate between tmux panes with ctrl-h/j/k/l
  'christoomey/vim-tmux-navigator',
  'terrastruct/d2-vim',
  'aklt/plantuml-syntax',
  'ThePrimeagen/vim-be-good',

  -- Run stuff in the background like :Make. :Copen to see the results
  'tpope/vim-dispatch',

  -- "gc" to comment visual regions/lines
  { 'numToStr/Comment.nvim', opts = {} },

  -- Surround [selection/motion] in quotes/<tags>, and delete surrounding ..
  -- add: ysiw"   delete:  ds"    change:  cs"'
  { "kylechui/nvim-surround", opts = {} },

  -- Jump to last position when re-opening file
  { 'ethanholz/nvim-lastplace', opts = {} },

  {
    'brenoprata10/nvim-highlight-colors',
    opts = {
      enable_short_hex = false,
      enable_hsl_without_function = false,
      exclude_filetypes = { 'csv', 'tsv' },
      exclude_buffer = function(bufnr) return vim.fn.getfsize(vim.api.nvim_buf_get_name(bufnr)) > 1e6 end
    },
  },

  { -- Welcome screen
    'goolord/alpha-nvim',
    config = function()
      require('alpha').setup(require('alpha.themes.startify').config)
    end,
  },

  { -- Rewrite with sudo
    'lambdalisue/suda.vim',
    event = 'VeryLazy',
  },

  { -- Add indentation guides even on blank lines
    'lukas-reineke/indent-blankline.nvim',
    event = 'VeryLazy',
    enabled = true,
    main = 'ibl',
    config = function()
      local ibl = require('ibl')
      local opts = {
        enabled = false,
        indent = { char = '▏' },
        scope = {
          enabled = true,
          show_exact_scope = true,
        },
      }
      ibl.setup(opts)
      vim.keymap.set('n', '<leader>ti', function()
        opts.enabled = not opts.enabled
        ibl.update(opts)
        print("indent-blankline " .. (opts.enabled and "enabled" or "disabled"))
      end, { desc = "Toggle indent-blankline" })
    end,
  },

  {
    'roman/golden-ratio',
    init = function()
      vim.g.golden_ratio_autocommand = 0
      vim.keymap.set('n', '<C-w>-', '<Plug>(golden_ratio_resize)<CR>', { desc = "Resize windows to the golden ratio "})
      vim.keymap.set('n', '<C-w>0', ':GoldenRatioToggle<CR>', { desc = "Toggle automatic window resizing"})
    end,
  },

  { -- status line
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    dependencies = {
      'nvim-tree/nvim-web-devicons',
    },
    config = function()

      -- Detect a small window width, to disable some items in the status bar
      local function w1() return vim.api.nvim_win_get_width(0) >= 60 end
      local function w2() return vim.api.nvim_win_get_width(0) >= 80 end
      local function w3() return vim.api.nvim_win_get_width(0) >= 100 end
      local function w4() return vim.api.nvim_win_get_width(0) >= 120 end
      require("lualine").setup({
        options = {
          icons_enabled = true,
          component_separators = '|',
          section_separators = '',
        },
        sections = {
          lualine_a = {{'mode', cond=w2}},
          lualine_b = {{'branch', cond=w3}, {'diff', cond=w4}, {'diagnostics', cond=w4}},
          lualine_c = {{'filename', path=1 }},
          lualine_x = {{'filesize', cond=w3}, {'encoding', cond=w4}, { 'fileformat', cond=w3}, {'filetype', cond=w2}},
          lualine_y = {{'progress', cond=w1}},
          lualine_z = {'selectioncount', {'location', cond=w1}}
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = {{'filename', path=1}},
          lualine_x = {{'location', cond=w1}},
          lualine_y = {},
          lualine_z = {}
        },
        global_status = true,
      })
    end,
  },

  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    config = function()
      require('which-key').setup({
        spec = {
          { "<leader>g",  group = "Git" },
          { "<leader>h",  group = "Harpoon" },
          { "<leader>s",  group = "Search" },
          { "<leader>w",  group = "Workspace" },
        },
      })
    end,
  },

  {
    'mbbill/undotree',
    event = 'VeryLazy',
    config = function()
      vim.g.undotree_WindowLayout = 3 -- right side
      vim.g.undotree_SetFocusWhenToggle = 1
      vim.g.undotree_SplitWidth = 40
      vim.keymap.set('n', '<leader>u', vim.cmd.UndotreeToggle)
    end,
  },

  -- Jump to earlier files
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    event = 'VeryLazy',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      local harpoon = require('harpoon')
      harpoon:setup({
        settings = {
          save_on_toggle = true,
          sync_on_ui_close = true,
        },
      })
      vim.keymap.set('n', '<leader>ha', function() harpoon:list():add() end, { desc = 'Harpoon: add file' })
      vim.keymap.set('n', '<leader>hs', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = 'Harpoon: show UI' })
      vim.keymap.set('n', '<leader>hj', function() harpoon:list():next() end, { desc = 'Harpoon: next mark' })
      vim.keymap.set('n', '<leader>hk', function() harpoon:list():prev() end, { desc = 'Harpoon: prev mark' })
      vim.keymap.set('n', '<leader>hq', function() harpoon:list():select(1) end, { desc = 'Harpoon: file 1' })
      vim.keymap.set('n', '<leader>hw', function() harpoon:list():select(2) end, { desc = 'Harpoon: file 2' })
      vim.keymap.set('n', '<leader>he', function() harpoon:list():select(3) end, { desc = 'Harpoon: file 3' })
      vim.keymap.set('n', '<leader>hr', function() harpoon:list():select(4) end, { desc = 'Harpoon: file 4' })

      local harpoon_extensions = require("harpoon.extensions")
      harpoon:extend(harpoon_extensions.builtins.highlight_current_file())
    end,
  },

  -- File browser
  {
    'nvim-tree/nvim-tree.lua',
    event = 'VeryLazy',
    enabled = false,
    dependencies = {
      'nvim-tree/nvim-web-devicons'
    },
    opts = {
      view = {
        side = "right",
        width = 43,
        preserve_window_proportions = true,
      },
      filters = {
        git_ignored = false,
      },
      actions = {
        open_file = {
          quit_on_open = true,
          resize_window = false,
          window_picker = { enable = false },
        },
      },
    },
    config = function(_, opts)
      require('nvim-tree').setup(opts)
      -- vim.keymap.set('n', '-', function()
      --   require("nvim-tree.api").tree.toggle({ path = ".", find_file = true, focus = true })
      -- end, { desc = 'Toggle nvim-tree view' })
    end,
  },

  -- File browser, electric boogaloo
  {
    'https://github.com/stevearc/oil.nvim',
    -- enabled = false,
    opts = {
      default_file_explorer = true,
      columns = {
        "icon",
        "permissions",
        "size",
      },
      keymaps = {
        ["<C-h>"] = false,
        ["<C-l>"] = false,
        ["<BS>"] = "actions.parent",
        ["<leader>sf"] = {
          function()
            require("telescope.builtin").find_files({
              cwd = require("oil").get_current_dir()
            })
          end,
          mode = "n",
          nowait = true,
          desc = "Find files in the current directory"
        },
      },
    },
    config = function(_, opts)
      local oil = require('oil')
      local show = {
        { "icon" },
        { "icon", "permissions", "size", "mtime" }
      }
      local showing = 1

      opts.keymaps["gd"] = function()
        showing = (showing + 1) % #show
        local next = show[showing + 1]
        require("oil").set_columns(next)
      end

      oil.setup(opts)
      -- I want netrw AND oil to be available, but for oil to be the default
      vim.g.loaded_netrw = nil
      vim.g.loaded_netrwPlugin = nil

      vim.keymap.set('n', '-', function()
        showing = 1
        oil.open()
      end, { desc = 'Open Oil file browser' })

      vim.keymap.set('n', '<leader>-', function()
        showing = 1
        oil.open_float()
      end, { desc = 'Open Oil in floating window' })
    end,
  },

  {
    -- https://github.com/iamcco/markdown-preview.nvim
    'iamcco/markdown-preview.nvim',
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown", "plantuml" },
    -- For this to work, nodejs (and possibly yarn or npm) need to be installed
    build = function() vim.fn["mkdp#util#install"]() end,
    init = function()
      if vim.g.is_wsl then
        vim.cmd([[
          function OpenMarkdownPreview (url)
            execute "silent ! wslview " . a:url
          endfunction
          let g:mkdp_browserfunc = 'OpenMarkdownPreview'
          let g:mkdp_command_for_global = 1
        ]])
      end
    end,
  },

  {
    'hat0uma/csvview.nvim',
    event = 'VeryLazy',
    opts = {
      parser = { comments = { "#", "//" } },
      view = {
        display_mode = "border",
        header_lnum = 1,
      },
      keymaps = {
        textobject_field_inner = { "if", mode = { "o", "x" } },
        textobject_field_outer = { "af", mode = { "o", "x" } },
        jump_next_field_end = { "<Tab>", mode = { "n", "v" } },
        jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
        jump_next_row = { "<Enter>", mode = { "n", "v" } },
        jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
      },
    },
    -- cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
    config = function(_, opts)
      require('csvview').setup(opts)
      local function toggle(override)
        -- Set nowrap before toggle, so csvview will load it the correct way
        if not require('csvview').is_enabled(0) then
          vim.opt_local.wrap = false
        end
        require("csvview").toggle(0, override)
      end
      vim.keymap.set('n', '<leader>cv', function() toggle() end, { desc = 'Toggle CSV view' })
      vim.keymap.set('n', '<leader>cV', function() toggle({view = { header_lnum = false} }) end, { desc = 'Toggle CSV view' })
    end,
  },

  -- Put-text extensions.
  -- e.g. Paste with previous/next register keymaps (active after the text is pasted)
  {
    'gbprod/yanky.nvim',
    config = function()
      require('yanky').setup({
        ring = {
          history_length = 20,
        },
        system_clipboard = {
          sync_with_ring = false, -- Sync takes a little time
        },
        highlight = {
          on_put = false,
          on_yank = false,
          timer = 100,
        },
        textobj = { -- yanky.last_put() text object
          enabled = false,
        },
      })

      vim.keymap.set({ "n", "x" }, "p", "<Plug>(YankyPutAfter)")
      vim.keymap.set({ "n", "x" }, "P", "<Plug>(YankyPutBefore)")
      vim.keymap.set({ "n", "x" }, "gp", "<Plug>(YankyGPutAfter)")
      vim.keymap.set({ "n", "x" }, "gP", "<Plug>(YankyGPutBefore)")

      vim.keymap.set("n", "<C-p>", "<Plug>(YankyPreviousEntry)")
      vim.keymap.set("n", "<C-n>", "<Plug>(YankyNextEntry)")

      -- Linewise put before and after
      vim.keymap.set("n", "]p", "<Plug>(YankyPutIndentAfterLinewise)", { desc = 'Put after line' })
      vim.keymap.set("n", "]P", "<Plug>(YankyPutIndentAfterLinewise)", { desc = 'Put after line' })
      vim.keymap.set("n", "[p", "<Plug>(YankyPutIndentBeforeLinewise)", { desc = 'Put before line' })
      vim.keymap.set("n", "[P", "<Plug>(YankyPutIndentBeforeLinewise)", { desc = 'Put before line' })

      -- These only work if you're quick (within 'timeoutlen'). Otherwise it enters operator-pending mode.
      vim.keymap.set("n", ">p", "<Plug>(YankyPutIndentAfterShiftRight)", { desc = 'Put after, indent >' })
      vim.keymap.set("n", "<p", "<Plug>(YankyPutIndentAfterShiftLeft)", { desc = 'Put after, indent <' })
      vim.keymap.set("n", ">P", "<Plug>(YankyPutIndentBeforeShiftRight)", { desc = 'Put before, indent >' })
      vim.keymap.set("n", "<P", "<Plug>(YankyPutIndentBeforeShiftLeft)", { desc = 'Put before, indent <' })
      vim.keymap.set("n", "=p", "<Plug>(YankyPutAfterFilter)", { desc = 'Put after, indent auto' })
      vim.keymap.set("n", "=P", "<Plug>(YankyPutBeforeFilter)", { desc = 'Put before, indent auto' })
    end,
  },

  {
    'amitds1997/remote-nvim.nvim',
    enabled = false,
    version = "*",                     -- Pin to GitHub releases
    dependencies = {
      "nvim-lua/plenary.nvim",         -- For standard functions
      "MunifTanjim/nui.nvim",          -- To build the plugin UI
      "nvim-telescope/telescope.nvim", -- For picking b/w different remote methods
    },
    config = true,
    build = function()
      local devpod = vim.fn.exepath('devpod')
      if not devpod then
        print('NOTE: remote-nvim requires devpod for devcontainers')
      end
    end,
  },

  {
    'github/copilot.vim',
    event = 'VeryLazy',
    enabled = false,
    commit = '5015939f131627a6a332c9e3ecad9a7cb4c2e549',
    init = function()
      vim.g.copilot_enabled = true
    end,
  },

  {
    'godlygeek/tabular',
    config = function()
      -- Align by '/' comments
      vim.cmd([[AddTabularPattern! comment /^[^\/]*\zs\//l1r0]])
      vim.cmd([[AddTabularPattern! = /^[^=]*\zs=/]])
    end
  },

  {
    'https://github.com/Loukis-13/paint.nvim',
    opts = {},
  }
}
