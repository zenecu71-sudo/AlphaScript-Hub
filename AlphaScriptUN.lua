-- ============================================================
-- ⚡ ALPHA CYBER GOD v11 + ВАТЕРМАРКА РЫБКА AlphaScript ⚡
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local LP = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")

-- ========== НАСТРОЙКИ ==========
local Settings = {
    Aimbot = {
        Enabled = true,
        Key = Enum.KeyCode.F,
        TeamCheck = true
    },
    ESP = {
        Enabled = true,
        Box = true,
        Name = true,
        Health = true,
        Distance = true,
        Tracer = true,
        HeadDot = true,
        Glow = true
    }
}

-- ========== GUI - КИБЕРПАНК СТИЛЬ ==========
local GUI = Instance.new("ScreenGui")
GUI.Parent = CoreGui
GUI.Name = "CyberGod"
GUI.ResetOnSpawn = false

-- БЛЮР ЭФФЕКТ (ДЛЯ КРАСОТЫ)
local Blur = Instance.new("BlurEffect")
Blur.Parent = Lighting
Blur.Size = 0
Blur.Enabled = true

-- ОСНОВНОЕ ОКНО
local Main = Instance.new("Frame")
Main.Parent = GUI
Main.Size = UDim2.new(0, 320, 0, 420)
Main.Position = UDim2.new(0.5, -160, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(6, 6, 20)
Main.BackgroundTransparency = 0.05
Main.BorderSizePixel = 3
Main.BorderColor3 = Color3.fromRGB(0, 200, 255)
Main.Active = true
Main.Draggable = true
Main.ClipsDescendants = true

-- АНИМАЦИЯ ПОЯВЛЕНИЯ
Main.BackgroundTransparency = 1
Main.BorderColor3 = Color3.fromRGB(0, 0, 0)
TweenService:Create(Main, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
    BackgroundTransparency = 0.05,
    BorderColor3 = Color3.fromRGB(0, 200, 255)
}):Play()

-- НЕОНОВАЯ РАМКА (ПУЛЬСАЦИЯ)
local GlowBorder = Instance.new("Frame")
GlowBorder.Parent = Main
GlowBorder.Size = UDim2.new(1, 0, 1, 0)
GlowBorder.BackgroundTransparency = 1
GlowBorder.BorderSizePixel = 3
GlowBorder.BorderColor3 = Color3.fromRGB(0, 200, 255)
GlowBorder.ZIndex = 0

TweenService:Create(GlowBorder, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    BorderColor3 = Color3.fromRGB(200, 50, 255)
}):Play()

-- ШАПКА С ГРАДИЕНТОМ
local Header = Instance.new("Frame")
Header.Parent = Main
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(0, 10, 35)
Header.BorderSizePixel = 0

local HeaderGrad = Instance.new("UIGradient")
HeaderGrad.Parent = Header
HeaderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 100, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 0, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 100, 255))
})

local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "⚡ CYBER GOD v11 ⚡"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.TextStrokeTransparency = 0.3

-- СТАТУС (МИГАЕТ)
local Status = Instance.new("TextLabel")
Status.Parent = Header
Status.Size = UDim2.new(0.4, 0, 0.3, 0)
Status.Position = UDim2.new(0.02, 0, 0.6, 0)
Status.BackgroundTransparency = 1
Status.Text = "🟢 ONLINE"
Status.TextColor3 = Color3.fromRGB(0, 255, 100)
Status.TextScaled = true
Status.Font = Enum.Font.GothamMedium
Status.TextXAlignment = Enum.TextXAlignment.Left

TweenService:Create(Status, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    TextColor3 = Color3.fromRGB(100, 255, 100)
}):Play()

-- КНОПКА ЗАКРЫТИЯ
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -42, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255,255,255)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.MouseButton1Click:Connect(function()
    GUI:Destroy()
    Blur.Enabled = false
    WatermarkGUI:Destroy()
end)

-- СКРОЛЛИНГ
local Scroll = Instance.new("ScrollingFrame")
Scroll.Parent = Main
Scroll.Size = UDim2.new(1, 0, 1, -55)
Scroll.Position = UDim2.new(0, 0, 0, 55)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 5
Scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)

-- ФУНКЦИЯ СОЗДАНИЯ КРАСИВОГО ТОГГЛА
local function CreateToggle(parent, y, text, default, callback)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(0.92, 0, 0, 42)
    frame.Position = UDim2.new(0.04, 0, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(14, 14, 35)
    frame.BackgroundTransparency = 0.2
    frame.BorderSizePixel = 1
    frame.BorderColor3 = Color3.fromRGB(30, 30, 70)
    
    frame.MouseEnter:Connect(function()
        TweenService:Create(frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            BorderColor3 = Color3.fromRGB(0, 200, 255)
        }):Play()
    end)
    frame.MouseLeave:Connect(function()
        TweenService:Create(frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            BorderColor3 = Color3.fromRGB(30, 30, 70)
        }):Play()
    end)
    
    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(0.55, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(200, 200, 240)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextScaled = true
    label.Font = Enum.Font.GothamMedium
    
    local btn = Instance.new("TextButton")
    btn.Parent = frame
    btn.Size = UDim2.new(0.2, 0, 0.7, 0)
    btn.Position = UDim2.new(0.76, 0, 0.15, 0)
    btn.BackgroundColor3 = default and Color3.fromRGB(0, 200, 80) or Color3.fromRGB(200, 30, 30)
    btn.BorderSizePixel = 1
    btn.BorderColor3 = default and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    
    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = state and "ON" or "OFF"
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 80) or Color3.fromRGB(200, 30, 30)
        btn.BorderColor3 = state and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 50, 50)
        if callback then callback(state) end
    end)
end

-- СОЗДАЁМ ВСЕ ТОГГЛЫ
CreateToggle(Scroll, 5, "AIMLOCK", true, function(s) Settings.Aimbot.Enabled = s end)
CreateToggle(Scroll, 52, "ESP", true, function(s) Settings.ESP.Enabled = s end)
CreateToggle(Scroll, 99, "Team Check", true, function(s) Settings.Aimbot.TeamCheck = s end)
CreateToggle(Scroll, 146, "GLOW ЭФФЕКТ", true, function(s) Settings.ESP.Glow = s end)

-- ИНФО БЛОК
local InfoFrame = Instance.new("Frame")
InfoFrame.Parent = Scroll
InfoFrame.Size = UDim2.new(0.92, 0, 0, 80)
InfoFrame.Position = UDim2.new(0.04, 0, 0, 200)
InfoFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 35)
InfoFrame.BackgroundTransparency = 0.2
InfoFrame.BorderSizePixel = 1
InfoFrame.BorderColor3 = Color3.fromRGB(0, 200, 255)

local InfoText = Instance.new("TextLabel")
InfoText.Parent = InfoFrame
InfoText.Size = UDim2.new(1, 0, 1, 0)
InfoText.BackgroundTransparency = 1
InfoText.Text = "📌 F - AIMLOCK\n💠 GLOW ЭФФЕКТЫ\n🎯 АВТОМАТИЧЕСКИЙ ESP\n🐟 AlphaScript Watermark"
InfoText.TextColor3 = Color3.fromRGB(150, 150, 200)
InfoText.TextScaled = true
InfoText.Font = Enum.Font.GothamMedium
InfoText.TextYAlignment = Enum.TextYAlignment.Top
InfoText.TextXAlignment = Enum.TextXAlignment.Left

-- ========== ВАТЕРМАРКА РЫБКА AlphaScript (ПО ВСЕМУ ЭКРАНУ) ==========
local WatermarkGUI = Instance.new("ScreenGui")
WatermarkGUI.Parent = CoreGui
WatermarkGUI.Name = "AlphaScriptWatermark"
WatermarkGUI.ResetOnSpawn = false
WatermarkGUI.IgnoreGuiInset = true

local Fish = Instance.new("Frame")
Fish.Parent = WatermarkGUI
Fish.Size = UDim2.new(0, 200, 0, 70)
Fish.Position = UDim2.new(0, 50, 0.05, 0)
Fish.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Fish.BackgroundTransparency = 1
Fish.BorderSizePixel = 0

-- РЫБКА (БОЛЬШАЯ)
local FishIcon = Instance.new("TextLabel")
FishIcon.Parent = Fish
FishIcon.Size = UDim2.new(0, 55, 1, 0)
FishIcon.Position = UDim2.new(0, 0, 0, 0)
FishIcon.BackgroundTransparency = 1
FishIcon.Text = "🐟"
FishIcon.TextColor3 = Color3.fromRGB(0, 200, 255)
FishIcon.TextScaled = true
FishIcon.Font = Enum.Font.GothamBold
FishIcon.TextSize = 50

-- НАЗВАНИЕ AlphaScript
local ScriptName = Instance.new("TextLabel")
ScriptName.Parent = Fish
ScriptName.Size = UDim2.new(1, -60, 1, 0)
ScriptName.Position = UDim2.new(0, 60, 0, 0)
ScriptName.BackgroundTransparency = 1
ScriptName.Text = "AlphaScript"
ScriptName.TextColor3 = Color3.fromRGB(255, 200, 80)
ScriptName.TextScaled = true
ScriptName.Font = Enum.Font.GothamBold
ScriptName.TextXAlignment = Enum.TextXAlignment.Left
ScriptName.TextStrokeTransparency = 0.2

-- НЕОНОВОЕ СВЕЧЕНИЕ
local GlowFish = Instance.new("Frame")
GlowFish.Parent = FishIcon
GlowFish.Size = UDim2.new(1, 0, 1, 0)
GlowFish.BackgroundTransparency = 1
GlowFish.BorderSizePixel = 2
GlowFish.BorderColor3 = Color3.fromRGB(0, 200, 255)
GlowFish.ZIndex = 0

TweenService:Create(GlowFish, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    BorderColor3 = Color3.fromRGB(200, 50, 255)
}):Play()

-- КНОПКА ЗАКРЫТИЯ
local CloseWatermark = Instance.new("TextButton")
CloseWatermark.Parent = Fish
CloseWatermark.Size = UDim2.new(0, 25, 0, 25)
CloseWatermark.Position = UDim2.new(1, -28, 0, 0)
CloseWatermark.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
CloseWatermark.BorderSizePixel = 0
CloseWatermark.Text = "✕"
CloseWatermark.TextColor3 = Color3.fromRGB(255,255,255)
CloseWatermark.TextScaled = true
CloseWatermark.Font = Enum.Font.GothamBold
CloseWatermark.Visible = false

Fish.MouseEnter:Connect(function()
    CloseWatermark.Visible = true
end)
Fish.MouseLeave:Connect(function()
    CloseWatermark.Visible = false
end)

CloseWatermark.MouseButton1Click:Connect(function()
    WatermarkGUI:Destroy()
end)

-- АНИМАЦИЯ ПЛАВАНИЯ ПО ВСЕМУ ЭКРАНУ
local function FishAnimation()
    local viewportSize = Camera.ViewportSize
    local maxX = viewportSize.X - 200
    local maxY = viewportSize.Y - 70
    
    local targetX = math.random(0, maxX)
    local targetY = math.random(0, maxY)
    
    local targetPos = UDim2.new(0, targetX, 0, targetY / viewportSize.Y)
    
    TweenService:Create(Fish, TweenInfo.new(8 + math.random()*4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Position = targetPos
    }):Play()
    
    wait(8 + math.random()*4)
end

-- ЗАПУСК АНИМАЦИИ
spawn(function()
    while WatermarkGUI and WatermarkGUI.Parent do
        FishAnimation()
        wait(1)
    end
end)

-- ========== ESP ==========
local ESPCache = {}
local viewportSize = Camera.ViewportSize

local function GetColor(plr)
    if Settings.Aimbot.TeamCheck and plr.Team == LP.Team then
        return Color3.fromRGB(0, 255, 100)
    end
    return Color3.fromRGB(255, 50, 50)
end

local function CreateESPObject(plr)
    if ESPCache[plr] then return ESPCache[plr] end
    
    local esp = {
        Box = Drawing.new("Square"),
        BoxGlow = Drawing.new("Square"),
        Name = Drawing.new("Text"),
        Health = Drawing.new("Text"),
        Distance = Drawing.new("Text"),
        Tracer = Drawing.new("Line"),
        HeadDot = Drawing.new("Circle"),
        HeadDotGlow = Drawing.new("Circle")
    }
    
    esp.Box.Thickness = 2
    esp.Box.Transparency = 0.3
    esp.Box.Filled = false
    
    esp.BoxGlow.Thickness = 6
    esp.BoxGlow.Transparency = 0.1
    esp.BoxGlow.Filled = false
    esp.BoxGlow.Visible = Settings.ESP.Glow
    
    esp.Name.Size = 15
    esp.Name.Center = true
    esp.Name.Outline = true
    esp.Name.OutlineColor = Color3.fromRGB(0,0,0)
    esp.Name.Color = Color3.fromRGB(255,255,255)
    
    esp.Health.Size = 12
    esp.Health.Center = true
    esp.Health.Outline = true
    esp.Health.OutlineColor = Color3.fromRGB(0,0,0)
    
    esp.Distance.Size = 11
    esp.Distance.Center = true
    esp.Distance.Outline = true
    esp.Distance.OutlineColor = Color3.fromRGB(0,0,0)
    esp.Distance.Color = Color3.fromRGB(200,200,200)
    
    esp.Tracer.Thickness = 1.5
    esp.Tracer.Transparency = 0.4
    
    esp.HeadDot.Radius = 5
    esp.HeadDot.Thickness = 2
    esp.HeadDot.Transparency = 0.3
    esp.HeadDot.Filled = true
    
    esp.HeadDotGlow.Radius = 10
    esp.HeadDotGlow.Thickness = 4
    esp.HeadDotGlow.Transparency = 0.1
    esp.HeadDotGlow.Filled = true
    esp.HeadDotGlow.Visible = Settings.ESP.Glow
    
    ESPCache[plr] = esp
    return esp
end

local function UpdateESP()
    if not Settings.ESP.Enabled then
        for _, esp in pairs(ESPCache) do
            esp.Box.Visible = false
            esp.BoxGlow.Visible = false
            esp.Name.Visible = false
            esp.Health.Visible = false
            esp.Distance.Visible = false
            esp.Tracer.Visible = false
            esp.HeadDot.Visible = false
            esp.HeadDotGlow.Visible = false
        end
        return
    end
    
    local camPos = Camera.CFrame.Position
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LP then continue end
        
        local char = plr.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then
            if ESPCache[plr] then
                ESPCache[plr].Box.Visible = false
                ESPCache[plr].BoxGlow.Visible = false
                ESPCache[plr].Name.Visible = false
                ESPCache[plr].Health.Visible = false
                ESPCache[plr].Distance.Visible = false
                ESPCache[plr].Tracer.Visible = false
                ESPCache[plr].HeadDot.Visible = false
                ESPCache[plr].HeadDotGlow.Visible = false
            end
            continue
        end
        
        local root = char.HumanoidRootPart
        local head = char:FindFirstChild("Head") or root
        local hum = char:FindFirstChild("Humanoid")
        
        local dist = (camPos - root.Position).Magnitude
        if dist > 600 then
            if ESPCache[plr] then
                ESPCache[plr].Box.Visible = false
                ESPCache[plr].BoxGlow.Visible = false
                ESPCache[plr].Name.Visible = false
                ESPCache[plr].Health.Visible = false
                ESPCache[plr].Distance.Visible = false
                ESPCache[plr].Tracer.Visible = false
                ESPCache[plr].HeadDot.Visible = false
                ESPCache[plr].HeadDotGlow.Visible = false
            end
            continue
        end
        
        local esp = CreateESPObject(plr)
        local color = GetColor(plr)
        esp.Box.Color = color
        esp.BoxGlow.Color = color
        esp.Tracer.Color = color
        esp.HeadDot.Color = color
        esp.HeadDotGlow.Color = color
        
        local rootPos, onScreen = Camera:WorldToViewportPoint(root.Position)
        if not onScreen then
            esp.Box.Visible = false
            esp.BoxGlow.Visible = false
            esp.Name.Visible = false
            esp.Health.Visible = false
            esp.Distance.Visible = false
            esp.Tracer.Visible = false
            esp.HeadDot.Visible = false
            esp.HeadDotGlow.Visible = false
            continue
        end
        
        local headPos, _ = Camera:WorldToViewportPoint(head.Position)
        
        local boxSize = 180 / (dist / 10)
        local boxW = boxSize * 0.55
        local boxH = boxSize * 1.2
        
        esp.Box.Visible = true
        esp.Box.Size = Vector2.new(boxW, boxH)
        esp.Box.Position = Vector2.new(rootPos.X - boxW/2, rootPos.Y - boxH/1.5)
        
        if Settings.ESP.Glow then
            esp.BoxGlow.Visible = true
            esp.BoxGlow.Size = Vector2.new(boxW + 8, boxH + 8)
            esp.BoxGlow.Position = Vector2.new(rootPos.X - boxW/2 - 4, rootPos.Y - boxH/1.5 - 4)
        end
        
        esp.Name.Visible = true
        esp.Name.Text = plr.Name
        esp.Name.Position = Vector2.new(rootPos.X, rootPos.Y - boxH/1.5 - 20)
        
        if Settings.ESP.Health and hum then
            esp.Health.Visible = true
            esp.Health.Text = math.floor(hum.Health)
            esp.Health.Color = hum.Health > 50 and Color3.fromRGB(0,255,0) or 
                              hum.Health > 25 and Color3.fromRGB(255,255,0) or 
                              Color3.fromRGB(255,0,0)
            esp.Health.Position = Vector2.new(rootPos.X, rootPos.Y + boxH/2 + 14)
        else
            esp.Health.Visible = false
        end
        
        esp.Distance.Visible = true
        esp.Distance.Text = math.floor(dist) .. "m"
        esp.Distance.Position = Vector2.new(rootPos.X, rootPos.Y + boxH/2 + 28)
        
        esp.Tracer.Visible = true
        esp.Tracer.From = Vector2.new(viewportSize.X/2, viewportSize.Y)
        esp.Tracer.To = Vector2.new(rootPos.X, rootPos.Y)
        
        esp.HeadDot.Visible = true
        esp.HeadDot.Position = Vector2.new(headPos.X, headPos.Y)
        
        if Settings.ESP.Glow then
            esp.HeadDotGlow.Visible = true
            esp.HeadDotGlow.Position = Vector2.new(headPos.X, headPos.Y)
        end
    end
end

-- ========== AIMLOCK ==========
local function GetTarget()
    local best = nil
    local bestScore = 9999
    local mousePos = UserInputService:GetMouseLocation()
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LP then continue end
        local char = plr.Character
        if not char then continue end
        
        local hum = char:FindFirstChild("Humanoid")
        if not hum or hum.Health <= 0 then continue end
        if Settings.Aimbot.TeamCheck and plr.Team == LP.Team then continue end
        
        local targetPart = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
        if not targetPart then continue end
        
        local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
        if not onScreen then continue end
        
        local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
        if dist < bestScore then
            bestScore = dist
            best = targetPart
        end
    end
    return best
end

-- ========== ОСНОВНОЙ ЦИКЛ ==========
RunService.RenderStepped:Connect(function()
    viewportSize = Camera.ViewportSize
    UpdateESP()
    
    if Settings.Aimbot.Enabled and UserInputService:IsKeyDown(Settings.Aimbot.Key) then
        local target = GetTarget()
        if target then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
        end
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    if ESPCache[plr] then
        ESPCache[plr].Box:Remove()
        ESPCache[plr].BoxGlow:Remove()
        ESPCache[plr].Name:Remove()
        ESPCache[plr].Health:Remove()
        ESPCache[plr].Distance:Remove()
        ESPCache[plr].Tracer:Remove()
        ESPCache[plr].HeadDot:Remove()
        ESPCache[plr].HeadDotGlow:Remove()
        ESPCache[plr] = nil
    end
end)

print("⚡ CYBER GOD v11 + AlphaScript Watermark ЗАГРУЖЕН!")
print("📌 НЕОНОВЫЙ GUI С АНИМАЦИЯМИ!")
print("📌 ЗАЖМИ F - AIMLOCK!")
print("📌 GLOW ЭФФЕКТЫ ДЛЯ ESP!")
print("🐟 РЫБКА AlphaScript ПЛАВАЕТ ПО ВСЕМУ ЭКРАНУ!")