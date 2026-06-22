return {
  {
    "stevearc/conform.nvim",
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = {
          "lua",
          "bash",
          "python",
          "javascript",
          "typescript",
          "tsx",
          "json",
          "html",
          "css",
          "markdown",
          "vim",
          "vimdoc",
        },
        highlight = { enable = true },
        indent = { enable = true },
        auto_install = true,
      }
    end,
  },
}
