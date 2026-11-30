return  {
	"stevearc/conform.nvim",
	lazy = false,
	config = function()
		local conform = require("conform")
		conform.setup({
			notify_on_error = true,
			formatters_by_ft = {
				lua = { "stylua" },
				html = { "prettier" },
				css = { "prettier" },
				python = { "ruff" },
				go = { "golangci-lint" },
				make = { "bake" },
				sh = { "shfmt" },
				bash = { "shfmt" },
			},
		})
		vim.api.nvim_create_autocmd("BufWritePre", {
			callback = function(args)
				conform.format({
					bufnr = args.buf,
					lsp_format = "fallback",
					quiet = true,
					timeout_ms = 500,
				})
			end,
		})
	end,
}

