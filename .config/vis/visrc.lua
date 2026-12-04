-- load standard vis module, providing parts of the Lua API
require('vis')

-- plugin manager (vis-plug)
local plug = require('plugins/vis-plug')

local plugins = {
	{ 'w0x7y/vis-smartindent' },
	{ 'erf/vis-cursors' },
        { 'codeberg.org/luxanna/vis-autoclose' },
	{ 'git.symlinx.net/vis-modal' },
	{ 'git.disroot.org/oink/vis-smart-numbers' }, 
	{ 'przmv/base16-vis', theme = 'themes/base16-ashes' },
}
plug.init(plugins, true)

vis.events.subscribe(vis.events.INIT, function()
	-- Your global configuration options
end)

vis.events.subscribe(vis.events.WIN_OPEN, function(win) -- luacheck: no unused args
	-- Your per window configuration options e.g.
	-- vis:command('set number')
end)
