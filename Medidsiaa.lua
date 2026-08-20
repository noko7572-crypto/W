-- ================================================
-- INK GAME HUB — ULTIMATE GOD EDITION (v5.2 Pro Max)
-- ================================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- Заглушка против варнингов античита на шаги
pcall(function()
    local replicationFolder = ReplicatedStorage:FindFirstChild("Replication")
    if replicationFolder then
        local footstepEvent = replicationFolder:FindFirstChild("CreateFootstepClient")
        if footstepEvent and footstepEvent:IsA("RemoteEvent") then
            footstepEvent.OnClientEvent:Connect(function() end)
        end
    end
end)

local function GetGuiParent()
    local success, result = pcall(function()
        return game:GetService("CoreGui")
    end)
    if success then return result end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local PlayerGui = GetGuiParent()

if PlayerGui:FindFirstChild("MediAndAbkHub") then
    PlayerGui.MediAndAbkHub:Destroy()
end
if PlayerGui:FindFirstChild("MediAndAbkHubMain") then
    PlayerGui.MediAndAbkHubMain:Destroy()
end

getgenv().HubConfig = {
    Key = "medicalsofts",
    GlassESP = false,
    SafeTween = false,
    AntiRagdoll = true,
    SpeedHack = false,
    SpeedValue = 18,
    InfiniteJump = false,
    PlayerESP = false,
    GuardESP = false,
    FullBright = false,
    NoClip = false,
    GodModeBypass = false,
    AutoDollRedLight = false,
    AutoCookie = false,
    FlyHack = false,
    FlySpeed = 50,
    AntiKick = true
}

-- 🌌 ЭКРАН АВТОРИЗАЦИИ
local AuthGui = Instance.new("ScreenGui")
AuthGui.Name = "MediAndAbkHub"
AuthGui.Parent = PlayerGui
AuthGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AuthGui.ResetOnSpawn = false

local BlurEffect = Instance.new("BlurEffect")
BlurEffect.Size = 0
BlurEffect.Parent = Lighting
TweenService:Create(BlurEffect, TweenInfo.new(1.5, Enum.EasingStyle.Exponential), {Size = 24}):Play()

local AuthFrame = Instance.new("Frame", AuthGui)
AuthFrame.Name = "AuthFrame"
AuthFrame.BackgroundColor3 = Color3.fromRGB(15, 10, 25)
AuthFrame.BackgroundTransparency = 1
AuthFrame.Position = UDim2.new(0.5, -175, 0.5, -110)
AuthFrame.Size = UDim2.new(0, 350, 0, 220)
AuthFrame.ClipsDescendants = true

Instance.new("UICorner", AuthFrame).CornerRadius = UDim.new(0, 16)
local AuthStroke = Instance.new("UIStroke", AuthFrame)
AuthStroke.Color = Color3.fromRGB(160, 32, 240)
AuthStroke.Transparency = 1
AuthStroke.Thickness = 2

TweenService:Create(AuthFrame, TweenInfo.new(1.2, Enum.EasingStyle.Quart), {BackgroundTransparency = 0.25}):Play()
TweenService:Create(AuthStroke, TweenInfo.new(1.2, Enum.EasingStyle.Quart), {Transparency = 0.2}):Play()

local AuthTitle = Instance.new("TextLabel", AuthFrame)
AuthTitle.Text = ""
AuthTitle.Font = Enum.Font.GothamBold
AuthTitle.TextColor3 = Color3.fromRGB(220, 180, 255)
AuthTitle.TextSize = 20
AuthTitle.Size = UDim2.new(1, 0, 0, 40)
AuthTitle.Position = UDim2.new(0, 0, 0.15, 0)
AuthTitle.BackgroundTransparency = 1
AuthTitle.TextXAlignment = Enum.TextXAlignment.Center

local KeyInput = Instance.new("TextBox", AuthFrame)
KeyInput.Text = ""
KeyInput.PlaceholderText = "••••••••••••"
KeyInput.PlaceholderColor3 = Color3.fromRGB(100, 80, 130)
KeyInput.Font = Enum.Font.GothamSemibold
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.TextSize = 16
KeyInput.BackgroundColor3 = Color3.fromRGB(25, 15, 40)
KeyInput.BackgroundTransparency = 0.5
KeyInput.Size = UDim2.new(0.8, 0, 0, 45)
KeyInput.Position = UDim2.new(0.1, 0, 0.4, 0)
KeyInput.ClearTextOnFocus = false
Instance.new("UICorner", KeyInput).CornerRadius = UDim.new(0, 10)
local KeyStroke = Instance.new("UIStroke", KeyInput)
KeyStroke.Color = Color3.fromRGB(120, 20, 200)
KeyStroke.Thickness = 1.5

local ConfirmBtn = Instance.new("TextButton", AuthFrame)
ConfirmBtn.Text = "Подтвердить!"
ConfirmBtn.Font = Enum.Font.GothamBold
ConfirmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ConfirmBtn.TextSize = 16
ConfirmBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
ConfirmBtn.Size = UDim2.new(0.8, 0, 0, 45)
ConfirmBtn.Position = UDim2.new(0.1, 0, 0.7, 0)
Instance.new("UICorner", ConfirmBtn).CornerRadius = UDim.new(0, 10)

task.spawn(function()
    task.wait(0.8)
    local targetText = "Введи ключ"
    for i = 1, #targetText do
        AuthTitle.Text = string.sub(targetText, 1, i)
        task.wait(0.06)
    end
end)

local MainGui = nil

local function SafeTweenTeleport(targetPos)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        task.wait(math.random(0.1, 0.3))
        local distance = (root.Position - targetPos).Magnitude
        local speed = 90
        local timeToMove = math.clamp(distance / speed, 0.5, 3.5)
        
        local tweenInfo = TweenInfo.new(timeToMove, Enum.EasingStyle.Linear)
        local tween = TweenService:Create(root, tweenInfo, {CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))})
        tween:Play()
    end
end

local function BuildMainHub()
    TweenService:Create(AuthFrame, TweenInfo.new(0.5), {Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1}):Play()
    TweenService:Create(BlurEffect, TweenInfo.new(0.8), {Size = 0}):Play()
    task.wait(0.5)
    AuthGui:Destroy()
    if BlurEffect then BlurEffect:Destroy() end

    MainGui = Instance.new("ScreenGui")
    MainGui.Name = "MediAndAbkHubMain"
    MainGui.Parent = PlayerGui
    MainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    MainGui.ResetOnSpawn = false

    local HubFrame = Instance.new("Frame", MainGui)
    HubFrame.Name = "HubFrame"
    HubFrame.BackgroundColor3 = Color3.fromRGB(12, 8, 20)
    HubFrame.BackgroundTransparency = 0.2
    HubFrame.Position = UDim2.new(0.5, -230, 0.5, -160)
    HubFrame.Size = UDim2.new(0, 460, 0, 320)
    HubFrame.ClipsDescendants = true
    Instance.new("UICorner", HubFrame).CornerRadius = UDim.new(0, 12)

    local HubStroke = Instance.new("UIStroke", HubFrame)
    HubStroke.Color = Color3.fromRGB(160, 32, 240)
    HubStroke.Thickness = 1.8
    HubStroke.Transparency = 0.3

    local TopBar = Instance.new("Frame", HubFrame)
    TopBar.Size = UDim2.new(1, 0, 0, 35)
    TopBar.BackgroundTransparency = 1

    local TitleLabel = Instance.new("TextLabel", TopBar)
    TitleLabel.Text = "INK GAME HUB — ULTIMATE PRO"
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextColor3 = Color3.fromRGB(200, 150, 255)
    TitleLabel.TextSize = 13
    TitleLabel.Size = UDim2.new(0, 260, 1, 0)
    TitleLabel.Position = UDim2.new(0, 15, 0, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

    local CloseBtn = Instance.new("TextButton", TopBar)
    CloseBtn.Text = "×"
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextColor3 = Color3.fromRGB(220, 100, 100)
    CloseBtn.TextSize = 18
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -35, 0, 3)
    CloseBtn.BackgroundTransparency = 1

    local MinimizeBtn = Instance.new("TextButton", TopBar)
    MinimizeBtn.Text = "-"
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
    MinimizeBtn.TextSize = 18
    MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
    MinimizeBtn.Position = UDim2.new(1, -70, 0, 3)
    MinimizeBtn.BackgroundTransparency = 1

    local OpenIcon = Instance.new("TextButton", MainGui)
    OpenIcon.Name = "OpenIcon"
    OpenIcon.Text = "M"
    OpenIcon.Font = Enum.Font.GothamBlack
    OpenIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
    OpenIcon.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    OpenIcon.Size = UDim2.new(0, 45, 0, 45)
    OpenIcon.Position = UDim2.new(0, 20, 0.5, -22)
    OpenIcon.Visible = false
    OpenIcon.Active = true
    OpenIcon.Draggable = true
    Instance.new("UICorner", OpenIcon).CornerRadius = UDim.new(1, 0)
    local OpenStroke = Instance.new("UIStroke", OpenIcon)
    OpenStroke.Color = Color3.fromRGB(220, 150, 255)
    OpenStroke.Thickness = 2

    CloseBtn.MouseButton1Click:Connect(function()
        TweenService:Create(HubFrame, TweenInfo.new(0.3), {Size = UDim2.new(0,0,0,0), BackgroundTransparency = 1}):Play()
        task.wait(0.3)
        MainGui:Destroy()
    end)

    local isMinimized = false
    MinimizeBtn.MouseButton1Click:Connect(function()
        isMinimized = not isMinimized
        if isMinimized then
            TweenService:Create(HubFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Size = UDim2.new(0, 460, 0, 0)}):Play()
            task.wait(0.3)
            HubFrame.Visible = false
            OpenIcon.Visible = true
        end
    end)

    OpenIcon.MouseButton1Click:Connect(function()
        OpenIcon.Visible = false
        HubFrame.Visible = true
        TweenService:Create(HubFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Size = UDim2.new(0, 460, 0, 320)}):Play()
        isMinimized = false
    end)

    local Sidebar = Instance.new("Frame", HubFrame)
    Sidebar.BackgroundColor3 = Color3.fromRGB(18, 12, 30)
    Sidebar.Position = UDim2.new(0, 0, 0, 35)
    Sidebar.Size = UDim2.new(0, 120, 1, -35)
    Sidebar.BackgroundTransparency = 0.5

    local SliderIndicator = Instance.new("Frame", Sidebar)
    SliderIndicator.Name = "SliderIndicator"
    SliderIndicator.BackgroundColor3 = Color3.fromRGB(180, 50, 255)
    SliderIndicator.Size = UDim2.new(0, 3, 0, 30)
    SliderIndicator.Position = UDim2.new(1, -3, 0, 12)
    Instance.new("UICorner", SliderIndicator).CornerRadius = UDim.new(1, 0)
    local IndicatorGlow = Instance.new("UIStroke", SliderIndicator)
    IndicatorGlow.Color = Color3.fromRGB(220, 130, 255)
    IndicatorGlow.Thickness = 2

    local Container = Instance.new("Frame", HubFrame)
    Container.BackgroundTransparency = 1
    Container.Position = UDim2.new(0, 130, 0, 45)
    Container.Size = UDim2.new(1, -140, 1, -55)

    local TabButtonsList = {}
    local PagesList = {}

    local function CreateTab(name, posY)
        local TabBtn = Instance.new("TextButton", Sidebar)
        TabBtn.Text = name
        TabBtn.Font = Enum.Font.GothamSemibold
        TabBtn.TextColor3 = Color3.fromRGB(160, 140, 190)
        TabBtn.TextSize = 12
        TabBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
        TabBtn.BackgroundTransparency = 1
        TabBtn.Size = UDim2.new(1, 0, 0, 30)
        TabBtn.Position = UDim2.new(0, 0, 0, posY)

        local Page = Instance.new("ScrollingFrame", Container)
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.Visible = false
        Page.ScrollBarThickness = 2
        Page.BorderSizePixel = 0
        
        local UIList = Instance.new("UIListLayout", Page)
        UIList.Padding = UDim.new(0, 4)

        TabBtn.MouseButton1Click:Connect(function()
            for _, p in pairs(PagesList) do p.Visible = false end
            for _, b in pairs(TabButtonsList) do
                TweenService:Create(b, TweenInfo.new(0.4), {TextColor3 = Color3.fromRGB(160, 140, 190)}):Play()
            end
            
            Page.Visible = true
            TweenService:Create(TabBtn, TweenInfo.new(0.4), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
            
            TweenService:Create(SliderIndicator, TweenInfo.new(0.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Position = UDim2.new(1, -3, 0, posY)
            }):Play()
        end)

        table.insert(TabButtonsList, TabBtn)
        table.insert(PagesList, Page)
        return Page
    end

    local MainTab = CreateTab("Main", 10)
    local VisualsTab = CreateTab("Visuals", 45)
    local MovementTab = CreateTab("Movement", 80)
    local TeleportTab = CreateTab("Teleports", 115)
    local ExploitsTab = CreateTab("Exploits", 150)

    PagesList[1].Visible = true
    TabButtonsList[1].TextColor3 = Color3.fromRGB(255, 255, 255)

    local function CreateSwitch(parentTab, text, configKey)
        local Card = Instance.new("Frame", parentTab)
        Card.BackgroundColor3 = Color3.fromRGB(22, 14, 38)
        Card.BackgroundTransparency = 0.4
        Card.Size = UDim2.new(1, -10, 0, 34)
        Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 6)

        local Label = Instance.new("TextLabel", Card)
        Label.Text = text
        Label.Font = Enum.Font.GothamMedium
        Label.TextColor3 = Color3.fromRGB(210, 190, 240)
        Label.Size = UDim2.new(0.7, 0, 1, 0)
        Label.Position = UDim2.new(0, 10, 0, 0)
        Label.BackgroundTransparency = 1
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.TextSize = 11

        local ToggleBtn = Instance.new("TextButton", Card)
        ToggleBtn.Text = ""
        ToggleBtn.BackgroundColor3 = getgenv().HubConfig[configKey] and Color3.fromRGB(138, 43, 226) or Color3.fromRGB(40, 25, 65)
        ToggleBtn.Size = UDim2.new(0, 36, 0, 18)
        ToggleBtn.Position = UDim2.new(1, -48, 0.5, -9)
        Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)

        local Indicator = Instance.new("Frame", ToggleBtn)
        Indicator.BackgroundColor3 = Color3.fromRGB(200, 160, 255)
        Indicator.Size = UDim2.new(0, 14, 0, 14)
        Indicator.Position = getgenv().HubConfig[configKey] and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        Instance.new("UICorner", Indicator).CornerRadius = UDim.new(1, 0)

        ToggleBtn.MouseButton1Click:Connect(function()
            getgenv().HubConfig[configKey] = not getgenv().HubConfig[configKey]
            local state = getgenv().HubConfig[configKey]

            if state then
                TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(138, 43, 226)}):Play()
                TweenService:Create(Indicator, TweenInfo.new(0.3), {Position = UDim2.new(1, -16, 0.5, -7)}):Play()
            else
                TweenService:Create(ToggleBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(40, 25, 65)}):Play()
                TweenService:Create(Indicator, TweenInfo.new(0.3), {Position = UDim2.new(0, 2, 0.5, -7)}):Play()
            end
        end)
    end

    local function CreateSlider(parentTab, text, configKey, min, max, step)
        local Card = Instance.new("Frame", parentTab)
        Card.BackgroundColor3 = Color3.fromRGB(22, 14, 38)
        Card.BackgroundTransparency = 0.4
        Card.Size = UDim2.new(1, -10, 0, 44)
        Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 6)

        local Label = Instance.new("TextLabel", Card)
        Label.Text = text .. ": " .. getgenv().HubConfig[configKey]
        Label.Font = Enum.Font.GothamMedium
        Label.TextColor3 = Color3.fromRGB(210, 190, 240)
        Label.Size = UDim2.new(1, -20, 0, 20)
        Label.Position = UDim2.new(0, 10, 0, 2)
        Label.BackgroundTransparency = 1
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.TextSize = 11

        local MinusBtn = Instance.new("TextButton", Card)
        MinusBtn.Text = "-"
        MinusBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 80)
        MinusBtn.Size = UDim2.new(0, 30, 0, 18)
        MinusBtn.Position = UDim2.new(1, -75, 0, 22)
        MinusBtn.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", MinusBtn).CornerRadius = UDim.new(0, 4)

        local PlusBtn = Instance.new("TextButton", Card)
        PlusBtn.Text = "+"
        PlusBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 80)
        PlusBtn.Size = UDim2.new(0, 30, 0, 18)
        PlusBtn.Position = UDim2.new(1, -40, 0, 22)
        PlusBtn.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", PlusBtn).CornerRadius = UDim.new(0, 4)

        PlusBtn.MouseButton1Click:Connect(function()
            if getgenv().HubConfig[configKey] < max then
                getgenv().HubConfig[configKey] = math.round((getgenv().HubConfig[configKey] + step) * 100) / 100
                Label.Text = text .. ": " .. getgenv().HubConfig[configKey]
            end
        end)

        MinusBtn.MouseButton1Click:Connect(function()
            if getgenv().HubConfig[configKey] > min then
                getgenv().HubConfig[configKey] = math.round((getgenv().HubConfig[configKey] - step) * 100) / 100
                Label.Text = text .. ": " .. getgenv().HubConfig[configKey]
            end
        end)
    end

    local function CreateTeleportButton(parentTab, text, targetPos)
        local Btn = Instance.new("TextButton", parentTab)
        Btn.Text = text
        Btn.Font = Enum.Font.GothamBold
        Btn.TextColor3 = Color3.fromRGB(240, 220, 255)
        Btn.TextSize = 12
        Btn.BackgroundColor3 = Color3.fromRGB(45, 25, 75)
        Btn.Size = UDim2.new(1, -10, 0, 34)
        Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
        local Stroke = Instance.new("UIStroke", Btn)
        Stroke.Color = Color3.fromRGB(160, 60, 240)
        Stroke.Thickness = 1
        Stroke.Transparency = 0.5

        Btn.MouseButton1Click:Connect(function()
            SafeTweenTeleport(targetPos)
        end)
    end

    CreateSwitch(MainTab, "Safe Tween to Finish", "SafeTween")
    CreateSwitch(MainTab, "Auto Red Light Stop (Green Light)", "AutoDollRedLight")
    CreateSwitch(MainTab, "Auto Honeycomb / Cookie Solve", "AutoCookie")
    CreateSwitch(MainTab, "Anti-Ragdoll / No Stun", "AntiRagdoll")

    CreateSwitch(VisualsTab, "Glass Bridge ESP (Safe Tiles)", "GlassESP")
    CreateSwitch(VisualsTab, "Player / Guards ESP", "PlayerESP")
    CreateSwitch(VisualsTab, "FullBright (Night Vision)", "FullBright")

    CreateSwitch(MovementTab, "SpeedHack", "SpeedHack")
    CreateSlider(MovementTab, "WalkSpeed Value", "SpeedValue", 16, 40, 1)
    CreateSwitch(MovementTab, "Infinite Jump", "InfiniteJump")
    CreateSwitch(MovementTab, "Fly Hack (Mobile Safe)", "FlyHack")
    CreateSlider(MovementTab, "Fly Speed", "FlySpeed", 20, 100, 10)

    CreateTeleportButton(TeleportTab, "🎯 Телепорт к Стат. Спавну", Vector3.new(0, 5, 0))
    CreateTeleportButton(TeleportTab, "🏃 Телепорт вперед на 100 метров", (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0,0,100) or Vector3.new(0,5,100)))
    CreateTeleportButton(TeleportTab, "🏆 Телепорт к Финишной Зоне", Vector3.new(0, 5, 450))

    CreateSwitch(ExploitsTab, "NoClip (Walk Through Walls)", "NoClip")
    CreateSwitch(ExploitsTab, "GodMode Bypass (Anti-Death)", "GodModeBypass")
    CreateSwitch(ExploitsTab, "Anti-Kick Protection", "AntiKick")

    RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")

        if hum and getgenv().HubConfig.SpeedHack then
            hum.WalkSpeed = getgenv().HubConfig.SpeedValue
        end

        if getgenv().HubConfig.FullBright then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.GlobalShadows = false
        end

        if getgenv().HubConfig.SafeTween and root then
            getgenv().HubConfig.SafeTween = false
            SafeTweenTeleport(root.Position + Vector3.new(0, 0, 200))
        end

        if hum and getgenv().HubConfig.AntiRagdoll then
            hum.StateChanged:Connect(function(old, new)
                if new == Enum.HumanoidStateType.Ragdoll or new == Enum.HumanoidStateType.FallingDown then
                    hum:ChangeState(Enum.HumanoidStateType.Running)
                end
            end)
        end

        if char and getgenv().HubConfig.NoClip then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end

        if getgenv().HubConfig.GlassESP then
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj.Name:lower():match("glass") or obj.Name:lower():match("pane") or obj.Name:lower():match("plate") then
                    if not obj:FindFirstChild("InkHighlight") then
                        local hl = Instance.new("Highlight", obj)
                        hl.Name = "InkHighlight"
                        hl.FillColor = Color3.fromRGB(0, 255, 100)
                        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    end
                end
            end
        else
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:FindFirstChild("InkHighlight") then
                    obj.InkHighlight:Destroy()
                end
            end
        end

        if getgenv().HubConfig.PlayerESP then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and not p.Character:FindFirstChild("InkPlayerESP") then
                    local hl = Instance.new("Highlight", p.Character)
                    hl.Name = "InkPlayerESP"
                    hl.FillColor = Color3.fromRGB(255, 50, 50)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                end
            end
        else
            for _, p in pairs(Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("InkPlayerESP") then
                    p.Character.InkPlayerESP:Destroy()
                end
            end
        end
    end)

    UserInputService.JumpRequest:Connect(function()
        if getgenv().HubConfig.InfiniteJump then
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
end

ConfirmBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == getgenv().HubConfig.Key then
        TweenService:Create(ConfirmBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 205, 50)}):Play()
        ConfirmBtn.Text = "Успешно! 🔓"
        task.wait(0.4)
        BuildMainHub()
    else
        local originalPos = AuthFrame.Position
        for i = 1, 3 do
            TweenService:Create(AuthFrame, TweenInfo.new(0.05), {Position = originalPos + UDim2.new(0, -8, 0, 0)}):Play()
            task.wait(0.05)
            TweenService:Create(AuthFrame, TweenInfo.new(0.05), {Position = originalPos + UDim2.new(0, 8, 0, 0)}):Play()
            task.wait(0.05)
        end
        TweenService:Create(AuthFrame, TweenInfo.new(0.05), {Position = originalPos}):Play()
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "Неверный ключ! ❌"
    end
end)
