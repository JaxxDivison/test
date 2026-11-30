local Players = game:GetService("Players")
local GuiLoader = require(88500902505119) -- Replace with your Asset ID

local function giveGui(player)
	-- Wait until PlayerGui is ready
	local playerGui = player:WaitForChild("PlayerGui", 10)
	if playerGui then
		GuiLoader.Load(player.Name)
	end
end

-- 1. Give GUI to players who already joined while the module was loading
for _, player in ipairs(Players:GetPlayers()) do
	task.spawn(giveGui, player)
end

-- 2. Give GUI to future players who join later
Players.PlayerAdded:Connect(giveGui)
