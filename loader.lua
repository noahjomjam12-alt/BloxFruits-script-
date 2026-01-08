-- Fake Virus Prank Script (Black Screen Overlay)
-- by @GoKazee

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

if getgenv().GoKazeeVirus then return end
getgenv().GoKazeeVirus = true

-- Notify รัวๆ
task.spawn(function()
	for i = 1, 25 do
		pcall(function()
			StarterGui:SetCore("SendNotification", {
				Title = "⛔️ VIRUS",
				Text = "virus running ⛔️",
				Duration = 0.3
			})
		end)
		task.wait(0.12)
	end
end)

-- ScreenGui หลัก (ไม่ทับของเก่า)
local gui = Instance.new("ScreenGui")
gui.Name = "GoKazeeVirusUI"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.Parent = player:WaitForChild("PlayerGui")

-- หน้าจอดำ (Overlay)
local black = Instance.new("Frame")
black.Size = UDim2.new(1,0,1,0)
black.BackgroundColor3 = Color3.new(0,0,0)
black.BackgroundTransparency = 1
black.ZIndex = 999
black.Parent = gui

-- ค่อยๆ ดำ
TweenService:Create(
	black,
	TweenInfo.new(1.2, Enum.EasingStyle.Linear),
	{BackgroundTransparency = 0}
):Play()

-- ข้อความกระพริบ
local text = Instance.new("TextLabel")
text.Size = UDim2.new(1,0,1,0)
text.BackgroundTransparency = 1
text.Text = "by @GoKazee"
text.TextColor3 = Color3.fromRGB(255,0,0)
text.TextScaled = true
text.Font = Enum.Font.GothamBlack
text.ZIndex = 1000
text.Parent = gui

task.spawn(function()
	while true do
		text.Visible = true
		task.wait(0.08)
		text.Visible = false
		task.wait(0.08)
	end
end)

-- หน่วงเล็กน้อยให้เหมือนเกมค้าง
task.spawn(function()
	for i = 1, 200 do
		task.wait()
	end
end)

-- เด้งออกเกม
task.delay(4.5, function()
	player:Kick("Connection lost.\nvirus running ⛔️\n\nby @GoKazee")
end)
