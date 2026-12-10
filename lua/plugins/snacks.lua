return {
  {
    'folke/snacks.nvim',
    event = 'VimEnter',
    lazy = false,
    priority = 1000,
    opts = {
      bufdelete = { enabled = true },
      rename = { enabled = true },
      toggle = { enabled = true },
      input = {
        enabled = true,
        b = {
          completion = true, -- disable blink completions in input
        },
      },
      image = { enabled = false, force = true },
      styles = {
        input = {
          relative = 'cursor',
          col = 0,
          row = -3,
          keys = {
            i_ctrl_k = { '<c-k>', { 'cmp_accept', 'confirm' }, mode = 'i', expr = true },
          },
        },
      },
      dashboard = {
        preset = {
          keys = {
            { icon = ' ', key = 'f', desc = 'Find File', action = ":lua Snacks.dashboard.pick('files')" },
            { icon = ' ', key = 'n', desc = 'New File', action = ':ene | startinsert' },
            { icon = ' ', key = 'g', desc = 'Find Text', action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = ' ', key = 'r', desc = 'Recent Files', action = ':lua require("telescope.builtin").oldfiles({only_cwd = false})' },
            { icon = ' ', key = 'c', desc = 'Config', action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
            { icon = ' ', key = 's', desc = 'Restore Session', section = 'session' },
            { icon = '󰒲 ', key = 'L', desc = 'Lazy', action = ':Lazy', enabled = package.loaded.lazy ~= nil },
            { icon = ' ', key = 'x', desc = 'LazyGit', action = ':LazyGit' },
            { icon = ' ', key = 'q', desc = 'Quit', action = ':qa' },
          },
        },
        sections = {
          { section = 'header' },
          { section = 'keys', gap = 1, padding = 1 },
          { pane = 2, icon = ' ', title = 'Recent Files', section = 'recent_files', cwd = true, indent = 2, padding = 1 },
          {
            pane = 2,
            icon = ' ',
            title = 'Git Status',
            section = 'terminal',
            enabled = function()
              return Snacks.git.get_root() ~= nil
            end,
            cmd = 'git status --short --branch --renames',
            height = 20,
            padding = 1,
            ttl = 5 * 60,
            indent = 3,
          },
          { section = 'startup' },
        },
      },
      scratch = {
        win_by_ft = {
          cs = {
            keys = {
              ['source'] = {
                '<cr>',
                function(self)
                  local name = vim.api.nvim_buf_get_name(self.buf)
                  vim.cmd('!dotnet run ' .. name)
                end,
                desc = 'Source buffer',
                mode = { 'n', 'x' },
              },
            },
          },
        },
      },
    },
    config = function(_, opts)
      local snacks = require 'snacks'
      snacks.setup(opts)
      snacks.toggle.option('wrap', { name = 'Toogle word wrap' }):map '<leader>tw'
      snacks.toggle.diagnostics():map '<leader>tD'
    end,
    keys = {
      {
        '<leader>bd',
        function()
          require('snacks').bufdelete.delete()
        end,
        desc = 'Delete Buffer',
      },
      {
        '<leader>ti',
        function()
          require('snacks').image.hover()
        end,
        desc = 'Toggle image hover',
      },
      {
        '<leader>.',
        function()
          Snacks.scratch()
        end,
        desc = 'Toggle Scratch Buffer',
      },
      {
        '<leader>S',
        function()
          Snacks.scratch.select()
        end,
        desc = 'Select Scratch Buffer',
      },
    },
  },
}
