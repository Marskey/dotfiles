local overrides = require "configs.overrides"
return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    config = function()
      require "configs.conform"
    end,
  },

  {
    "NvChad/nvterm",
    enabled = false,
  },
  {
    "akinsho/toggleterm.nvim",
    enabled = true,
    cmd = { "ToggleTerm" },
    keys = { "<c-\\>" },
    config = function()
      require "configs.toggleterm"
    end,
  },
  -- misc plugins
  {
    "nvim-tree/nvim-tree.lua",
    enabled = false,
    opts = overrides.nvimtree,
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    enabled = true,
    cmd = { "NeoTreeReveal", "NeoTreeFocusToggle", "NeoTreeShowToggle", "Neotree" },
    config = function()
      require "configs.neo_tree"
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
    },
  },
  {
    "nvim-telescope/telescope.nvim",
    enabled = false,
    -- url = "https://github.com/Marskey/telescope.nvim.git",
    -- branch = "experimental",
    cmd = "Telescope",
    opts = require "configs.telescope",
  },
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    enabled = false,
    build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build",
  },
  {
    "nvim-telescope/telescope-live-grep-args.nvim",
    enabled = false,
    dependencies = "telescope.nvim",
  },
  {
    "marskey/telescope-sg",
    enabled = false,
    dependencies = "telescope.nvim",
    branch = "pretty_display",
  },
  {
    "stevearc/aerial.nvim",
    -- dependencies = "telescope.nvim",
    cmd = {
      "AerialToggle",
      "AerialOpen",
      "AerialOpenAll",
      "AerialClose",
      "AerialCloseAll",
      "AerialNext",
      "AerialPrev",
      "AerialGo",
      "AerialInfo",
    },
    config = function()
      require "configs.aerial"
    end,
  },
  {
    "ibhagwan/fzf-lua",
    -- optional for icon support
    cmd = "FzfLua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
      {
        "nvim-treesitter/nvim-treesitter-context",
        -- Let fzf-lua manage context in its preview window.
        opts = { enable = false },
      },
    },
    config = function()
      require "configs.fzf_lua"
    end,
    init = function()
      dofile(vim.g.base46_cache .. "telescope")
    end,
  },
  -- Only load whichkey after all the gui
  {
    "folke/which-key.nvim",
    enabled = false,
    dependencies = "echasnovski/mini.icons",
    opts = {
      delay = 200,
      plugins = {
        marks = false, -- shows a list of your marks on ' and `
        registers = false, -- shows your registers on " in NORMAL or <C-r> in INSERT mode
        spelling = {
          enabled = true, -- enabling this will show WhichKey when pressing z= to select spelling suggestions
          suggestions = 20, -- how many suggestions should be shown in the list?
        },
        -- the presets plugin, adds help for a bunch of default keybindings in Neovim
        -- No actual key bindings are created
        presets = {
          operators = false, -- adds help for operators like d, y, ... and registers them for motion / text object completion
          motions = false, -- adds help for motions
          text_objects = true, -- help for text objects triggered after entering an operator
          windows = true, -- default bindings on <c-w>
          nav = true, -- misc bindings to work with windows
          z = true, -- bindings for folds, spelling and others prefixed with z
          g = true, -- bindings for prefixed with g
        },
      },
    },
  },
  {
    "kylechui/nvim-surround",
    version = "*", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup {
        -- Configuration here, or leave empty to use defaults
      }
    end,
  },
  {
    "tommcdo/vim-exchange",
    enabled = false,
    lazy = false,
  },
  {
    "stevearc/stickybuf.nvim",
    enabled = false,
    lazy = false,
    config = function()
      require("stickybuf").setup()
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end, -- Override to setup mason-lspconfig
  },
  -- {
  --     "ggandor/leap.nvim",
  --     lazy = false,
  --     config = function()
  --         require("leap").add_default_mappings()
  --     end,
  -- },
  {
    "Marskey/flash.nvim",
    event = "VeryLazy",
    branch = "register_fix",
    opts = overrides.flash,
  },

  {
    "akinsho/bufferline.nvim",
    enabled = false,
    lazy = false,
    opts = overrides.bufferline,
  },
  {
    "tiagovla/scope.nvim",
    enabled = false,
    lazy = false,
    config = function()
      require("scope").setup()
    end,
  },
  {
    "L3MON4D3/LuaSnip",
    build = "make install_jsregexp",
  },
  {
    "williamboman/mason-lspconfig.nvim",
    event = "VeryLazy",
    opts = overrides.mason_lsp,
    dependencies = {
      { "williamboman/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    opts = overrides.treesitter,
  },
  {
    "numToStr/Comment.nvim",
    lazy = false,
  },
  {
    "hrsh7th/nvim-cmp",
    enabled = false,
    opts = overrides.cmp,
  },
  {
    "NvChad/nvim-colorizer.lua",
    enabled = false,
    opts = overrides.colorizer,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = "BufEnter",
    config = function()
      require("nvim-treesitter-textobjects").setup(overrides.ts_textobj)
    end,
    dependencies = "nvim-treesitter/nvim-treesitter",
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    enabled = true,
    opts = overrides.blankline,
  },
  -- {
  --     'iamcco/markdown-preview.nvim',
  --     event = "VeryLazy",
  --     build = function() vim.fn["mkdp#util#install"]() end,
  -- }
  {
    "folke/trouble.nvim",
    enabled = false,
    event = "BufEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      multiline = false,
    },
  },
  {
    "kevinhwang91/nvim-bqf",
    event = "VeryLazy",
    opts = {
      preview = {
        winblend = 0,
      },
      func_map = {
        split = "<C-s>",
        filterr = "zd",
      },
    },
  },
  {
    "Wansmer/treesj",
    enabled = true,
    cmd = { "TSJToggle", "TSJSplit", "TSJJoin" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("treesj").setup {
        use_default_keymaps = false,
      }
    end,
  },
  {
    "utilyre/barbecue.nvim",
    event = "BufEnter",
    name = "barbecue",
    dependencies = {
      "SmiteshP/nvim-navic",
      "nvim-tree/nvim-web-devicons", -- optional dependency
    },
    opts = {
      create_autocmd = false, -- prevent barbecue from updating itself automatically
      show_dirname = false,
      show_modified = true,
    },
    init = function()
      vim.opt.updatetime = 50
      local group = vim.api.nvim_create_augroup("barbecue.updater", {})
      local function update()
        require("barbecue.ui").update()
      end

      vim.api.nvim_create_autocmd({
        "WinScrolled", -- or WinResized on NVIM-v0.9 and higher
        "BufWinEnter",
        "CursorHold",
        "InsertLeave",
      }, {
        group = group,
        callback = update,
      })
      vim.api.nvim_create_autocmd("OptionSet", {
        group = group,
        pattern = "modified",
        callback = update,
      })
    end,
  },
  {
    "zbirenbaum/copilot.lua",
    enabled = false,
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
      require("copilot").setup {
        suggestion = {
          enabled = false,
          auto_trigger = false,
          hide_during_completion = true,
          debounce = 75,
          -- keymap = {
          --   accept = "<C-J>",
          --   accept_word = false,
          --   accept_line = false,
          --   next = "<M-]>",
          --   prev = "<M-[>",
          --   dismiss = "<C-]>",
          -- },
        },
        panel = { enabled = false },
        filetypes = {
          ["*"] = false,
          ["lua"] = true,
        },
      }
    end,
  },
  {
    "monkoose/neocodeium",
    enabled = false,
    event = "BufEnter",
    config = function()
      local neocodeium = require "neocodeium"

      neocodeium.setup {
        manual = false,
      }

      vim.keymap.set("i", "<C-l>", neocodeium.accept, { desc = "Accept NeoCodeium suggestion" })
      vim.keymap.set("i", "<M-]>", function()
        neocodeium.cycle_or_complete(1)
      end, { desc = "Next NeoCodeium suggestion" })
      vim.keymap.set("i", "<M-[>", function()
        neocodeium.cycle_or_complete(-1)
      end, { desc = "Previous NeoCodeium suggestion" })
    end,
  },
  {
    "milanglacier/minuet-ai.nvim",
    lazy = false,
    opts = function()
      local sub2api_endpoint = "http://10.0.0.61:9090/v1/chat/completions"
      local probe = vim.system({
        "curl",
        "--silent",
        "--output",
        "/dev/null",
        "--connect-timeout",
        "0.2",
        "--max-time",
        "0.5",
        sub2api_endpoint,
      }):wait()

      local provider
      if probe.code == 0 then
        provider = {
          name = "Sub2API",
          end_point = sub2api_endpoint,
          api_key = "SUB2API_API_KEY_4_MINUET",
          model = "gpt-6-luna",
          optional = {
            max_completion_tokens = 128,
            reasoning_effort = "none",
          },
        }
      else
        provider = {
          name = "DeepSeek",
          end_point = "https://api.deepseek.com/chat/completions",
          api_key = "DEEPSEEK_API_KEY_4_MINUET",
          model = "deepseek-chat",
          optional = {
            max_tokens = 128,
          },
        }
      end

      vim.schedule(function()
        vim.notify(
          string.format("Using %s (%s)", provider.name, provider.model),
          vim.log.levels.INFO,
          { title = "Minuet" }
        )
      end)

      return {
        provider = "openai_compatible",
        virtualtext = {
          auto_trigger_ft = { "*" },
          auto_trigger_ignore_ft = { "TelescopePrompt", "fzf", "lazy", "mason", "neo-tree" },
          keymap = {
            accept = "<C-l>",
            next = "<M-]>",
            prev = "<M-[>",
            dismiss = "<C-]>",
          },
        },
        provider_options = {
          openai_compatible = provider,
        },
      }
    end,
  },
  {
    "olimorris/codecompanion.nvim",
    enabled = false,
    event = "VeryLazy",
    opts = overrides.codecompanion,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
  },
  {
    "yetone/avante.nvim",
    enabled = false,
    -- 如果您想从源代码构建，请执行 `make BUILD_FROM_SOURCE=true`
    build = vim.fn.has "win32" ~= 0 and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
      or "make",
    event = "VeryLazy",
    version = false, -- 永远不要将此值设置为 "*"！永远不要！
    ---@module 'avante'
    ---@type avante.Config
    opts = {
      instructions_file = "avante.md",
      -- 在此处添加任何选项
      provider = "deepseek",
      -- provider = "gemini",
      providers = {
        deepseek = {
          __inherited_from = "openai",
          api_key_name = "cmd:security find-generic-password -s \"deepseek_api_key\" -w",
          endpoint = "https://api.deepseek.com",
          model = "deepseek-chat",
        },
        gemini = {
          api_key_name = 'cmd:security find-generic-password -s "gemini_api_key" -w',
          model = "gemini-2.5-flash",
          temperature = 0,
          max_tokens = 4096,
        },
      },
      selection = {
        hint_display = "none",
      }
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      --- 以下依赖项是可选的，
      "ibhagwan/fzf-lua", -- 用于文件选择器提供者 fzf
      "nvim-tree/nvim-web-devicons", -- 或 echasnovski/mini.icons
      "MeanderingProgrammer/render-markdown.nvim",
    },
  },
  {
    "echasnovski/mini.diff",
    enabled = false,
    version = false,
  },
  {
    "OXY2DEV/markview.nvim",
    enabled = true,
    ft = { "markdown", "Avante" },
    lazy = true,
    opts = {
      preview = {
        filetypes = { "markdown", "Avante" },
        ignore_buftypes = {},
      },
      markdown = {
        headings = {
          heading_1 = { sign = "" },
          heading_2 = { sign = "" },
        },
      },
      code_blocks = { sign = false },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    enabled = false,
    event = "VeryLazy",
    ft = { "markdown", "Avante" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      file_types = { "markdown", "Avante" },
    },
  },
  {
    "kevinhwang91/nvim-ufo",
    enabled = false,
    event = "BufEnter",
    dependencies = "kevinhwang91/promise-async",
    config = function()
      require("ufo").setup()
      vim.keymap.set("n", "zR", require("ufo").openAllFolds)
      vim.keymap.set("n", "zM", require("ufo").closeAllFolds)
    end,
  },
  {
    "saghen/blink.cmp",
    event = "BufEnter",
    -- optional: provides snippets for the snippet source
    -- dependencies = { "rafamadriz/friendly-snippets", "giuxtaposition/blink-cmp-copilot" },
    dependencies = { "rafamadriz/friendly-snippets" },

    -- use a release tag to download pre-built binaries
    version = "1.*",
    -- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
    -- build = 'cargo build --release',
    -- If you use nix, you can build from source using latest nightly rust with:
    -- build = 'nix run .#build-plugin',

    opts = overrides.blinkcmp,
    opts_extend = { "sources.default" },
    init = function()
      dofile(vim.g.base46_cache .. "blink")
    end,
  },
  {
    "aaronik/treewalker.nvim",
    event = "BufEnter",
    -- The following options are the defaults.
    -- Treewalker aims for sane defaults, so these are each individually optional,
    -- and setup() does not need to be called, so the whole opts block is optional as well.
    opts = {
      -- Whether to briefly highlight the node after jumping to it
      highlight = true,

      -- How long should above highlight last (in ms)
      highlight_duration = 250,

      -- The color of the above highlight. Must be a valid vim highlight group.
      -- (see :h highlight-group for options)
      highlight_group = "CursorLine",

      -- Whether the plugin adds movements to the jumplist -- true | false | 'left'
      --  true: All movements more than 1 line are added to the jumplist. This is the default,
      --        and is meant to cover most use cases. It's modeled on how { and } natively add
      --        to the jumplist.
      --  false: Treewalker does not add to the jumplist at all
      --  "left": Treewalker only adds :Treewalker Left to the jumplist. This is usually the most
      --          likely one to be confusing, so it has its own mode.
      jumplist = true,
    },
  },
  {
    "pteroctopus/faster.nvim",
    lazy = false,
    opts = {
      features = {
        -- faster.nvim sets undolevels=-1 when disabling vimopts, which
        -- prevents undo in large files. Keep buffer-local Vim options intact.
        vimopts = {
          on = false,
        },
      },
      behaviours = {
        bigfile = {
          filesize = 1,
        },
      },
    },
  },
}
