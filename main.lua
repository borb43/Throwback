local quit_event_ref = love.event.quit
function love.event.quit(type, ...)
    _RESTART_TYPE = type
    quit_event_ref(type, ...)
end

love.quit = function ()
    if _RESTART_TYPE ~= "restart" then
        SMODS.restart_game()
        return true
    end
    _RESTART_TYPE = nil
end