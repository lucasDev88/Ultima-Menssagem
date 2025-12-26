local RunService = game:GetService("RunService")

local Players = game:GetService("Players") 

local IsServer = RunService:IsServer()

local TpPathService = {}
TpPathService.__index = TpPathService

function TpPathService:_init()
    if IsServer then
        return self:_initServer()
    else
        return self:_initClient()
    end
end

function TpPathService:_initServer()

end

function TpPathService:_initClient()
    
end

function TpPathService:TeleportToGame(Player: Player)
    
end

return TpPathService