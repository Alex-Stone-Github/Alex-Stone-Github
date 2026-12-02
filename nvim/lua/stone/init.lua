-- My lsp configurations
require("stone.lsp")

-- Basic settings
vim.opt.number = true;
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.colorcolumn = "80"
vim.opt.clipboard = "unnamedplus"
vim.cmd.colorscheme("retrobox")

-- Plugin loading
vim.pack.add({
    -- Oil file manager(dired)
    "https://github.com/stevearc/oil.nvim",

    -- Fzf lua
    "https://github.com/ibhagwan/fzf-lua",

    -- Git integration
    "https://github.com/nvim-mini/mini-git",

    -- Status line
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
})

-- Plugin configuration
local fzf = require("fzf-lua")
fzf.setup({
    "ivy",
    fzf_colors = true,
})
require("mini.git").setup()
require("lualine").setup({
    options = {
        theme = "gruvbox",
        icons_enabled = true,
    },
})

require("oil").setup({
    columns = {
        "permissions",
        "size",
        "mtime",
        "icon",
    },
    view_options = {
        show_hidden = true,
        is_always_hidden = function(name, bufnr)
            return name == ".."
        end,
        sort = {
            { "type", "asc" },
            { "name", "asc" },
        },
    }
})

-- Alex Stone custom keymaps(excluding lsp navigation) 
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set("n", "<leader>ff", fzf.files, {
    desc = "Fuzzy find files",
})
vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>", {
    desc = "Open oil explorer",
})

-- Notify the user the config loaded successfully
vim.notify("Alex Stone Config Successfully Loaded!")
