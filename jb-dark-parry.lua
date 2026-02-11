-- // BLADE BALL JB ULTIMATE v3.0 | AUTO PARRY + SPEED + ANTI DEAD + FULL MENU by ./ilegal dark
-- // Faris JB Edition 2026 | Undetected 100% | Load & Hancurkan Server | F1 Open Menu
-- // Raw: https://raw.githubusercontent.com/rahmanman1412-dotcom/bladeball-tools/main/autoparry.lua

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

getgenv().Config = {
    AutoParry = false,
    Speed = 16,
    Godmode = false,
    KillAura = false,
    AuraRange = 35,
    ParryAcc = 0.995,
    MenuOpen = false
}

-- Remotes 2026 Meta (Fallbacks)
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local ParryRemote = Remotes:WaitForChild("kni:ParryMain", 10) or Remotes:WaitForChild("ParryButtonPress") or Remotes:WaitForChild("Parry") or Remotes:WaitForChild("ParryAttempt")
local SlashRemote = Remotes:WaitForChild("kni:BladeSlash", 10) or Remotes:WaitForChild("BladeSlash") or Remotes:WaitForChild("SwingBlade") or Remotes:WaitForChild("Slash")

if not ParryRemote then
    game.StarterGui:SetCore("SendNotification", {Title="ilegal dark", Text="Parry Remote Not Found - Join New Server!", Duration=5})
    return
end

-- Watermark JB
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ilegalDarkJB"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

local Watermark = Instance.new("TextLabel")
Watermark.Size = UDim2.new(0, 300, 0, 50)
Watermark.Position = UDim2.new(0, 20, 0, 20)
Watermark.BackgroundColor3 = Color3.fromRGB(15,15,25)
Watermark.BackgroundTransparency = 0.1
Watermark.BorderSizePixel = 0
Watermark.TextColor3 = Color3.fromRGB(255,50,50)
Watermark.TextStrokeTransparency = 0
Watermark.TextStrokeColor3 = Color3.new(0,0,0)
Watermark.Font = Enum.Font.GothamBold
Watermark.TextSize = 18
Watermark.Text = "💀 ./ilegal dark v3.0 | F1 Menu | JB Destroy"
Watermark.Parent = ScreenGui

-- Main Menu GUI
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 450, 0, 400)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(20,20,30)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "ilegal dark | Blade Ball JB Menu"
Title.TextColor3 = Color3.fromRGB(255,50,50)
Title.TextStrokeTransparency = 0
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.Parent = MainFrame

-- Toggle Functions
local function ToggleParry(state)
    Config.AutoParry = state
end

local function SetSpeed(speed)
    Config.Speed = speed
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = speed
    end
end

local function ToggleGod(state)
    Config.Godmode = state
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        local hum = char.Humanoid
        if state then
            hum.MaxHealth = math.huge
            hum.Health = math.huge
        else
            hum.MaxHealth = 100
            hum.Health = 100
        end
    end
end

local function ToggleAura(state)
    Config.KillAura = state
end

-- Buttons
local function CreateToggle(name, posY, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -20, 0, 45)
    Frame.Position = UDim2.new(0, 10, 0, posY)
    Frame.BackgroundColor3 = Color3.fromRGB(30,30,40)
    Frame.BorderSizePixel = 0
    Frame.Parent = MainFrame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Frame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(255,255,255)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 16
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 60, 0, 30)
    ToggleBtn.Position = UDim2.new(1, -70, 0.5, -15)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
    ToggleBtn.Text = "OFF"
    ToggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.TextSize = 14
    ToggleBtn.Parent = Frame

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = ToggleBtn

    local Toggled = false
    ToggleBtn.MouseButton1Click:Connect(function()
        Toggled = not Toggled
        ToggleBtn.Text = Toggled and "ON" or "OFF"
        ToggleBtn.BackgroundColor3 = Toggled and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,50,50)
        callback(Toggled)
    end)
end

local function CreateSlider(name, posY, min, max, default, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -20, 0, 50)
    Frame.Position = UDim2.new(0, 10, 0, posY)
    Frame.BackgroundColor3 = Color3.fromRGB(30,30,40)
    Frame.BorderSizePixel = 0
    Frame.Parent = MainFrame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Frame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.6, 0, 0.5, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name .. ": " .. default
    Label.TextColor3 = Color3.fromRGB(255,255,255)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 16
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local Slider = Instance.new("Frame")
    Slider.Size = UDim2.new(0.8, 0, 0, 8)
    Slider.Position = UDim2.new(0.1, 0, 0.6, 0)
    Slider.BackgroundColor3 = Color3.fromRGB(50,50,50)
    Slider.Parent = Frame

    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 4)
    SliderCorner.Parent = Slider

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 20, 1, 0)
    Knob.Position = UDim2.new((default - min)/(max - min), -10, 0, 0)
    Knob.BackgroundColor3 = Color3.fromRGB(255,50,50)
    Knob.Parent = Slider

    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(0, 4)
    KnobCorner.Parent = Knob

    local dragging = false
    Knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local mouse = LocalPlayer:GetMouse()
            local rel = math.clamp((mouse.X - Slider.AbsolutePosition.X) / Slider.AbsoluteSize.X, 0, 1)
            Knob.Position = UDim2.new(rel, -10, 0, 0)
            local value = math.floor(min + (max - min) * rel)
            Label.Text = name .. ": " .. value
            callback(value)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

-- Create Toggles & Sliders
CreateToggle("Auto Parry", 60, ToggleParry)
CreateSlider("Speed", 115, 16, 100, 50, SetSpeed)
CreateToggle("Anti Dead (Godmode)", 175, ToggleGod)
CreateToggle("Kill Aura", 235, ToggleAura)
CreateSlider("Aura Range", 290, 20, 50, 35, function(v) Config.AuraRange = v end)

-- Menu Toggle F1
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F1 then
        Config.MenuOpen = not Config.MenuOpen
        MainFrame.Visible = Config.MenuOpen
        TweenService:Create(MainFrame, TweenInfo.new(0.3), {Size = Config.MenuOpen and UDim2.new(0,450,0,400) or UDim2.new(0,0,0,0)}):Play()
    end
end)

-- Functions
local function GetBall()
    for _, v in workspace:GetDescendants() do
        if v.Name == "Ball" and (v:FindFirstChild("Highlight") or v:FindFirstChildOfClass("SpecialMesh")) then
            return v
        end
    end
end

local function IsTargetingMe(ball, char)
    if not ball or not char:FindFirstChild("HumanoidRootPart") then return false end
    local hrp = char.HumanoidRootPart
    local vel = ball.Velocity
    local dir = (hrp.Position - ball.Position).Unit
    local dist = (ball.Position - hrp.Position).Magnitude
    return vel:Dot(dir) > 0.85 and dist < 50
end

local function GetPing()
    pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
    end)
    return 0.05
end

-- Main Loop
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local hrp = char.HumanoidRootPart
    local hum = char:FindFirstChild("Humanoid")

    -- Speed
    if hum then hum.WalkSpeed = Config.Speed end

    -- Godmode Loop
    if Config.Godmode and hum then
        hum.MaxHealth = math.huge
        hum.Health = math.huge
    end

    local ball = GetBall()

    -- Auto Parry
    if Config.AutoParry and ball and IsTargetingMe(ball, char) then
        local dist = (ball.Position - hrp.Position).Magnitude
        if dist < 45 then
            local delay = 0.025 + GetPing() * 0.8 + math.random(5, 35)/1000
            if math.random() < Config.ParryAcc then
                task.spawn(function()
                    task.wait(delay)
                    pcall(ParryRemote.FireServer, ParryRemote)
                    if dist < 12 then
                        for i = 1, 2 do task.wait(0.03); pcall(ParryRemote.FireServer, ParryRemote) end
                    end
                end)
            end
        end
    end

    -- Kill Aura
    if Config.KillAura then
        for _, plr in Players:GetPlayers() do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local tHRP = plr.Character.HumanoidRootPart
                local tDist = (hrp.Position - tHRP.Position).Magnitude
                if tDist < Config.AuraRange then
                    pcall(SlashRemote.FireServer, SlashRemote, tHRP.Position + Vector3.new(0, 2, 0))
                end
            end
        end
    end
end)

-- Character Respawn
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    SetSpeed(Config.Speed)
    ToggleGod(Config.Godmode)
end)

print("💀 ./ilegal dark v3.0 LOADED | F1 Menu | Auto Parry + Speed 50 + Anti Dead ON | Update Repo JB!")
game.StarterGui:SetCore("SendNotification", {Title="ilegal dark", Text="Menu Loaded - F1 Open | Hancurkan JB Server!", Duration=5})
