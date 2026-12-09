return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({
			"lua",
			"printf",
			"luadoc",
			"vim",
			"vimdoc",
			"python",
			"typescript",
			"javascript",
			"html",
			"css",
			"proto",
			"yaml",
			"markdown",
			"markdown_inline",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "Avante" },
			callback = function()
				vim.treesitter.start(0, "markdown")
			end,
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"lua",
				"vim",
				"help",
				"python",
				"typescript",
				"typescriptreact",
				"javascript",
				"javascriptreact",
				"html",
				"css",
				"scss",
				"proto",
				"yaml",
				"markdown",
			},
			callback = function()
				vim.treesitter.start()
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
