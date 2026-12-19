vim.lsp.config['c_lsp'] = {
	cmd = { 'clangd' },
	filetypes = { 'c' },
	root_markers = { '.git', 'LICENSE', 'README.md' },
	on_attach = function(client, bufnr)
		vim.lsp.completion.enable(true, client.id, bufnr, {
			autotrigger = true,
			convert = function(item)
				return { abbr = item.label:gsub("%b()", "") }
			end,
		})
		vim.keymap.set("i", "<C-space>", vim.lsp.completion.get, { desc = "trigger autocompletion" })
	end
}
vim.lsp.enable("c_lsp")
