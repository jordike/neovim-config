return {
    'kevinhwang91/nvim-ufo',
    event = 'VeryLazy',
    dependencies = {
        'kevinhwang91/promise-async',
    },
    config = function()
        vim.o.foldcolumn = '1' -- '0' is not bad
        vim.o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
        vim.o.foldlevelstart = 99
        vim.o.foldenable = true
        vim.o.fillchars = 'eob:~,fold: ,foldopen:,foldsep: ,foldclose:,foldinner: '

        require('ufo').setup({
            provider_selector = function(bufnr, filetype, buftype)
                return {
                    'treesitter',
                    'indent',
                }
            end,
        })

        -- VeryLazy loads after BufWinEnter for the first file, so attach
        -- buffers that are already open. Otherwise folds only start working
        -- once another file is opened.
        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            if vim.bo[buf].buftype == '' and vim.api.nvim_buf_is_loaded(buf) then
                pcall(require('ufo').attach, buf)
            end
        end
    end,
}
