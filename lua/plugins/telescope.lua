return {
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        config = function()
            vim.keymap.set("n", "<C-p>", require("telescope.builtin").find_files, {})
            vim.keymap.set("n", "<leader>fg", require("telescope.builtin").live_grep, {})
            vim.keymap.set("n", "<leader>gs", require("telescope.builtin").git_status, {})
        end
    },
    {
        "nvim-telescope/telescope-ui-select.nvim",
        config = function()
            require("telescope").setup({
                defaults = {
                    -- side-by-side when wide, preview on top when narrow
                    layout_strategy = "flex",
                    layout_config = {
                        flex = { flip_columns = 120 },
                        vertical = { preview_cutoff = 0 },
                    },
                },
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown {}
                    }
                }
            })
            require("telescope").load_extension("ui-select")
        end
    }
}
