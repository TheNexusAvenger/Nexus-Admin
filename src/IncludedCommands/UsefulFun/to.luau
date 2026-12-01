--Implementation of a command.
--!strict

local IncludedCommandUtil = require(script.Parent.Parent:WaitForChild("IncludedCommandUtil"))
local Types = require(script.Parent.Parent.Parent:WaitForChild("Types"))

return {
    Keyword = "to",
    Category = "UsefulFunCommands",
    Description = "Teleports you to another player.",
    Arguments = {
        {
            Type = "nexusAdminPlayers @ positionVector3",
            Name = "Player",
            Description = "Player to teleport to.",
        },
    },
    ServerRun = function(CommandContext: Types.CmdrCommandContext, Destination: {Player} | Vector3)
        local Util = IncludedCommandUtil.ForContext(CommandContext)

        --Get the target location.
        local TargetLocation
        local TargetPlayer
        if typeof(Destination) == "table" then
            for _, NewTargetPlayer in Destination do
                if NewTargetPlayer.Character then
                    local HumanoidRootPart = NewTargetPlayer.Character:FindFirstChild("HumanoidRootPart") :: BasePart
                    if HumanoidRootPart then
                        TargetPlayer = NewTargetPlayer
                        TargetLocation = HumanoidRootPart.CFrame
                        break
                    end
                end
            end
        else
            TargetLocation = CFrame.new(Destination)
        end

        --Telelport the executing player.
        if TargetLocation then
            local Player = CommandContext.Executor
            if Player ~= TargetPlayer then
                Util:TeleportPlayer(Player,TargetLocation * CFrame.new(math.random(-20, 20) / 10, 0, math.random(-20, 20) / 10))
            end
        end
    end,
}