-- =========================
-- Leader Key
-- =========================
vim.g.mapleader = " "

-- =========================
-- Basic Settings
-- =========================
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.smartindent = true

-- =========================
-- Load Lazy.nvim
-- =========================
vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")

require("lazy").setup({

  -- =========================
  -- Colorscheme (Catppuccin)
  -- =========================
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        styles = {
          comments = { "italic" },
          keywords = { "bold" },
          functions = { "bold" },
        },
      })
      vim.cmd("colorscheme catppuccin")
    end
  },

  -- =========================
  -- Treesitter (Syntax Highlighting)
  -- =========================
  {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = "VeryLazy",
  config = function()
    local ok, ts = pcall(require, "nvim-treesitter.configs")
    if not ok then return end

    ts.setup({
      ensure_installed = {
        "html",
        "css",
        "javascript",
        "lua",
        "markdown"
      },
      highlight = {
        enable = true,
      },
    })
  end
},

  -- =========================
  -- Neo-tree
  -- =========================
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim"
    },
    config = function()
      require("neo-tree").setup({
        window = { width = 30 },
        filesystem = {
          follow_current_file = { enabled = true },
          hijack_netrw_behavior = "open_default",
        },
      })
      vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>")
    end
  },

  -- =========================
  -- LSP + Mason
  -- =========================
  { "neovim/nvim-lspconfig" },

  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end
  },

  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "html", "cssls", "ts_ls" },
      })
    end
  },

  -- =========================
  -- Autocomplete
  -- =========================
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
  },

})

-- =========================
-- LSP Setup (Modern)
-- =========================
local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("html", { capabilities = capabilities })
vim.lsp.config("cssls", { capabilities = capabilities })
vim.lsp.config("ts_ls", { capabilities = capabilities })

vim.lsp.enable("html")
vim.lsp.enable("cssls")
vim.lsp.enable("ts_ls")

-- =========================
-- Autocomplete Setup
-- =========================
local cmp = require("cmp")

-- 🔁 CHANGE THIS ONLY
local autocomplete_enabled = false  -- true = auto | false = manual

cmp.setup({
  completion = {
    autocomplete = autocomplete_enabled
      and { require("cmp.types").cmp.TriggerEvent.TextChanged }
      or false,
  },

  mapping = {
    ["<C-n>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  },

  sources = {
    { name = "nvim_lsp" },
  },
})

-- =========================
-- Keymaps
-- =========================

-- Save & Quit
vim.keymap.set("n", "<leader>w", ":w<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")

-- Splits
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>")
vim.keymap.set("n", "<leader>ss", ":split<CR>")

-- Move between splits
vim.keymap.set("n", "<leader>h", "<C-w>h")
vim.keymap.set("n", "<leader>l", "<C-w>l")
vim.keymap.set("n", "<leader>k", "<C-w>k")
vim.keymap.set("n", "<leader>j", "<C-w>j")

-- Close split
vim.keymap.set("n", "<leader>c", ":close<CR>")

-- LSP keymaps
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "K", vim.lsp.buf.hover)
