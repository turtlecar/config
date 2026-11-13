-- Options
vim.opt.clipboard = 'unnamedplus'

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.g.mapleader = " "

vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "r", "o" })
    end,
})

local map = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { silent = true, desc = desc })
end

-- Keymaps
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- Plugins
vim.pack.add({
    { src = 'https://github.com/ellisonleao/gruvbox.nvim' },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/saghen/blink.lib" },
    { src = "https://github.com/saghen/blink.cmp" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
    { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
    { src = "https://github.com/stevearc/oil.nvim" },
    { src = "https://github.com/folke/trouble.nvim" },
    { src = 'https://github.com/nvim-lualine/lualine.nvim' },
    { src = "https://github.com/catgoose/nvim-colorizer.lua" },
    { src = "https://github.com/windwp/nvim-autopairs" },
    { src = "https://github.com/akinsho/bufferline.nvim" },
})

-- Gruvbox
require("gruvbox").setup({
    transparent_mode = true,
})
vim.cmd.colorscheme("gruvbox")

-- lspconfig
vim.lsp.enable({ "lua_ls", "rust_analyzer", "ty" })
vim.lsp.config("rust_analyzer", {
    settings = {
        ["rust_analyzer"] = {
            check = {
                command = "clippy",
                allTargets = true,
                extraArgs = { '--no-deps', '--', '-W', 'clippy::pedantic' },
            },
            cargo = { allFeatures = true },
        }
    }
})
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)

-- blink.cmp
require("blink.cmp").setup({
    keymap = {
        preset = "enter",
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
        ["<C-space>"] = false,
        ["<S-space>"] = { "show", "show_documentation", "hide_documentation" },
    },
})

-- telescope.nvim
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

-- trouble.nvim
require("trouble").setup({})
vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
    { desc = "Buffer diagnostics (Trouble)" })
vim.keymap.set("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
vim.keymap.set("n", "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
    { desc = "LSP references/definitions (Trouble)" })
vim.keymap.set("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location list (Trouble)" })
vim.keymap.set("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix list (Trouble)" })

-- lualine
require('lualine').setup({
    options = { theme = 'gruvbox_dark' }
})

-- nvim-colorizer
require("colorizer").setup({})

-- nvim-autopairs
require("nvim-autopairs").setup({
    enable_bracket_in_quote = false,
})

-- bufferline.nvim
vim.opt.termguicolors = true
require("bufferline").setup({
    options = {
        separator_style = "slant",
        show_buffer_close_icons = false,
    }
})

for i = 1, 9 do
  map("<A-" .. i .. ">", "<cmd>BufferLineGoToBuffer " .. i .. "<cr>", "Buffer " .. i)
end
map("<A-0>", "<cmd>BufferLineGoToBuffer -1<cr>", "Last buffer")

map("<A-;>", "<cmd>BufferLineMovePrev<cr>", "Move buffer left")
map("<A-'>", "<cmd>BufferLineMoveNext<cr>", "Move buffer right")

