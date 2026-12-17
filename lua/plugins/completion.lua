local S = require 'config.settings'

return {

  --
  -- nvim-cmp

  {
    'hrsh7th/nvim-cmp',
    cond = S.lsp.completion.cmp,
    config = function()
      local cmp = require 'cmp'
      cmp.setup {
        snippet = {
          expand = function(args)
            vim.snippet.expand(args.body)
          end,
        },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        sources = cmp.config.sources {
          { name = 'nvim_lsp' },
        },
        {
          { name = 'buffer' },
        },
      }
    end,
  },

  -- Completion Sources
  { 'hrsh7th/cmp-buffer', cond = S.lsp.completion.cmp },
  { 'hrsh7th/cmp-nvim-lsp', cond = S.lsp.completion.cmp },

  --
  -- blink

  {
    'saghen/blink.cmp',
    version = '1.*',
    cond = S.lsp.completion.blink,
    dependencies = {
      'rafamadriz/friendly-snippets',
    },

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      keymap = {
        preset = 'default',
        ['<S-tab>'] = { 'select_and_accept' },
        ['<C-CR>'] = { 'select_and_accept' },
      },

      appearance = {
        nerd_font_variant = 'mono',
      },

      completion = {
        keyword = {
          range = 'prefix',
        },
        documentation = {
          auto_show = true,
        },
      },

      signature = {
        enabled = true,
        trigger = {
          -- show automatically
          enabled = true,
        },
      },

      sources = {
        default = { 'lsp', 'buffer' },
      },
    },
  },
}
