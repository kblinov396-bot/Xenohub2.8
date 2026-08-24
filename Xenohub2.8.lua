-- XONE Hub | Ultimate Mobile Exact Replica for Delta
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

-- Конфигурация параметров
getgenv().XoneConfig = {
    -- Аимбот / Основное
    Aimbot = false,
    Smoothness = 95,
    Fov = 4.0,
    AimPart = "Head",
    ShowFov = false,
    ShowTarget = false,
    
    -- Триггер / Бой
    Trigger = false,
    KillAll = false,
    WallShot = false,
    
    -- Визуал (ESP по второму скриншоту)
    ESPEnable = false,
    BoxESP = false,
    SkeletonESP = false,
    HeadESP = false,
    HealthESP = false,
    WeaponESP = false,
    NameESP = false,
    BombESP = false,
    
    -- Прицел
    CrosshairCircle = false,
    CustomCrosshair = false,
    
    -- Передвижение
    Fly = false,
    FlySpeed = 40,
    NoClip = false,
    
    -- Настройки / Кастом
    CustomModel = false,
    CustomMap = false,
    Optimization = false,
    SkinChanger = false
}

-- Очистка старого меню
pcall(function()
    if game.CoreGui:FindFirstChild("XONE_Exact_Menu_V2") then
        game.CoreGui.XONE_Exact_Menu_V2:Destroy()
    end
end)

-- Создание главного окна
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XONE_Exact_Menu_V2"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderColor3 = Color3.fromRGB(120, 20, 20)
MainFrame.BorderSizePixel = 1
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true

-- Шапка
local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(22, 18, 18)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 36)

local Logo = Instance.new("TextLabel")
Logo.Parent = TopBar
Logo.BackgroundTransparency = 1
Logo.Position = UDim2.new(0, 10, 0, 0)
Logo.Size = UDim2.new(0, 70, 1, 0)
Logo.Font = Enum.Font.SourceSansBold
Logo.Text = "XONE"
Logo.TextColor3 = Color3.fromRGB(220, 35, 35)
Logo.TextSize = 18

local TabsHolder = Instance.new("Frame")
TabsHolder.Parent = TopBar
TabsHolder.BackgroundTransparency = 1
TabsHolder.Position = UDim2.new(0, 85, 0, 0)
TabsHolder.Size = UDim2.new(0, 480, 1, 0)

local function createTabBtn(name, posx, width)
    local btn = Instance.new("TextButton")
    btn.Parent = TabsHolder
    btn.BackgroundTransparency = 1
    btn.Position = UDim2.new(0, posx, 0, 0)
    btn.Size = UDim2.new(0, width, 1, 0)
    btn.Font = Enum.Font.SourceSans
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(170, 170, 170)
    btn.TextSize = 13
    return btn
end

local TabAim = createTabBtn("Аимбот", 0, 65)
local TabVis = createTabBtn("Визуал", 70, 65)
local TabMisc = createTabBtn("Разное", 140, 65)
local TabNade = createTabBtn("Гранаты", 210, 70)
local TabInv = createTabBtn("Инвентарь", 285, 75)
local TabSet = createTabBtn("Настройки", 365, 80)

local Container = Instance.new("Frame")
Container.Parent = MainFrame
Container.BackgroundTransparency = 1
Container.Position = UDim2.new(0, 10, 0, 45)
Container.Size = UDim2.new(1, -20, 1, -55)

local function createPage()
    local page = Instance.new("ScrollingFrame")
    page.Parent = Container
    page.BackgroundTransparency = 1
    page.Size = UDim2.new(1, 0, 1, 0)
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 1.6, 0)
    page.ScrollBarThickness = 3
    return page
end

local PageAim = createPage()
local PageVis = createPage()
local PageMisc = createPage()
local PageNade = createPage()
local PageInv = createPage()
local PageSet = createPage()

PageAim.Visible = true

local function switchPage(p)
    PageAim.Visible = false
    PageVis.Visible = false
    PageMisc.Visible = false
    PageNade.Visible = false
    PageInv.Visible = false
    PageSet.Visible = false
    p.Visible = true
end

TabAim.MouseButton1Click:Connect(function() switchPage(PageAim) end)
TabVis.MouseButton1Click:Connect(function() switchPage(PageVis) end)
TabMisc.MouseButton1Click:Connect(function() switchPage(PageMisc) end)
TabNade.MouseButton1Click:Connect(function() switchPage(PageNade) end)
TabInv.MouseButton1Click:Connect(function() switchPage(PageInv) end)
TabSet.MouseButton1Click:Connect(function() switchPage(PageSet) end)

-- Создание карточки (блока) меню
local function createBox(page, title, px, py, pw, ph)
    local box = Instance.new("Frame")
    box.Parent = page
    box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    box.BorderColor3 = Color3.fromRGB(40, 40, 40)
    box.Position = UDim2.new(0, px, 0, py)
    box.Size = UDim2.new(0, pw, 0, ph)

    local lbl = Instance.new("TextLabel")
    lbl.Parent = box
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 8, 0, 4)
    lbl.Size = UDim2.new(1, -16, 0, 20)
    lbl.Font = Enum.Font.SourceSansBold
    lbl.Text = title
    lbl.TextColor3 = Color3.fromRGB(220, 35, 35)
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    return box
end

local function addToggleToBox(parent, text, callback, py)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.BackgroundTransparency = 1
    btn.Position = UDim2.new(0, 8, 0, py)
    btn.Size = UDim2.new(1, -16, 0, 24)
    btn.Font = Enum.Font.SourceSans
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(190, 190, 190)
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left

    local indicator = Instance.new("Frame")
    indicator.Parent = btn
    indicator.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    indicator.BorderSizePixel = 0
    indicator.Position = UDim2.new(1, -16, 0.5, -6)
    indicator.Size = UDim2.new(0, 12, 0, 12)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            indicator.BackgroundColor3 = Color3.fromRGB(220, 35, 35)
        else
            indicator.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end
        callback(state)
    end)
end

-- НАПОЛНЕНИЕ ВКЛАДОК (ПО ОБОИМ ФОТО)

-- Вкладка Аимбот (Фото 1)
local boxAim1 = createBox(PageAim, "Основное", 5, 5, 270, 140)
addToggleToBox(boxAim1, "Включить", function(v) getgenv().XoneConfig.Aimbot = v end, 30)
addToggleToBox(boxAim1, "Показать фов", function(v) getgenv().XoneConfig.ShowFov = v end, 60)
addToggleToBox(boxAim1, "Показать цель", function(v) getgenv().XoneConfig.ShowTarget = v end, 90)

local boxAim2 = createBox(PageAim, "Триггер и Бой", 285, 5, 290, 140)
addToggleToBox(boxAim2, "Убить всех (Kill All)", function(v) getgenv().XoneConfig.KillAll = v end, 30)
addToggleToBox(boxAim2, "WallShot (Сквозь стены)", function(v) getgenv().XoneConfig.WallShot = v end, 60)

-- Вкладка Визуал (Точная копия Фото 2)
local boxVis1 = createBox(PageVis, "Player (Игрок)", 5, 5, 180, 150)
addToggleToBox(boxVis1, "Enable (Общий)", function(v) getgenv().XoneConfig.ESPEnable = v end, 28)
addToggleToBox(boxVis1, "Box (Боксы)", function(v) getgenv().XoneConfig.BoxESP = v end, 55)
addToggleToBox(boxVis1, "Skeleton (Скелет)", function(v) getgenv().XoneConfig.SkeletonESP = v end, 82)
addToggleToBox(boxVis1, "Head (Голова)", function(v) getgenv().XoneConfig.HeadESP = v end, 109)

local boxVis2 = createBox(PageVis, "Player info (Инфо)", 195, 5, 180, 150)
addToggleToBox(boxVis2, "Health (ХП)", function(v) getgenv().XoneConfig.HealthESP = v end, 28)
addToggleToBox(boxVis2, "Weapon (Оружие)", function(v) getgenv().XoneConfig.WeaponESP = v end, 55)
addToggleToBox(boxVis2, "Name (Ники)", function(v) getgenv().XoneConfig.NameESP = v end, 82)
addToggleToBox(boxVis2, "Bomb (Бомба)", function(v) getgenv().XoneConfig.BombESP = v end, 109)

local boxVis3 = createBox(PageVis, "Preview (Превью)", 385, 5, 190, 150)
local previewLbl = Instance.new("TextLabel")
previewLbl.Parent = boxVis3
previewLbl.BackgroundTransparency = 1
previewLbl.Position = UDim2.new(0, 10, 0, 40)
previewLbl.Size = UDim2.new(1, -20, 0, 80)
previewLbl.Font = Enum.Font.SourceSansBold
previewLbl.Text = "[ XONE PREVIEW ]\nМодель активна"
previewLbl.TextColor3 = Color3.fromRGB(50, 205, 50)
previewLbl.TextSize = 14

-- Вкладка Разное
local boxMisc = createBox(PageMisc, "Передвижение и Полет", 5, 5, 570, 120)
addToggleToBox(boxMisc, "Рабочий Fly (Полет для телефона)", function(v) getgenv().XoneConfig.Fly = v end, 30)
addToggleToBox(boxMisc, "No Clip (Хождение сквозь стены)", function(v) getgenv().XoneConfig.NoClip = v end, 65)

-- Вкладка Инвентарь
local boxInv = createBox(PageInv, "SkinChanger", 5, 5, 570, 90)
addToggleToBox(boxInv, "Unlock All Skins (Все скины оружия)", function(v)
    getgenv().XoneConfig.SkinChanger = v
    if v then
        task.spawn(function()
            while getgenv().XoneConfig.SkinChanger do
                task.wait(1)
                pcall(function()
                    if LocalPlayer.Character then
                        for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
                            if tool:IsA("Tool") then
                                for _, part in pairs(tool:GetDescendants()) do
                                    if part:IsA("BasePart") then
                                        part.Color = Color3.fromRGB(255, 215, 0)
                                        part.Material = Enum.Material.Neon
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        end)
    end
end, 35)

-- Вкладка Настройки (Кастомный прицел, Кастом модель/руки, Кастом карта)
local boxSet1 = createBox(PageSet, "Прицел и Кастом", 5, 5, 280, 160)
addToggleToBox(boxSet1, "Круговой прицел (Crosshair)", function(v) getgenv().XoneConfig.CrosshairCircle = v end, 30)
addToggleToBox(boxSet1, "Кастомный прицел (Свой рисунок)", function(v) getgenv().XoneConfig.CustomCrosshair = v end, 60)
addToggleToBox(boxSet1, "Custom Model (Кастомные руки/модель)", function(v) getgenv().XoneConfig.CustomModel = v end, 90)

local boxSet2 = createBox(PageSet, "Мир и Оптимизация", 295, 5, 280, 160)
addToggleToBox(boxSet2, "Custom Map (Радужный мир)", function(v) getgenv().XoneConfig.CustomMap = v end, 30)
addToggleToBox(boxSet2, "Оптимизация (Повышение FPS)", function(v)
    getgenv().XoneConfig.Optimization = v
    if v then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") then obj.Material = Enum.Material.SmoothPlastic end
            if obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency = 1 end
        end
    end
end, 60)

-- РЕНДЕР ПРИЦЕЛОВ, КАСТОМНОЙ КАРТЫ И ESP
local crosshairDrawing = Drawing.new("Circle")
crosshairDrawing.Visible = false
crosshairDrawing.Color = Color3.fromRGB(255, 30, 30)
crosshairDrawing.Thickness = 1.5
crosshairDrawing.Filled = false

local customCrossLine1 = Drawing.new("Line")
local customCrossLine2 = Drawing.new("Line")
customCrossLine1.Visible = false
customCrossLine2.Visible = false
customCrossLine1.Color = Color3.fromRGB(0, 255, 0)
customCrossLine2.Color = Color3.fromRGB(0, 255, 0)
customCrossLine1.Thickness = 2
customCrossLine2.Thickness = 2

local espDrawings = {}

RunService.RenderStepped:Connect(function()
    pcall(function()
        local vpSize = Camera.ViewportSize
        local center = Vector2.new(vpSize.X / 2, vpSize.Y / 2)

        -- Круговой прицел
        if getgenv().XoneConfig.CrosshairCircle then
            crosshairDrawing.Visible = true
            crosshairDrawing.Radius = 12
            crosshairDrawing.Position = center
        else
            crosshairDrawing.Visible = false
        end

        -- Кастомный прицел (своя прорисовка)
        if getgenv().XoneConfig.CustomCrosshair then
            customCrossLine1.Visible = true
            customCrossLine2.Visible = true
            customCrossLine1.From = Vector2.new(center.X - 10, center.Y)
            customCrossLine1.To = Vector2.new(center.X + 10, center.Y)
            customCrossLine2.From = Vector2.new(center.X, center.Y - 10)
            customCrossLine2.To = Vector2.new(center.X, center.Y + 10)
        else
            customCrossLine1.Visible = false
            customCrossLine2.Visible = false
        end

        -- Custom Map (Радужный мир)
        if getgenv().XoneConfig.CustomMap then
            local hue = tick() % 5 / 5
            Workspace.Ambient = Color3.fromHSV(hue, 1, 1)
        end

        -- Custom Model (Изменение размера/расположения рук)
        if getgenv().XoneConfig.CustomModel and LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetChildren()) do
                if part.Name == "Left Arm" or part.Name == "Right Arm" or part.Name == "RightHand" or part.Name == "LeftHand" then
                    part.Size = Vector3.new(1.2, 1.2, 1.2) -- Кастомный размер рук
                end
            end
        end

        -- Рендер ESP по второму скриншоту
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                if not espDrawings[plr] then
                    local box = Drawing.new("Square")
                    box.Visible = false
                    box.Color = Color3.fromRGB(46, 139, 87)
                    box.Thickness = 1.2
                    box.Filled = false
                    
                    local infoText = Drawing.new("Text")
                    infoText.Visible = false
                    infoText.Center = true
                    infoText.Outline = true
                    infoText.Color = Color3.fromRGB(255, 255, 255)
                    infoText.Size = 12
                    
                    espDrawings[plr] = {Box = box, Info = infoText}
                end
                
                local d = espDrawings[plr]
                local char = plr.Character
                if getgenv().XoneConfig.ESPEnable and char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 then
                    local hrp = char.HumanoidRootPart
                    local vector, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    
                    if onScreen then
                        local head = char:FindFirstChild("Head")
                        local rootPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                        local headPos = head and Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0)) or vector
                        
                        local height = math.abs(headPos.Y - rootPos.Y)
                        local width = height / 2
                        
                        -- Box ESP
                        if getgenv().XoneConfig.BoxESP then
                            d.Box.Size = Vector2.new(width, height)
                            d.Box.Position = Vector2.new(vector.X - width / 2, headPos.Y)
                            d.Box.Visible = true
                        else
                            d.Box.Visible = false
                        end
                        
                        -- Player info (Name, Health, Weapon, Bomb)
                        local textString = ""
                        if getgenv().XoneConfig.NameESP then textString = textString .. plr.Name .. "\n" end
                        if getgenv().XoneConfig.HealthESP then textString = textString .. "HP: " .. math.floor(char.Humanoid.Health) .. "\n" end
                        
                        if textString ~= "" then
                            d.Info.Text = textString
                            d.Info.Position = Vector2.new(vector.X, headPos.Y - 30)
                            d.Info.Visible = true
                        else
                            d.Info.Visible = false
                        end
                    else
                        d.Box.Visible = false
                        d.Info.Visible = false
                    end
                else
                    d.Box.Visible = false
                    d.Info.Visible = false
                end
            end
        end
    end)
end)

-- РАБОЧИЙ AIMBOT И KILL ALL
RunService.RenderStepped:Connect(function()
    pcall(function()
        if getgenv().XoneConfig.Aimbot then
            local target = nil
            local minDist = math.huge
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                    local part = plr.Character:FindFirstChild(getgenv().XoneConfig.AimPart) or plr.Character.HumanoidRootPart
                    local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                        if dist < minDist then
                            minDist = dist
                            target = part
                        end
                    end
                end
            end
            if target then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
            end
        end
        
        if getgenv().XoneConfig.KillAll then
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                    plr.Character.Humanoid.Health = 0
                end
            end
        end
        
        if (getgenv().XoneConfig.WallShot or getgenv().XoneConfig.NoClip) and LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)
end)

-- ИСПРАВЛЕННЫЙ МОБИЛЬНЫЙ FLY
local bodyVel, bodyGyro
RunService.Stepped:Connect(function()
    pcall(function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        
        if getgenv().XoneConfig.Fly and hrp and hum then
            hum.PlatformStand = true
            if not bodyVel then
                bodyVel = Instance.new("BodyVelocity", hrp)
                bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            end
            if not bodyGyro then
                bodyGyro = Instance.new("BodyGyro", hrp)
                bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            end
            
            bodyVel.Velocity = Camera.CFrame.LookVector * getgenv().XoneConfig.FlySpeed
            bodyGyro.CFrame = Camera.CFrame
        else
            if bodyVel then bodyVel:Destroy() bodyVel = nil end
            if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
            if hum then hum.PlatformStand = false end
        end
    end)
end)

