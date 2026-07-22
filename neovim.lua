return {
  {
    "bjarneo/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      transparent = false,
      colors = {
        bg         = "#0a0a0a",
        dark_bg    = "#0a0a0a",
        darker_bg  = "#070510",
        lighter_bg = "#1A1226",
        selection  = "#211634",

        fg         = "#D8CBE8",
        dark_fg    = "#c4b6d8",
        bright_fg  = "#efe6fa",
        muted      = "#8f7ba8",

        red        = "#E0596F",
        orange     = "#FF9D3D",
        yellow     = "#E8C26A",
        green      = "#B24BFF",
        cyan       = "#9A6BE0",
        blue       = "#C77DFF",
        purple     = "#E23DD0",
        brown      = "#9584ab",

        bright_red    = "#ff7d8f",
        bright_yellow = "#c8b0e6",
        bright_green  = "#d8b8ff",
        bright_cyan   = "#bfa0ee",
        bright_blue   = "#e0d0f8",
        bright_purple = "#d8a8ff",
      },
      on_highlights = function(hl, c)
        hl.CursorLine = { bg = c.lighter_bg }
        hl.CursorLineNr = { fg = c.yellow, bold = true }
        hl.LspReferenceText = { bg = c.selection, fg = c.bright_fg }
        hl.LspReferenceRead = hl.LspReferenceText
        hl.LspReferenceWrite = hl.LspReferenceText
        hl.SnacksPickerDir         = { fg = c.muted }
        hl.SnacksPickerPathHidden  = { fg = c.muted }
        hl.SnacksPickerPathIgnored = { fg = c.muted }
        hl.SnacksPickerListCursorLine = { bg = c.lighter_bg }
      end,
    },
    config = function(_, opts)
      require("aether").setup(opts)
      vim.cmd.colorscheme("aether")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
