--"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
--"   	     __          ___ _             _
--" 		  /\ \ \___     / _ \ |_   _  __ _(_)_ __  ___
--" 		 /  \/ / _ \   / /_)/ | | | |/ _` | | '_ \/ __|
--"		/ /\  / (_) | / ___/| | |_| | (_| | | | | \__ \
--"		\_\ \/ \___/  \/    |_|\__,_|\__, |_|_| |_|___/
--"                                    |___/
--"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
-- Single-file config for Neovim 0.12+. Works with zero plugins.

vim.loader.enable() -- byte-compile & cache Lua modules (faster startup)

-- Skip unused providers / built-in plugins (saves startup time)
for _, p in ipairs({ "python3", "node", "perl", "ruby" }) do
	vim.g["loaded_" .. p .. "_provider"] = 0
end
for _, p in ipairs({ "gzip", "tarPlugin", "zipPlugin", "tutor_mode_plugin" }) do
	vim.g["loaded_" .. p] = 1
end

-- ─────────────────────────── PLUGINS ───────────────────────────
-- Built-in plugin manager (:h vim.pack). Add a GitHub "user/repo" to the
-- list below, then :restart. Plugins install to stdpath("data")/site/pack/core.
--   Update: :lua vim.pack.update()   (review, then :w to apply / :q to cancel)
--   Remove: delete the line, :restart, then :lua vim.pack.del({ "repo-name" })
local plugins = {
	-- "nvim-mini/mini.nvim",
	-- "folke/tokyonight.nvim",
}
if #plugins > 0 then
	vim.pack.add(vim.tbl_map(function(p)
		return "https://github.com/" .. p
	end, plugins))
end

-- ─────────────────────────── OPTIONS ───────────────────────────
-- (Neovim defaults already cover: syntax, hidden, autoread, hlsearch,
--  incsearch, backspace, smarttab, belloff, cmdheight, undodir, ...)
vim.g.mapleader = " "
local o = vim.opt

o.title = true
o.keywordprg = ":help" -- K opens :help instead of :Man
o.termguicolors = true
o.background = "dark"
o.number = true
o.wrap = false
o.scrolloff = 10
o.sidescrolloff = 8
o.splitbelow = true
o.splitright = true
o.expandtab = false
o.smartindent = true
o.ignorecase = true
o.smartcase = true
o.wildignore = "*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx"
o.showmatch = true
o.matchtime = 2
o.lazyredraw = true
o.synmaxcol = 300
o.selection = "exclusive"
o.mouse = "a"
o.iskeyword:append("-")
o.cursorline = true

-- Files
o.swapfile = false
o.writebackup = false
o.undofile = true -- stored in stdpath("state")/undo (auto-created)
o.updatetime = 300
o.timeoutlen = 500
o.ttimeoutlen = 0

-- Completion: native as-you-type popup (0.12 'autocomplete')
o.autocomplete = true
o.complete:append("kspell") -- spelling suggestions when 'spell' is on
o.completeopt = { "menuone", "noselect", "popup" }
o.omnifunc = "syntaxcomplete#Complete" -- <C-x><C-o> fallback

-- Experimental 0.12 message/cmdline UI (no "Press ENTER" prompts). Uncomment to try:
-- require("vim._core.ui2").enable()

-- ─────────────────────────── KEYMAPS ───────────────────────────
local map = vim.keymap.set

-- Movement
map("n", "j", "gj")
map("n", "k", "gk")
map({ "n", "v" }, "H", "^")
map({ "n", "v" }, "L", "$")
map({ "n", "v" }, "M", "gm")
map("i", "jk", "<Esc>")
map("i", "kj", "<Esc>")

-- Tabs
map("n", "<leader>to", "<cmd>tabnew<CR>")
map("n", "<leader>tx", "<cmd>tabclose<CR>")
map("n", "<leader>tn", "<cmd>tabnext<CR>")
map("n", "<leader>tb", "<cmd>tabprevious<CR>")

-- Splits & windows
map("n", "<leader>sh", "<C-w>v")
map("n", "<leader>sv", "<C-w>s")
map("n", "<leader>se", "<C-w>=")
map("n", "<leader>sx", "<cmd>close<CR>")
map("n", "<leader>x", "<cmd>close<CR>")
for _, k in ipairs({ "h", "j", "k", "l" }) do
	map("n", "<C-" .. k .. ">", "<C-w>" .. k)
end
map("n", "<C-S-Left>", "<cmd>vertical resize +3<CR>")
map("n", "<C-S-Right>", "<cmd>vertical resize -3<CR>")
map("n", "<C-S-h>", "<C-w><")
map("n", "<C-S-l>", "<C-w>>")
map("n", "<C-S-k>", "<C-w>+")
map("n", "<C-S-j>", "<C-w>-")

-- Buffers
map("n", "<leader>n", "<cmd>bnext<CR>")
map("n", "<leader>b", "<cmd>bprevious<CR>")
map("n", "<leader>D", "<cmd>bd!<CR>", { desc = "Delete buffer" })

-- Clipboard
map({ "i", "c" }, "<C-v>", "<C-r>+", { desc = "Paste from clipboard" })
map({ "n", "v" }, "<C-v>", '"+gP', { desc = "Paste from clipboard" })
map({ "n", "v" }, "<C-c>", '"+y', { desc = "Copy to clipboard" })
map("v", "<C-x>", '"+x', { desc = "Cut to clipboard" })
map("x", "p", [["_dP]], { desc = "Paste without yanking replaced text" })
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })

-- Move lines
map({ "n", "i" }, "<A-j>", "<Esc><cmd>m .+1<CR>==")
map({ "n", "i" }, "<A-k>", "<Esc><cmd>m .-2<CR>==")
map("v", "<A-j>", ":m '>+1<CR>gv=gv")
map("v", "<A-k>", ":m '<-2<CR>gv=gv")
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Quit
map("n", "<leader>wq", "<cmd>wq<CR>", { desc = "Save & quit" })
map("n", "<leader>qw", "<cmd>wq<CR>", { desc = "Save & quit" })
map("n", "<leader>q!", "<cmd>q!<CR>", { desc = "Quit without saving" })
map("n", "<leader>q1", "<cmd>q!<CR>", { desc = "Quit without saving" })
map("n", "<leader>qq", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader>qa", "<cmd>qa<CR>", { desc = "Quit all" })
map("n", "<M-q>", "<cmd>q<CR>")

-- Typo abbreviations (only on the ':' line, so searching for "Q" still works)
for lhs, rhs in pairs({ Q = "q", q1 = "q!", Q1 = "q!", Qa = "qa", Qa1 = "qa!", W = "w", Wq = "wq", WQ = "wq", Set = "set", SEt = "set", SET = "set" }) do
	map("ca", lhs, function()
		return (vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == lhs) and rhs or lhs
	end, { expr = true })
end

-- Misc
map("n", "<leader>rc", "<cmd>edit $MYVIMRC<CR>", { desc = "Edit config" })
map("n", "<C-z>", "<cmd>setlocal spell! spelllang=en_us<CR>", { desc = "Toggle spell" })
map("n", "<leader>ff", ":find ", { desc = "Find file" })
map("n", "<leader>u", "<cmd>packadd nvim.undotree | Undotree<CR>", { desc = "Undo tree" })
map("n", "<leader>pa", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	print("file:", path)
end, { desc = "Copy file path" })
vim.api.nvim_create_user_command("ReloadConfig", "restart", { desc = "Restart Nvim (reloads config)" })

-- Completion keys: Tab/S-Tab cycle, Enter accepts only when an item is selected
map("i", "<Tab>", [[pumvisible() ? "\<C-n>" : "\<Tab>"]], { expr = true })
map("i", "<S-Tab>", [[pumvisible() ? "\<C-p>" : "\<S-Tab>"]], { expr = true })
map("i", "<CR>", [[pumvisible() && complete_info(['selected']).selected != -1 ? "\<C-y>" : "\<CR>"]], { expr = true })

-- Auto-pairs
map("i", "'", "''<left>")
map("i", '"', '""<left>')
map("i", "(", "()<left>")
map("i", "[", "[]<left>")
map("i", "{", "{}<left>")
map("i", "{;", "{};<left><left>")
map("i", "/*", "/**/<left><left>")

-- ─────────────────────────── AUTOCMDS ───────────────────────────
local group = vim.api.nvim_create_augroup("user_cmds", { clear = true })
local au = function(event, opts)
	opts.group = group
	vim.api.nvim_create_autocmd(event, opts)
end

-- Cursorline only in Normal mode
au("InsertEnter", { command = "setlocal nocursorline" })
au("InsertLeave", { command = "setlocal cursorline" })

au("TextYankPost", {
	callback = function()
		vim.hl.on_yank({ higroup = "ErrorMsg", timeout = 300 })
	end,
})

au("FileType", { pattern = { "help", "man" }, command = "nnoremap <buffer> q <cmd>quit<CR>" })

-- Auto toggle hlsearch: on while searching, off after any other key
vim.on_key(function(char)
	if vim.fn.mode() == "n" then
		local on = vim.tbl_contains({ "<CR>", "n", "N", "*", "#", "?", "/" }, vim.fn.keytrans(char))
		if vim.o.hlsearch ~= on then
			vim.o.hlsearch = on
		end
	end
end, vim.api.nvim_create_namespace("auto_hlsearch"))

-- ─────────────────────────── NETRW ───────────────────────────
map("n", "<leader>e", "<cmd>Lexplore<CR>")
map("n", "<leader>o", "<cmd>Explore<CR>")
vim.g.netrw_browse_split = 4
vim.g.netrw_keepdir = 0
vim.g.netrw_altv = 1
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_winsize = 15
au("FileType", {
	pattern = "netrw",
	callback = function()
		local o2 = { buffer = true, remap = true }
		map("n", "H", "u", o2) -- back in history
		map("n", "h", "-^", o2) -- up a directory
		map("n", "l", "<CR>", o2) -- open
		map("n", "L", "<CR>:Lexplore<CR>", o2) -- open & close explorer
		map("n", ".", "gh", o2) -- toggle dotfiles
	end,
})

-- ─────────────────────────── YANK RING ───────────────────────────
-- ╭───┬──────────────────────────┬───┬──────────────────╮
-- │ 1 │ Last delete              │ 0 │ Last yank        │
-- │ 2 │ Second last delete       │ 9 │ Second last yank │
-- │ 3 │ Third last delete        │ 8 │ Third last yank  │
-- │ 4 │ Fourth last delete       │ 7 │ Fourth last yank │
-- │ 5 │ Fifth last delete        │ 6 │ Fifth last yank  │
-- ╰───┴──────────────────────────┴───┴──────────────────╯
-- After a put, <C-n>/<C-p> swaps it with the next/previous register.
local prev0, prev9
au("VimEnter", {
	callback = function()
		prev0, prev9 = vim.fn.getreginfo("0"), vim.fn.getreginfo("9")
	end,
})
au("TextYankPost", {
	callback = function()
		if vim.v.event.regname ~= "" then
			return
		end
		for i = 6, 8 do
			vim.fn.setreg(tostring(i), vim.fn.getreginfo(tostring(i + 1)))
		end
		if vim.v.event.operator == "y" then
			prev0.isunnamed = false
			vim.fn.setreg("9", prev0)
			prev9, prev0 = vim.fn.getreginfo("9"), vim.fn.getreginfo("0")
		else
			vim.fn.setreg("9", prev9)
		end
	end,
})

local last_put, cycle_reg
local cycle_group = vim.api.nvim_create_augroup("yank_cycle", { clear = true })
for _, key in ipairs({ "p", "P", "gp", "gP", "zp", "zP", "[p", "]p" }) do
	map("n", key, function()
		last_put = key
		vim.api.nvim_clear_autocmds({ group = cycle_group })
		vim.schedule(function()
			vim.api.nvim_create_autocmd("CursorMoved", {
				group = cycle_group,
				once = true,
				callback = function()
					last_put, cycle_reg = nil, nil
				end,
			})
		end)
		return key
	end, { expr = true, desc = "Track put actions" })
end
local function cycle_put(step)
	return function()
		if not last_put then
			return vim.api.nvim_echo({ { "Cannot cycle put. Cursor has moved", "ErrorMsg" } }, false, {})
		end
		cycle_reg = ((cycle_reg or tonumber(vim.fn.getreginfo('"').points_to) or 0) + step) % 10
		if vim.tbl_isempty(vim.fn.getreginfo(tostring(cycle_reg))) then
			return vim.api.nvim_echo({ { ("Skipping register %d since it's empty"):format(cycle_reg), "ErrorMsg" } }, false, {})
		end
		vim.cmd.normal(('u"%d%s'):format(cycle_reg, last_put))
		vim.api.nvim_echo({ { ("Paste using [%d/9]"):format(cycle_reg) } }, false, {})
	end
end
map("n", "<C-n>", cycle_put(1), { desc = "Swap put with next register" })
map("n", "<C-p>", cycle_put(-1), { desc = "Swap put with previous register" })

-- ─────────────────────────── RUN / FORMAT ───────────────────────────
local runners = { java = "java", python = "python" }
local function code_run()
	vim.cmd.write()
	local cmd = runners[vim.bo.filetype]
	if cmd then
		vim.cmd("!" .. cmd .. ' "%"')
	else
		print("No runner configured for filetype: " .. vim.bo.filetype)
	end
end
map("n", "<C-s>", code_run, { desc = "Save & run file" })
map("i", "<C-CR>", function()
	vim.cmd.stopinsert()
	code_run()
end, { desc = "Save & run file" })

map("n", "<leader>f", function()
	if vim.bo.filetype ~= "java" then
		return print("No formatter for " .. vim.bo.filetype)
	end
	if vim.fn.executable("google-java-format") == 0 then
		return print("google-java-format not found in PATH")
	end
	vim.cmd.write()
	local view = vim.fn.winsaveview()
	vim.cmd("%!google-java-format -")
	if vim.v.shell_error ~= 0 then
		vim.cmd.undo() -- don't replace code with the error output
		return print("google-java-format failed (syntax error?)")
	end
	vim.fn.winrestview(view)
	print("Java formatted.")
end, { desc = "Format code" })
