
-- ==========================================
-- HYPRLAND 0.57.2
-- MINIMAL DESKTOP CONFIGURATION
-- ==========================================

local mainMod = "SUPER"

-- ==========================================
-- APPLICATION KEYBINDS
-- ==========================================

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("nautilus"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("gnome-control-center"))
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("rofi -show drun"))

-- ==========================================
-- STARTUP APPLICATIONS
-- ==========================================

hl.on("hyprland.start", function()
    hl.exec_cmd("ironbar")
    hl.exec_cmd("mako")
end)

-- ==========================================
-- VOLUME CONTROLS
-- ==========================================

hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

-- ==========================================
-- MEDIA CONTROLS
-- ==========================================

hl.bind("XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"))

hl.bind("XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"))

hl.bind("XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"))

-- ==========================================
-- APPEARANCE AND TILING
-- ==========================================

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 0,
        layout = "dwindle",
        resize_on_border = true,
    },

    decoration = {
        rounding = 10,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = false,
        },

        blur = {
            enabled = false,
        },
    },

    animations = {
        enabled = false,
    },

    dwindle = {
        preserve_split = true,
    },

    input = {
        kb_layout = "gb",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
        },
    },
})

-- ==========================================
-- WINDOW NAVIGATION
-- ==========================================

hl.bind(mainMod .. " + H",
    hl.dsp.focus({ direction = "left" }))

hl.bind(mainMod .. " + L",
    hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + K",
    hl.dsp.focus({ direction = "up" }))

hl.bind(mainMod .. " + J",
    hl.dsp.focus({ direction = "down" }))

-- ==========================================
-- MOVE WINDOWS
-- ==========================================

hl.bind(mainMod .. " + SHIFT + H",
    hl.dsp.window.move({ direction = "left" }))

hl.bind(mainMod .. " + SHIFT + L",
    hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + SHIFT + K",
    hl.dsp.window.move({ direction = "up" }))

hl.bind(mainMod .. " + SHIFT + J",
    hl.dsp.window.move({ direction = "down" }))

-- ==========================================
-- WORKSPACES
-- ==========================================

for i = 1, 5 do
    hl.bind(mainMod .. " + " .. i,
        hl.dsp.focus({ workspace = i }))

    hl.bind(mainMod .. " + SHIFT + " .. i,
        hl.dsp.window.move({ workspace = i }))
end

-- ==========================================
-- WINDOW CONTROLS
-- ==========================================

hl.bind(mainMod .. " + Q",
    hl.dsp.window.close())

hl.bind(mainMod .. " + V",
    hl.dsp.window.float({ action = "toggle" }))

-- SUPER + M EXITS HYPRLAND
hl.bind(mainMod .. " + M",
    hl.dsp.exit())
