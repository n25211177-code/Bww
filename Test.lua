--// Akeno Client v2 - iOS 26 Style + Atmosphere
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Удаляем старую
local old = playerGui:FindFirstChild("AkenoClient")
if old then old:Destroy() end

-- iOS 26 Палитра
local iOS = {
    Glass = Color3.fromRGB(255, 255, 255), -- будет с прозрачностью
    Accent = Color3.fromRGB(10, 132, 255), -- системный синий iOS
    Text = Color3.fromRGB(255, 255, 255),
    SubText = Color3.fromRGB(174, 174, 178),
    Green = Color3.fromRGB(52, 199, 89),
    Bg = Color3.fromRGB(0, 0, 0)
}

-- Функция создания
local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    return create("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function tween(obj, props, dur)
    TweenService:Create(obj, TweenInfo.new(dur or 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props):Play()
end

-- ScreenGui
local gui = create("ScreenGui", { Name = "AkenoClient", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, playerGui)

-- ===== АТМОСФЕРНЫЙ ФОН =====
local atmosphere = create("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    ZIndex = -1
}, gui)

-- Градиент 1 (сверху)
local grad1 = create("Frame", {
    Size = UDim2.new(1, 0, 0.5, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(20, 20, 40),
    BackgroundTransparency = 0.7,
    BorderSizePixel = 0
}, atmosphere)

-- Градиент 2 (снизу)
local grad2 = create("Frame", {
    Size = UDim2.new(1, 0, 0.5, 0),
    Position = UDim2.new(0, 0, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(10, 5, 20),
    BackgroundTransparency = 0.7,
    BorderSizePixel = 0
}, atmosphere)

-- Частицы тумана
for i = 1, 30 do
    local particle = create("Frame", {
        Size = UDim2.new(0, math.random(80, 200), 0, math.random(40, 100)),
        Position = UDim2.new(math.random(), 0, math.random(), 0),
        BackgroundColor3 = Color3.fromRGB(180, 180, 255),
        BackgroundTransparency = 0.85,
        BorderSizePixel = 0,
        ZIndex = -1
    }, atmosphere)
    corner(particle, 20)

    spawn(function()
        while gui and gui.Parent do
            tween(particle, {
                Position = UDim2.new(particle.Position.X.Scale + (math.random(-5, 5) * 0.001), 0,
                    particle.Position.Y.Scale + (math.random(-3, 3) * 0.001), 0),
                BackgroundTransparency = 0.8 + math.random() * 0.15
            }, math.random(3, 6))
            task.wait(math.random(3, 6))
        end
    end)
end

-- ===== ГЛАВНОЕ ОКНО (компактное) =====
local main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(420, 300),
    Position = UDim2.new(0.5, -210, 0.5, -150),
    BackgroundColor3 = Color3.fromRGB(30, 30, 35),
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    Active = true
}, gui)

corner(main, 20)
create("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Transparency = 0.8, Thickness = 0.5 }, main)

-- Размытие (имитация через полупрозрачные слои)
local blur = create("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 0.75,
    BorderSizePixel = 0
}, main)
corner(blur, 20)

-- ===== ВЕРХНЯЯ ПАНЕЛЬ =====
local topBar = create("Frame", {
    Size = UDim2.new(1, 0, 0, 45),
    BackgroundTransparency = 1,
    BorderSizePixel = 0
}, main)

-- Индикатор (как Dynamic Island)
local island = create("Frame", {
    Size = UDim2.fromOffset(90, 28),
    Position = UDim2.new(0.5, -45, 0, 9),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 0.5,
    BorderSizePixel = 0
}, topBar)
corner(island, 14)

create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "akeno",
    TextColor3 = iOS.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextTransparency = 0.1
}, island)

-- ===== САЙДБАР (iOS стиль) =====
local sidebar = create("Frame", {
    Size = UDim2.new(0, 110, 1, -45),
    Position = UDim2.new(0, 0, 0, 45),
    BackgroundTransparency = 1,
    BorderSizePixel = 0
}, main)

local categories = {"Rage", "Legit", "Visuals", "Misc", "Settings"}
local categoryButtons = {}
local currentCategory = nil

-- Иконки iOS стиль (просто эмодзи для наглядности)
local icons = { "⚔️", "🎯", "👁️", "🔧", "⚙️" }

for i, cat in ipairs(categories) do
    local btn = create("TextButton", {
        Size = UDim2.new(1, -12, 0, 36),
        Position = UDim2.fromOffset(6, ((i - 1) * 42) + 8),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.92,
        Text = "  " .. icons[i] .. "  " .. cat,
        TextColor3 = iOS.SubText,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
        BorderSizePixel = 0
    }, sidebar)
    corner(btn, 12)

    categoryButtons[cat] = btn

    btn.MouseButton1Click:Connect(function()
        currentCategory = cat
        for name, other in pairs(categoryButtons) do
            tween(other, {
                BackgroundTransparency = name == cat and 0.82 or 0.92,
                TextColor3 = name == cat and iOS.Text or iOS.SubText
            }, 0.2)
        end
        loadCategory(cat)
    end)
end

-- ===== КОНТЕНТ =====
local content = create("Frame", {
    Size = UDim2.new(1, -110, 1, -45),
    Position = UDim2.new(0, 110, 0, 45),
    BackgroundTransparency = 1,
    BorderSizePixel = 0
}, main)

local contentTitle = create("TextLabel", {
    Size = UDim2.new(1, -24, 0, 22),
    Position = UDim2.fromOffset(12, 6),
    BackgroundTransparency = 1,
    TextColor3 = iOS.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTransparency = 0.1
}, content)

local elements = create("ScrollingFrame", {
    Size = UDim2.new(1, -24, 1, -36),
    Position = UDim2.fromOffset(12, 32),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, content)

create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, elements)

-- ===== ФУНКЦИИ =====
local features = {
    Rage = { "Rage Bot", "Anti-Aim", "Auto Peek", "Fake Lag" },
    Legit = { "Aim Assist", "Trigger Bot", "Recoil Control" },
    Visuals = { "ESP", "Third Person", "Chams", "Crosshair" },
    Misc = { "Notifications", "Watermark" },
    Settings = { "UI Sounds", "Performance" }
}

local function createToggle(name)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0
    }, elements)
    corner(row, 10)

    create("TextLabel", {
        Size = UDim2.new(1, -60, 1, 0),
        Position = UDim2.fromOffset(12, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = iOS.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTransparency = 0.1
    }, row)

    -- iOS тоггл
    local toggle = create("TextButton", {
        Size = UDim2.fromOffset(44, 26),
        Position = UDim2.new(1, -56, 0.5, -13),
        BackgroundColor3 = Color3.fromRGB(120, 120, 128),
        BackgroundTransparency = 0.5,
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0
    }, row)
    corner(toggle, 13)

    local knob = create("Frame", {
        Size = UDim2.fromOffset(22, 22),
        Position = UDim2.fromOffset(2, 2),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0
    }, toggle)
    corner(knob, 11)

    -- Тень под кнобом
    create("UIStroke", { Color = Color3.fromRGB(0, 0, 0), Transparency = 0.7, Thickness = 1 }, knob)

    local enabled = false

    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            tween(toggle, { BackgroundColor3 = iOS.Accent, BackgroundTransparency = 0 }, 0.2)
            tween(knob, { Position = UDim2.fromOffset(20, 2) }, 0.2)
        else
            tween(toggle, { BackgroundColor3 = Color3.fromRGB(120, 120, 128), BackgroundTransparency = 0.5 }, 0.2)
            tween(knob, { Position = UDim2.fromOffset(2, 2) }, 0.2)
        end
    end)
end

function loadCategory(cat)
    for _, child in ipairs(elements:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    contentTitle.Text = cat
    for _, feat in ipairs(features[cat]) do
        createToggle(feat)
    end
end

-- Загрузка по умолчанию
currentCategory = "Visuals"
categoryButtons["Visuals"].BackgroundTransparency = 0.82
categoryButtons["Visuals"].TextColor3 = iOS.Text
loadCategory("Visuals")

-- ===== ПЕРЕТАСКИВАНИЕ =====
local dragging = false
local dragStart = nil
local startPos = nil

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

topBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

-- ===== ЗАКРЫТИЕ =====
local menuVisible = true
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        menuVisible = not menuVisible
        if menuVisible then
            main.Visible = true
            atmosphere.Visible = true
            main.Size = UDim2.fromOffset(0, 0)
            tween(main, { Size = UDim2.fromOffset(420, 300) }, 0.3)
        else
            tween(main, { Size = UDim2.fromOffset(0, 0) }, 0.25)
            atmosphere.Visible = false
            task.wait(0.27)
            main.Visible = false
        end
    end
end)

print("Akeno Client v2 - iOS 26 Loaded")
