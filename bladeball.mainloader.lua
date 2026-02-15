-- Blade Ball Cinematic Loading Screen (Fully Unleaveable)
-- Place this LocalScript in StarterGui

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ======== FULLY DISABLE LEAVING AND CORE GUI ========
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)

-- Re-hide CoreGui periodically to prevent mobile swipe menus
local disableCoreGui = true
spawn(function()
    while disableCoreGui do
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
        task.wait(0.1)
    end
end)

-- Wait 5 seconds before showing loading screen
task.wait(5)

-- ======== CREATE GUI ========
local gui = Instance.new("ScreenGui")
gui.Name = "BladeBallLoading"
gui.ResetOnSpawn = false
gui.Parent = playerGui
gui.IgnoreGuiInset = true

-- Full-screen input blocker
local inputBlocker = Instance.new("Frame")
inputBlocker.Size = UDim2.new(1,0,1,0)
inputBlocker.Position = UDim2.new(0,0,0,0)
inputBlocker.BackgroundTransparency = 1
inputBlocker.Active = true
inputBlocker.Visible = true
inputBlocker.Parent = gui

-- Background
local background = Instance.new("Frame")
background.Size = UDim2.new(1,0,1,0)
background.Position = UDim2.new(0,0,0,0)
background.BackgroundColor3 = Color3.fromRGB(10,10,15)
background.BorderSizePixel = 0
background.Parent = gui

-- Title
local title = Instance.new("TextLabel")
title.AnchorPoint = Vector2.new(0.5,0.5)
title.Position = UDim2.new(0.5,0,0.3,0)
title.Size = UDim2.new(0.6,0,0.15,0)
title.BackgroundTransparency = 1
title.Text = "Initializing ForceClash"
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Parent = background

-- Status Text Lines
local statusTexts = {
    "Loading Core Modules...",
    "Charging Energy Blades...",
    "Syncing Player Data...",
    "Optimizing Battle Arena...",
    "Initializing Combat Systems...",
    "Calibrating Neon Effects..."
}

local statusLabels = {}
for i, text in ipairs(statusTexts) do
    local label = Instance.new("TextLabel")
    label.AnchorPoint = Vector2.new(0.5,0.5)
    label.Position = UDim2.new(0.5,0,0.75 + i*0.03,0)
    label.Size = UDim2.new(0.6,0,0.04,0)
    label.BackgroundTransparency = 1
    label.Text = ""
    label.TextScaled = true
    label.Font = Enum.Font.Gotham
    label.TextColor3 = Color3.fromRGB(200,200,255)
    label.Parent = background
    table.insert(statusLabels, label)
end

-- Loading Bar
local barBG = Instance.new("Frame")
barBG.AnchorPoint = Vector2.new(0.5,0.5)
barBG.Position = UDim2.new(0.5,0,0.65,0)
barBG.Size = UDim2.new(0.6,0,0.03,0)
barBG.BackgroundColor3 = Color3.fromRGB(40,40,50)
barBG.BorderSizePixel = 0
barBG.Parent = background

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0,0,1,0)
barFill.BackgroundColor3 = Color3.fromRGB(255,0,0)
barFill.BorderSizePixel = 0
barFill.Parent = barBG

local UICorner1 = Instance.new("UICorner", barBG)
local UICorner2 = Instance.new("UICorner", barFill)

-- Bar Glow / Pulse
local barGlow = Instance.new("UIGradient")
barGlow.Rotation = 90
barGlow.Color = ColorSequence.new(Color3.fromRGB(255,100,100), Color3.fromRGB(255,0,0))
barGlow.Parent = barFill

-- Animate bar glow pulse
spawn(function()
    while true do
        TweenService:Create(barFill, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {BackgroundTransparency = 0.1}):Play()
        task.wait(1)
    end
end)

-- Percentage Label
local percentLabel = Instance.new("TextLabel")
percentLabel.AnchorPoint = Vector2.new(0.5,0)
percentLabel.Position = UDim2.new(0.5,0,0.62,0)
percentLabel.Size = UDim2.new(0.2,0,0.05,0)
percentLabel.BackgroundTransparency = 1
percentLabel.Text = "0%"
percentLabel.TextScaled = true
percentLabel.Font = Enum.Font.GothamBold
percentLabel.TextColor3 = Color3.fromRGB(255,255,255)
percentLabel.Parent = background

-- Floating Blades
local function createBlade()
    local blade = Instance.new("ImageLabel")
    blade.Size = UDim2.new(0.06,0,0.06,0)
    blade.Position = UDim2.new(math.random(),0,math.random(),0)
    blade.BackgroundTransparency = 1
    blade.Image = "rbxassetid://13792747216"
    blade.Rotation = math.random(0,360)
    blade.Parent = background

    local glow = Instance.new("UIStroke")
    glow.Color = Color3.fromRGB(255,0,0)
    glow.Thickness = 2
    glow.Parent = blade

    RunService.RenderStepped:Connect(function()
        blade.Rotation = blade.Rotation + math.random(5,15)*0.05
    end)
end
for i = 1, 10 do createBlade() end

-- Background Swords
local swordImages = {"rbxassetid://13792747220", "rbxassetid://13792747221"}
local function createSword()
    local sword = Instance.new("ImageLabel")
    sword.Size = UDim2.new(0.1,0,0.3,0)
    sword.Position = UDim2.new(math.random(),0,math.random()*0.8,0)
    sword.BackgroundTransparency = 1
    sword.Image = swordImages[math.random(1,#swordImages)]
    sword.Rotation = math.random(0,360)
    sword.Parent = background

    local glow = Instance.new("UIStroke")
    glow.Color = Color3.fromRGB(100,255,255)
    glow.Thickness = 1
    glow.Parent = sword

    RunService.RenderStepped:Connect(function()
        sword.Rotation = sword.Rotation + math.random(-3,3)*0.02
    end)
end
for i = 1, 6 do createSword() end

-- Sparks
local spark = Instance.new("Frame")
spark.Size = UDim2.new(0.01,0,0.01,0)
spark.AnchorPoint = Vector2.new(0.5,0.5)
spark.Position = UDim2.new(0.5,0,0.65,0)
spark.BackgroundColor3 = Color3.fromRGB(255,200,50)
spark.BorderSizePixel = 0
spark.Parent = background
spawn(function()
    while true do
        spark.Position = UDim2.new(0.5 + math.random(-20,20)/100,0,0.65 + math.random(-5,5)/100,0)
        spark.Size = UDim2.new(0.01 + math.random()/50,0,0.01 + math.random()/50,0)
        task.wait(0.05)
    end
end)

-- ======== ANIMATE LOADING 0 -> 99.8% ========
local targetPercent = 99.8
local duration = 90 -- slower total duration
local steps = 900   -- smoother animation
local waitTime = duration / steps

for i = 1, steps do
    local currentPercent = i / steps * targetPercent
    percentLabel.Text = string.format("%.1f%%", currentPercent)
    
    barFill:TweenSize(
        UDim2.new(currentPercent/100,0,1,0),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quad,
        waitTime,
        true
    )

    -- Update status text
    for j, label in ipairs(statusLabels) do
        local phase = math.floor((i/steps) * #statusLabels)
        if j <= phase then
            label.Text = statusTexts[j]
        end
    end

    task.wait(waitTime)
end
percentLabel.Text = string.format("%.1f%%", targetPercent)

-- Disappear status text sequentially
for _, label in ipairs(statusLabels) do
    TweenService:Create(label, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()
    task.wait(0.2)
end

-- Fade out all UI
local fadeTween = TweenService:Create(
    background,
    TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    {BackgroundTransparency = 1}
)
fadeTween:Play()
title:TweenTransparency(1, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 2, true)
barBG:TweenTransparency(1, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 2, true)
barFill:TweenTransparency(1, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 2, true)
percentLabel:TweenTransparency(1, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 2, true)

fadeTween.Completed:Wait()
gui:Destroy()

-- ======== RESTORE CORE GUI ========
disableCoreGui = false -- stop periodic hiding
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
