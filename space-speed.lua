-- space-speed.lua
-- Holding <SPACE> increases playback speed to 2x, letting go sets playback speed back to normal. 
-- If <SPACE> is pressed and released quickly, it will pause playback instead.
-- Link: https://github.com/mustaqimM/mpv-scripts/blob/master/space-speed.lua

-- local t, fast, base = nil, false, 1
-- mp.add_forced_key_binding("SPACE", "hold_ff", function(e)
--     if e.event == "down" then t = mp.add_timeout(0.4, function() fast = true; base = mp.get_property_number("speed", 1); mp.set_property("speed", 2) end)
--     elseif e.event == "up" then if t then t:kill() end; if fast then fast = false; mp.set_property("speed", base) else mp.command("cycle pause") end end
-- end, {complex = true})

local timer = nil
local is_fast = false
local base_speed = 1

local function stop_fast_forward()
    if timer then
        timer:kill()
        timer = nil
    end
    if is_fast then
        is_fast = false
        mp.set_property("speed", base_speed)
        mp.osd_message("", 0)
    else
        mp.command("cycle pause")
    end
end

mp.add_forced_key_binding("SPACE", "hold_ff", function(e)
    if e.event == "down" then
        timer = mp.add_timeout(0.4, function()
            is_fast = true
            base_speed = mp.get_property_number("speed", 1)
            mp.set_property("speed", 2)
            mp.osd_message("⏩ 2x", 999)
        end)
    elseif e.event == "up" then
        stop_fast_forward()
    end
end, {complex = true})
