if type(kick) ~= "function" then
  print("KICK FUNCTION NOT EXIST. USE Loader.lua TO LOAD THIS FILE AND TO SET UP kick VARIABLE")
  return
end

-- Blockman GO WatchDog
-- Made By DV7 Team
-- For BG Devs because their antiCheat sucks;

local lastPos = nil
local lastTime = os.clock()

function getSpeed()
    local p = PlayerManager:getClientPlayer()
    if not p then return 0 end

    local pos = p:getPosition()
    if not lastPos then
        lastPos = {x = pos.x, z = pos.z}
        lastTime = os.clock()
        return 0
    end

    local t = os.clock()
    local dt = t - lastTime
    if dt <= 0 then return 0 end

    local dx = pos.x - lastPos.x
    local dz = pos.z - lastPos.z
    local speed = math.sqrt(dx*dx + dz*dz) / dt

    lastPos = {x = pos.x, z = pos.z}
    lastTime = t

    return math.floor(speed)
end

local airStart = nil

function isInAir()
    local p = PlayerManager:getClientPlayer().Player
    if not p then return false end

    if not p.onGround then
        if not airStart then airStart = os.clock() end
    else
        airStart = nil
    end

    return airStart and (os.clock() - airStart >= 5) or false
end


WatchDog = {}
WatchDog.isPrintMessage = false
function WatchDog:init()
  if WatchDog.isPrintMessage == false then
    print("[WATCHDOG IS RUNNING]")
    print(" ~ BLOCKMAN GO WATCHDOG BY DV7 TEAM ~ ")
    WatchDog.isPrintMessage = true
  end
  if getSpeed() > 16 then
    kick("Error Detected, ID 17")
  end
  if isInAir() then
    kick("Error Detected, ID 17")
  end
end

local ECOT = EntityCache.onTick
local LTOT = LuaTimer.onTick
if not ECOT then
  print("WatchDog could not run on instance EntityCache")
else  
  function EntityCache:onTick()
    WatchDog:init()
    ECOT(self);
  end
end
if not LTOT then
  print("WatchDog could not run on instance LuaTimer")
else
  function LuaTimer:onTick()
    WatchDog:init()
    LTOT(self)
  end
end
