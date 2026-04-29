return {
  'nvimdev/dashboard-nvim',
  event = 'VimEnter',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('dashboard').setup {
      theme = 'hyper',
      config = {
        week_header = { enable = true },
        shortcut = {
          { desc = '󰊳 Update', group = '@property', action = 'Lazy update', key = 'u' },
          { icon = ' ', desc = 'Files', group = 'Label', action = 'Telescope find_files', key = 'f' },
          {
            icon = ' ',
            desc = 'New Note',
            group = 'Number',
            key = 'n',
            action = function()
              local filename = vim.fn.input 'Note name: '
              if filename ~= '' then
                vim.cmd('edit ~/Documents/Vault/Second Brain/0. Inbox/' .. filename .. '.md')
              end
            end,
          },
        },
      },
    }
  end,
}
