
--作者;轻烟
--作者QQ;2796579186
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local highlightTemplate = Instance.new("Highlight")
highlightTemplate.Name = "Highlight"
highlightTemplate.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

local function addHighlightToPlayer(player)
    repeat task.wait() until player.Character
    local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
    
    if rootPart and not rootPart:FindFirstChild("Highlight") then
        local highlightClone = highlightTemplate:Clone()
        highlightClone.Adornee = player.Character
        highlightClone.Parent = rootPart
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(function()
        addHighlightToPlayer(player)
    end)
end

Players.PlayerAdded:Connect(function(player)
    addHighlightToPlayer(player)
end)

Players.PlayerRemoving:Connect(function(playerRemoved)
    if playerRemoved.Character then
        local rootPart = playerRemoved.Character:FindFirstChild("HumanoidRootPart")
        if rootPart and rootPart:FindFirstChild("Highlight") then
            rootPart.Highlight:Destroy()
        end
    end
end)

RunService.Heartbeat:Connect(function()
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
            if rootPart and not rootPart:FindFirstChild("Highlight") then
                local highlightClone = highlightTemplate:Clone()
                highlightClone.Adornee = player.Character
                highlightClone.Parent = rootPart
            end
        end
    end
end)
