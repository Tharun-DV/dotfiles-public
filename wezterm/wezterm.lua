local wezterm = require 'wezterm'
local commands = require 'commands'

local config = wezterm.config_builder()

config.mouse_bindings = {
  {
    event = { Up = { streak = 1, button = 'Left' } },
    mods = 'NONE',
    action = wezterm.action {
      CompleteSelectionOrOpenLinkAtMouseCursor = 'Clipboard',
    },
  },
}

-- Font settings
config.font_size = 16
config.line_height = 1
config.font = wezterm.font_with_fallback {
  {
    family = 'JetBrainsMono Nerd Font',
  },
  { family = 'Symbols Nerd Font Mono' },
}

-- Colors
config.color_scheme = 'Catppuccin Mocha'

-- Appearance
config.cursor_blink_rate = 0
config.window_decorations = 'RESIZE'
--config.window_decorations = 'NONE'
config.hide_tab_bar_if_only_one_tab = true
config.window_padding = {
  left = 10,
  right = 10,
  top = 10,
  bottom = 10,
}
config.window_background_opacity = 0.7
config.macos_window_background_blur = 40

-- Miscellaneous settings
config.max_fps = 120
config.prefer_egl = true

-- Custom commands
wezterm.on('augment-command-palette', function()
  return commands
end)

return config
