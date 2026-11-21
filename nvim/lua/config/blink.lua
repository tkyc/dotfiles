-- Persistent on/off state: the marker file existing means "off"
local state_dir = vim.fn.stdpath('state')
local state_file = state_dir .. '/blink_disabled'
vim.g.blink_enabled = vim.fn.filereadable(state_file) == 0

require('blink.cmp').setup({
  enabled = function()
    return vim.g.blink_enabled
      and vim.bo.buftype ~= 'prompt'
      and vim.b.completion ~= false
  end,
  keymap = { preset = 'enter' },
  completion = {
    documentation = { auto_show = true },
  },
  sources = {
    default = { 'lsp', 'path', 'buffer' },
  },
})

vim.lsp.config('*', {
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

local function set_blink(on)
  vim.g.blink_enabled = on
  if on then
    os.remove(state_file)
  else
    vim.fn.mkdir(state_dir, 'p')
    local f = io.open(state_file, 'w')
    if f then f:close() end
    require('blink.cmp').hide()
  end
  vim.notify('Autocomplete ' .. (on and 'ON' or 'OFF'))
end

vim.api.nvim_create_user_command('BlinkOn', function() set_blink(true) end,
  { desc = 'Enable autocomplete (persists)' })
vim.api.nvim_create_user_command('BlinkOff', function() set_blink(false) end,
  { desc = 'Disable autocomplete (persists)' })
vim.api.nvim_create_user_command('BlinkToggle', function() set_blink(not vim.g.blink_enabled) end,
  { desc = 'Toggle autocomplete (persists)' })

