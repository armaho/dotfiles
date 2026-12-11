return {
	"nvim-orgmode/orgmode",
	event = "VeryLazy",
	config = function()
		require("orgmode").setup({
			mappings = {
        prefix = "<Leader>p",
      },
			org_agenda_files = "~/orgfiles/**/*",
			org_default_notes_file = "~/orgfiles/refile.org",
		})

		vim.lsp.enable("org")

		vim.api.nvim_set_hl(0, "@org.keyword.done", { fg = "#A6E3A1", bold = true })
		vim.api.nvim_set_hl(0, "@org.agenda.scheduled", { fg = "#89DCEB" })
		vim.api.nvim_set_hl(0, "@org.agenda.scheduled_past", { fg = "#FAB387" })
	end,
}
