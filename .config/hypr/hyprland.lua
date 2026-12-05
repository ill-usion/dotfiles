-- ==================================================================
-- Hyprland Lua config
-- Migrated from hyprland.conf (hyprlang) to hyprland.lua (Hyprland 0.55+)
-- See https://wiki.hypr.land/Configuring/Start/ for the full API.
--
-- A few dispatcher/effect mappings below are marked "BEST EFFORT" —
-- these are areas where the official wiki examples I could find didn't
-- give an exact 1:1 replacement for the old hyprlang syntax. Test them
-- with `hyprctl reload` and check `hyprctl log` / the on-screen config
-- error banner before relying on them.
-- ==================================================================

------------------
---- MONITORS ----
------------------
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

-- monitor = eDP-1, disable
-- hl.monitor({ output = "eDP-1", disabled = true })

-- monitor = eDP-1, 1920x1080@144, auto, 1
-- hl.monitor({ output = "eDP-1", mode = "1920x1080@144", position = "auto", scale = 1 })

hl.monitor({ output = "eDP-1", mode = "1920x1080@60", position = "auto", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "auto", scale = 1 })

-- monitor = DP-1, 1920x1080@144, auto, 1
-- hl.monitor({ output = "DP-1", mode = "1920x1080@144", position = "auto", scale = 1 })

hl.monitor({ output = "DP-3", mode = "2560x1440@144", position = "0x0", scale = 1 })

---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager  = "nautilus --new-window"
local menu         = "wofi --show drun "
local SCRIPTS      = "~/.config/scripts"

-------------------
---- AUTOSTART ----
-------------------
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- exec-once has no direct keyword in Lua - subscribe to the session start event instead.

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar & hyprpaper & swaync -c ~/.config/swaync/config.json")
    hl.exec_cmd("waypaper --restore") -- Apply waypaper config
    -- hl.exec_cmd("swayidle -w timeout 300 \"swaylock -f\"")
    hl.exec_cmd("easyeffects --gapplication-service")
    hl.exec_cmd("xsettingsd")
    hl.exec_cmd(SCRIPTS .. "/start-hyprsunset.sh") -- Restore the previous state of hyprsunset
    -- For Screensharing
    hl.exec_cmd("dbus-update-activation-enviroment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")  -- Stores only text data
    hl.exec_cmd("wl-paste --type image --watch cliphist store") -- Stores only image data
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_THEME", "Adawaita-dark")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("HYPRSHOT_DIR", (os.getenv("HOME") or "$HOME") .. "/Pictures")

-----------------------
---- LOOK AND FEEL ----
-----------------------
-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,

        border_size = 2,

        col = {
            active_border = "rgba(ffffff1a)",
            inactive_border = "rgba(88888800)",
        },

        resize_on_border = true,

        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 5,
        rounding_power = 2,

        active_opacity = 1,
        inactive_opacity = 0.7,

        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
            noise = 0,
            brightness = 1,
            vibrancy = 0.5,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Bezier curves, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("linear",         { type = "bezier", points = { {0, 0}, {1, 1} } })
hl.curve("md3_standard",   { type = "bezier", points = { {0.2, 0}, {0, 1} } })
hl.curve("md3_decel",      { type = "bezier", points = { {0.05, 0.7}, {0.1, 1} } })
hl.curve("md3_accel",      { type = "bezier", points = { {0.3, 0}, {0.8, 0.15} } })
hl.curve("overshot",       { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.1} } })
hl.curve("crazyshot",      { type = "bezier", points = { {0.1, 1.5}, {0.76, 0.92} } })
hl.curve("hyprnostretch",  { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.0} } })
hl.curve("fluent_decel",   { type = "bezier", points = { {0.1, 1}, {0, 1} } })
hl.curve("easeInOutCirc",  { type = "bezier", points = { {0.85, 0}, {0.15, 1} } })
hl.curve("easeInExpo",     { type = "bezier", points = { {0.95, 0.05}, {0.8, 0.04} } })
hl.curve("easeOutCirc",    { type = "bezier", points = { {0, 0.55}, {0.45, 1} } })
hl.curve("easeOutExpo",    { type = "bezier", points = { {0.16, 1}, {0.3, 1} } })
hl.curve("easeInOut",      { type = "bezier", points = { {0.77, 0}, {0.18, 1} } })
hl.curve("easeInOutBounce",{ type = "bezier", points = { {0.68, -0.55}, {0.27, 1.55} } })

hl.animation({ leaf = "windows",      enabled = true, speed = 3,   bezier = "md3_decel",   style = "popin 33%" })
hl.animation({ leaf = "windowsMove",  enabled = true, speed = 4,   bezier = "hyprnostretch" })
hl.animation({ leaf = "layersIn",     enabled = true, speed = 0.5, bezier = "easeInExpo",  style = "fade" })
hl.animation({ leaf = "layersOut",    enabled = true, speed = 1,   bezier = "easeOutCirc", style = "popin 60%" })
hl.animation({ leaf = "border",       enabled = true, speed = 10,  bezier = "default" })
hl.animation({ leaf = "fade",         enabled = true, speed = 2.5, bezier = "md3_decel" })
hl.animation({ leaf = "workspaces",   enabled = true, speed = 3.5, bezier = "easeOutExpo", style = "slidefade 33%" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 3,   bezier = "md3_decel" })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/
hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us,ara",
        kb_options = "grp:alt_shift_toggle,grp_win_space_toggle",

        follow_mouse = 1,

        touchpad = {
            natural_scroll = true,
            scroll_factor = 0.5,
        },
    },

    cursor = {
        no_hardware_cursors = true,
    },

    xwayland = {
        force_zero_scaling = true,
    },
})

-- Trackpad gestures
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
-- hl.gesture({ fingers = 2, direction = "pinchin", action = "fullscreen" })
-- hl.gesture({ fingers = 2, direction = "pinchout", action = "float" })

hl.device({
    name = "glorious-model-o",
    sensitivity = -0.75,
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("swaylock -f"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd(SCRIPTS .. "/launch-power-menu.sh"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("swaync-client -t -sw"))

-- Apps
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(SCRIPTS .. "/launch-browser.sh"))
hl.bind("CTRL + SHIFT + D", hl.dsp.exec_cmd(SCRIPTS .. "/launch-discord.sh"))
hl.bind("CTRL + SHIFT + Y", hl.dsp.exec_cmd(SCRIPTS .. "/launch-youtube.sh"))
hl.bind("CTRL + SHIFT + M", hl.dsp.exec_cmd(SCRIPTS .. "/launch-ytmusic.sh"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Switch windows (swap active window with the one in a direction)
-- BEST EFFORT: hl.dsp.window.swap() shape isn't documented in the sources I could
-- verify — confirm the field name (likely `direction`) with `hyprctl dispatch` /
-- the LSP stubs before relying on these.
hl.bind(mainMod .. " + ALT + up", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + ALT + down", hl.dsp.window.swap({ direction = "down" }))
hl.bind(mainMod .. " + ALT + left", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.swap({ direction = "right" }))

-- Resize active window
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -100, y = 0 }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 100, y = 0 }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -100 }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 100 }))

-- Toggle fullscreen & Maximize
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = 1 }))

-- Misc keybinds
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -z -m region"))              -- Take a screenshot
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(SCRIPTS .. "/ocr-screenshot.sh"))       -- Screenshot, OCR, copy text
hl.bind(mainMod .. " + CTRL + R", hl.dsp.exec_cmd("hyprctl reload"))                       -- Reload hyprland
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec_cmd(SCRIPTS .. "/reload-waybar.sh"))          -- Reload waybar
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("waypaper --random"))                   -- Random wallpaper
hl.bind(mainMod .. " + CTRL + W", hl.dsp.exec_cmd("waypaper"))                             -- Wallpaper selector
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd(SCRIPTS .. "/toggle-hyprsunset.sh"))     -- Toggle night light
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy")) -- Clipboard history
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(SCRIPTS .. "/color-picker.sh"))          -- Color picker
-- hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("lutris"))
hl.bind(mainMod .. " + ALT + Q", hl.dsp.exec_cmd(SCRIPTS .. "/set-power-profile.sh Q"))     -- Power profile: Quiet
hl.bind(mainMod .. " + ALT + B", hl.dsp.exec_cmd(SCRIPTS .. "/set-power-profile.sh B"))     -- Power profile: Balanced
hl.bind(mainMod .. " + ALT + P", hl.dsp.exec_cmd(SCRIPTS .. "/set-power-profile.sh P"))     -- Power profile: Performance

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +2%"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -2%"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

-- Floating windows
hl.window_rule({
    name = "kitty-float",
    match = { class = "kitty" },
    float = true,
    -- BEST EFFORT: no dedicated `center` effect was confirmed in the docs I could
    -- verify, so centering is approximated via a `move` expression instead.
    move = { "monitor_w/2 - window_w/2", "monitor_h/2 - window_h/2" },
})
hl.window_rule({ match = { class = "pavucontrol" }, float = true })
hl.window_rule({ match = { class = "blueman-manager" }, float = true })
hl.window_rule({ match = { class = "nm-connection-editor" }, float = true })
hl.window_rule({ match = { title = "Easy Effects" }, float = true })
hl.window_rule({ match = { title = "Easy Effects" }, size = { 600, 500 } })
hl.window_rule({ match = { title = "Picture in picture" }, opacity = "1 1 1" })

-- Layer rules
hl.layer_rule({ match = { namespace = "wofi" }, blur = true })
hl.layer_rule({ match = { namespace = "waybar" }, blur = true })
hl.layer_rule({ match = { namespace = "hyprpicker" }, no_anim = true })
hl.layer_rule({ match = { namespace = "selection" }, no_anim = true })
hl.layer_rule({ match = { namespace = "swaync-control-center" }, animation = "windows" })

-- Workspaces
hl.workspace_rule({ workspace = "1", monitor = "DP-3", default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-3" })
hl.workspace_rule({ workspace = "3", monitor = "DP-3" })
hl.workspace_rule({ workspace = "4", monitor = "DP-3" })

hl.workspace_rule({ workspace = "5", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "6", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "7", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "8", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "9", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "0", monitor = "eDP-1" })
-- ==================================================================
