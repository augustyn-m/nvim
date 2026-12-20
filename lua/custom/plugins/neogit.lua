return {
  "NeogitOrg/neogit",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "sindrets/diffview.nvim",
  },
  cmd = "Neogit",
  keys = {
    {
      "<space>n",
      "<cmd>Neogit<cr>",
      desc = "Open Neogit",
    },
  },
  opts = {
    kind = "replace",
    mappings = {
      status = {
        -- Files open in a new tab so the status buffer stays open. Other items, such as commits
        -- and submodules, keep the default action.
        ["<cr>"] = function()
          local status = require("neogit.buffers.status").instance()
          local item = status.buffer.ui:get_item_under_cursor()
          local is_file = item and item.absolute_path and not status:has_submodule(item.absolute_path)
          local action = is_file and "n_tab_open" or "n_goto_file"

          status:_action(action)()
        end,
      },
    },
  },
}
