return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
    config = function()
			require("mason-lspconfig").setup({
      })
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
      vim.lsp.config('helm_ls', {
        settings = {
          ['helm-ls'] = {
            yamlls = {
              path = "yaml-language-server",
            }
          }
        }
      })

      local eslint_on_attach = vim.lsp.config.eslint.on_attach
      vim.lsp.config('eslint', {
        on_attach = function(client, bufnr)
          if eslint_on_attach then
            eslint_on_attach(client, bufnr)
          end
          vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = bufnr,
            command = "LspEslintFixAll",
          })
        end,
      })

			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		requires = {
			"williamboman/mason.nvim",
		},
		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					"prettierd",
          "eslint-lsp",
					"stylua",
          "black",
          "isort",
          "lua_ls",
          "vtsls",
          "pyright",
          "yamlls",
          "helm_ls",
          "rust_analyzer",
          "js-debug-adapter"
				},
			})
		end,
	},
}
