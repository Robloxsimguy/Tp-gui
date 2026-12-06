local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Remove old GUI if re-executed
local existing = player:WaitForChild("PlayerGui"):FindFirstChild("DeltaTPListGui")
if existing then existing:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "DeltaTPListGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Main Window
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 230, 0, 260)
frame.Position = UDim2.new(0.5, -115, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

-- Top Bar
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 30)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Player TP List"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 24, 0, 24)
minBtn.Position = UDim2.new(1, -54, 0, 3)
minBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 14
minBtn.Parent = frame
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -27, 0, 3)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = frame
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Content Area
local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -30)
content.Position = UDim2.new(0, 0, 0, 30)
content.BackgroundTransparency = 1
content.Parent = frame

-- Scrolling Player List
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(0.9, 0, 0, 175)
scroll.Position = UDim2.new(0.05, 0, 0, 5)
scroll.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = content
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 5)
padding.PaddingBottom = UDim.new(0, 5)
padding.Parent = scroll

-- Refresh Player Buttons
local function refreshList()
	for _, child in ipairs(scroll:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			local pBtn = Instance.new("TextButton")
			pBtn.Size = UDim2.new(0.92, 0, 0, 28)
			pBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
			pBtn.Text = plr.DisplayName .. " (@" .. plr.Name .. ")"
			pBtn.TextColor3 = Color3.new(1, 1, 1)
			pBtn.Font = Enum.Font.Gotham
			pBtn.TextSize = 12
			pBtn.TextTruncate = Enum.TextTruncate.AtEnd
			pBtn.Parent = scroll
			Instance.new("UICorner", pBtn).CornerRadius = UDim.new(0, 5)

			pBtn.MouseButton1Click:Connect(function()
				local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				local targetRoot = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
				if myRoot and targetRoot then
					myRoot.CFrame = targetRoot.CFrame + Vector3.new(0, 3, 0)
				end
			end)
		end
	end
end

refreshList()
Players.PlayerAdded:Connect(refreshList)
Players.PlayerRemoving:Connect(function()
	task.wait(0.1)
	refreshList()
end)

-- Waypoint Buttons
local savedCFrame = nil

local saveBtn = Instance.new("TextButton")
saveBtn.Size = UDim2.new(0.43, 0, 0, 32)
saveBtn.Position = UDim2.new(0.05, 0, 0, 188)
saveBtn.Text = "Save Spot"
saveBtn.BackgroundColor3 = Color3.fromRGB(55, 160, 85)
saveBtn.TextColor3 = Color3.new(1, 1, 1)
saveBtn.Font = Enum.Font.GothamBold
saveBtn.TextSize = 12
saveBtn.Parent = content
Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 6)

local loadBtn = Instance.new("TextButton")
loadBtn.Size = UDim2.new(0.43, 0, 0, 32)
loadBtn.Position = UDim2.new(0.52, 0, 0, 188)
loadBtn.Text = "TP to Spot"
loadBtn.BackgroundColor3 = Color3.fromRGB(130, 80, 220)
loadBtn.TextColor3 = Color3.new(1, 1, 1)
loadBtn.Font = Enum.Font.GothamBold
loadBtn.TextSize = 12
loadBtn.Parent = content
Instance.new("UICorner", loadBtn).CornerRadius = UDim.new(0, 6)

saveBtn.MouseButton1Click:Connect(function()
	local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if myRoot then
		savedCFrame = myRoot.CFrame
		saveBtn.Text = "Saved!"
		task.wait(1)
		saveBtn.Text = "Save Spot"
	end
end)

loadBtn.MouseButton1Click:Connect(function()
	local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if myRoot and savedCFrame then
		myRoot.CFrame = savedCFrame
	end
end)

-- Minimize & Close
local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	content.Visible = not minimized
	frame.Size = minimized and UDim2.new(0, 230, 0, 30) or UDim2.new(0, 230, 0, 260)
	minBtn.Text = minimized and "+" or "-"
end)

closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
