-- since this is just an example spec, don't actually load anything here and return an empty spec
-- stylua: ignore
-- if true then return {} end

-- every spec file under the "plugins" directory will be loaded automatically by lazy.nvim
--
-- In your plugin files, you can:
-- * add extra plugins
-- * disable/enabled LazyVim plugins
-- * override the configuration of LazyVim plugins
return {
  {
    "tpope/vim-surround"
  },
  {
    "tpope/vim-fugitive",
    config = function()
      --vim-fugitive
      vim.keymap.set("n", "<leader>gs", ":Git<CR>", { noremap = true, desc = "git status" }) --git status
      -- vim.keymap.set("n", "<leader>ga", ":Git add ", { noremap = true, desc = "git add " })
      -- vim.keymap.set("n", "<leader>gA", ":Git add .<CR>", { noremap = true, desc = "git add ." })
      -- vim.keymap.set("n", "<leader>gc", ':Git commit -qam "', { noremap = true, desc = "git commit -am" })
      vim.keymap.set("n", "<leader>gp", ":Git push --quiet <CR>", { noremap = true, desc = "git push" })
      vim.keymap.set("n", "<leader>GG", ":Git<CR>", { desc = "Git" })
      vim.keymap.set("n", "<leader>GP", ":Git push<CR>", { desc = "Git Push" })
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup()
      --gitsigns
      vim.keymap.set(
        "n",
        "<leader>gh",
        ":Gitsigns preview_hunk<CR>",
        { noremap = true, desc = "Gitsigns: preview []unk" }
      )
      vim.keymap.set(
        "n",
        "<leader>gi",
        ":Gitsigns preview_hunk_inline<CR>",
        { noremap = true, desc = "Gitsigns: preview hunk [i]nline" }
      )
    end,
  },
  {"airblade/vim-gitgutter",
  config = function()

      vim.keymap.set("n", "]h", "<Plug>(GitGutterNextHunk)", { desc = "GitGutter Next Hunk" })
      vim.keymap.set("n", "[h", "<Plug>(GitGutterPrevHunk)", { desc = "GitGutter Previous Hunk" })

    end,
  },
  {
    "slim-template/vim-slim",
    ft = "slim",
  },
  {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
        slim = { "rubocop" },
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require('lspconfig').rubocop.setup({
        filetypes = { "ruby", "eruby", "slim" },
      })
    end,
    opts = function()
      ---@class PluginLspOpts
      local ret = {
        servers = {
          ruby_lsp = {
            settings = {
              rubyLsp = {
                formatter = "rubocop",
                rubyVersionManager = {
                    provider = "asdf"
                  }
              },
            },
          },
        }}
      end
    }
  }
  }
