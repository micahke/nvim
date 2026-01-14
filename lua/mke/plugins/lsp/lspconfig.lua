-- NOTE: Migrated from require('lspconfig') to vim.lsp.config (Neovim 0.11+)
-- No longer need to import lspconfig plugin

-- import cmp-nvim-lsp plugin safely
local cmp_nvim_lsp_status, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if not cmp_nvim_lsp_status then
	return
end

-- NOTE: typescript.nvim is deprecated and causes lspconfig warnings
-- Using ts_ls directly instead

local keymap = vim.keymap -- for conciseness

local on_attach = function(client, bufnr)
	client.server_capabilities.semanticTokensProvider = nil
	-- keybind options
	local opts = { noremap = true, silent = true, buffer = bufnr }

	-- set keybinds
	keymap.set("n", "gf", "<cmd>Lspsaga lsp_finder<CR>", opts) -- show definition, references
	keymap.set("n", "gD", "<Cmd>lua vim.lsp.buf.declaration()<CR>", opts) -- got to declaration
	keymap.set("n", "gd", "<cmd>Lspsaga goto_definition<CR>", opts) -- see definition and make edits in window
	keymap.set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts) -- go to implementation
	keymap.set("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts) -- see available code actions
	keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", opts) -- smart rename
	keymap.set("n", "<leader>D", "<cmd>Lspsaga show_line_diagnostics<CR>", opts) -- show  diagnostics for line
	keymap.set("n", "<leader>d", "<cmd>Lspsaga show_cursor_diagnostics<CR>", opts) -- show diagnostics for cursor
	keymap.set("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts) -- jump to previous diagnostic in buffer
	keymap.set("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts) -- jump to next diagnostic in buffer
	keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts) -- show documentation for what is under cursor
	keymap.set("n", "<leader>o", "<cmd>LSoutlineToggle<CR>", opts) -- see outline on right hand side
	keymap.set("n", "<leader>f", "<cmd>lua vim.lsp.buf.format { async = true }<CR>", opts) -- format buffer

	-- NOTE: TypeScript-specific commands from typescript.nvim are no longer available
	-- Use native LSP commands or install a maintained alternative like typescript-tools.nvim
end

-- used to enable autocompletion (assign to every lsp server config)
local capabilities = cmp_nvim_lsp.default_capabilities()

-- configure html server
vim.lsp.config("html", {
	capabilities = capabilities,
	on_attach = on_attach,
})
vim.lsp.enable("html")

-- configure rust_analyzer server
vim.lsp.config("rust_analyzer", {
	capabilities = capabilities,
	on_attach = on_attach,
	settings = {
		["rust-analyzer"] = {
			imports = {
				granularity = {
					group = "module",
				},
				prefix = "self",
			},
			cargo = {
				buildScripts = {
					enable = true,
				},
			},
			procMacro = {
				enable = true,
			},
		},
	},
})
vim.lsp.enable("rust_analyzer")

-- configure jdtls server
vim.lsp.config("jdtls", {
	capabilities = capabilities,
	on_attach = on_attach,
})
vim.lsp.enable("jdtls")

-- configure typescript server (ts_ls)
vim.lsp.config("ts_ls", {
	capabilities = capabilities,
	on_attach = on_attach,
})
vim.lsp.enable("ts_ls")

-- configure css server
vim.lsp.config("cssls", {
	capabilities = capabilities,
	on_attach = on_attach,
})
vim.lsp.enable("cssls")

-- configure gopls server
vim.lsp.config("gopls", {
	capabilities = capabilities,
	on_attach = on_attach,
})
vim.lsp.enable("gopls")

-- lspconfig.texlab.setup({
-- 	capabilities = capabilities,
-- 	on_attach = on_attach,
-- 	-- settings = {
-- 	-- 	texlab = {
-- 	-- 		auxDirectory = ".",
-- 	-- 		bibtexFormatter = "texlab",
-- 	-- 		build = {
-- 	-- 			args = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "%f" },
-- 	-- 			executable = "latexmk",
-- 	-- 			forwardSearchAfter = false,
-- 	-- 			onSave = true,
-- 	-- 		},
-- 	-- 		chktex = {
-- 	-- 			onEdit = false,
-- 	-- 			onOpenAndSave = false,
-- 	-- 		},
-- 	-- 		diagnosticsDelay = 300,
-- 	-- 		formatterLineLength = 80,
-- 	-- 		forwardSearch = {
-- 	-- 			args = {},
-- 	-- 		},
-- 	-- 		latexFormatter = "latexindent",
-- 	-- 		latexindent = {
-- 	-- 			modifyLineBreaks = true,
-- 	-- 		},
-- 	-- 	},
-- 	-- },
-- })

-- configure pyright server
vim.lsp.config("pyright", {
	capabilities = capabilities,
	on_attach = on_attach,
})
vim.lsp.enable("pyright")

-- configure bufls server
vim.lsp.config("bufls", {
	capabilities = capabilities,
	on_attach = on_attach,
})
vim.lsp.enable("bufls")

-- configure clangd server
vim.lsp.config("clangd", {
	capabilities = capabilities,
	on_attach = on_attach,
	root_dir = vim.fs.root(0, { ".git" }),
})
vim.lsp.enable("clangd")

-- configure emmet language server
-- capabilities.textDocument.completion.completionItem.snippetSupport = true
--
-- lspconfig.emmet_ls.setup({
-- 	-- on_attach = on_attach,
-- 	capabilities = capabilities,
-- 	filetypes = {
-- 		"css",
-- 		"eruby",
-- 		"html",
-- 		"javascript",
-- 		"javascriptreact",
-- 		"less",
-- 		"sass",
-- 		"scss",
-- 		"svelte",
-- 		"pug",
-- 		"typescriptreact",
-- 		"vue",
-- 	},
-- 	init_options = {
-- 		html = {
-- 			options = {
-- 				-- For possible options, see: https://github.com/emmetio/emmet/blob/master/src/config.ts#L79-L267
-- 				["bem.enabled"] = true,
-- 			},
-- 		},
-- 	},
-- })

-- configure lua server (with special settings)
vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	on_attach = on_attach,
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = {
					[vim.fn.expand("$VIMRUNTIME/lua")] = true,
					[vim.fn.stdpath("config") .. "/lua"] = true,
				},
			},
		},
	},
	root_dir = vim.fs.root(0, { "init.lua", ".git" }),
})
vim.lsp.enable("lua_ls")

-- require("nvim-rooter").setup({
-- 	rooter_patterns = { ".git", ".hg", ".svn" },
-- 	trigger_patterns = { "*" },
-- 	manual = false,
-- 	fallback_to_parent = false,
-- })

vim.cmd([[autocmd BufWritePre <buffer> lua vim.lsp.buf.format { async = true }]])
