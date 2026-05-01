--[[
    ╔══════════════════════════════════════════════════════════════╗
    ║              MAXX HUB  →  CYRAA HUB  EXECUTOR                ║
    ║         Professional Key System | Stats | Updates            ║
    ╚══════════════════════════════════════════════════════════════╝
    Key: Maxx-Hub-Athena
    Discord: https://discord.gg/nqEUcZm4s
--]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--// Configuration
local CONFIG = {
    Key = "Maxx-Hub-Athena",
    DiscordLink = "https://discord.gg/nqEUcZm4s",
    ScriptURL = "https://raw.githubusercontent.com/LynX99-9/komtolmmek2/refs/heads/main/kick%20a%20lucky%20block",
    Colors = {
        Background = Color3.fromRGB(8, 8, 12),
        Surface = Color3.fromRGB(18, 18, 26),
        SurfaceLight = Color3.fromRGB(28, 28, 40),
        Primary = Color3.fromRGB(255, 185, 0),
        Secondary = Color3.fromRGB(80, 210, 255),
        Cyraa = Color3.fromRGB(140, 80, 255),
        Text = Color3.fromRGB(240, 240, 250),
        SubText = Color3.fromRGB(120, 120, 140),
        Error = Color3.fromRGB(255, 60, 80),
        Success = Color3.fromRGB(50, 255, 120),
        Warning = Color3.fromRGB(255, 190, 50)
    }
}

--// Utility
local function Create(className, properties)
    local instance = Instance.new(className)
    for prop, value in pairs(properties or {}) do
        instance[prop] = value
    end
    return instance
end

local function Tween(instance, duration, style, direction, props, delay)
    local info = TweenInfo.new(duration, style or Enum.EasingStyle.Quart, direction or Enum.EasingDirection.Out, 0, false, delay or 0)
    local tween = TweenService:Create(instance, info, props)
    tween:Play()
    return tween
end

local function Ripple(button, pos)
    local r = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.8,
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0, pos.X, 0, pos.Y),
        Parent = button,
        ZIndex = button.ZIndex + 10,
        BorderSizePixel = 0
    })
    Create("UICorner", {CornerRadius = UDim.new(1, 0), Parent = r})
    local max = math.max(button.AbsoluteSize.X, button.AbsoluteSize.Y) * 3
    Tween(r, 0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
        Size = UDim2.new(0, max, 0, max),
        BackgroundTransparency = 1
    }).Completed:Connect(function() r:Destroy() end)
end

--// Main ScreenGui
local screenGui = Create("ScreenGui", {
    Name = "MaxxHubSystem",
    Parent = playerGui,
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 9999
})

local blurOverlay = Create("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.new(0, 0, 0),
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Parent = screenGui
})

--// ═══════════════════════════════════════════════════════
--//  MAXX HUB — KEY SYSTEM FRAME
--// ═══════════════════════════════════════════════════════
local keyFrame = Create("Frame", {
    Name = "KeyFrame",
    Size = UDim2.new(0, 500, 0, 620),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = CONFIG.Colors.Background,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    Parent = screenGui,
    ClipsDescendants = true
})
Create("UICorner", {CornerRadius = UDim.new(0, 24), Parent = keyFrame})
Create("UIAspectRatioConstraint", {AspectRatio = 0.81, AspectType = Enum.AspectType.FitWithinMaxSize, DominantAxis = Enum.DominantAxis.Width, Parent = keyFrame})
Create("UIStroke", {Color = CONFIG.Colors.Primary, Transparency = 0.65, Thickness = 1.5, Parent = keyFrame})

local ambient = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Parent = keyFrame, ZIndex = 0})
local ambGrad = Create("UIGradient", {
    Color = ColorSequence.new({ColorSequenceKeypoint.new(0, CONFIG.Colors.Primary), ColorSequenceKeypoint.new(0.5, CONFIG.Colors.Secondary), ColorSequenceKeypoint.new(1, CONFIG.Colors.Primary)}),
    Transparency = NumberSequence.new(0.94, 0.97), Rotation = 45, Parent = ambient
})

--// Particles
local pContainer = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Parent = keyFrame, ZIndex = 2})
local function SpawnParticle()
    local s = math.random(2, 6)
    local p = Create("Frame", {
        Size = UDim2.new(0, s, 0, s),
        Position = UDim2.new(math.random(), 0, 1.1, 0),
        BackgroundColor3 = math.random() > 0.5 and CONFIG.Colors.Primary or CONFIG.Colors.Secondary,
        BackgroundTransparency = 0.25, BorderSizePixel = 0, Parent = pContainer, ZIndex = 2
    })
    Create("UICorner", {CornerRadius = UDim.new(1, 0), Parent = p})
    Create("ImageLabel", {Size = UDim2.new(4, 0, 4, 0), Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Image = "rbxassetid://5880482965", ImageColor3 = p.BackgroundColor3, ImageTransparency = 0.75, Parent = p, ZIndex = 1})
    local dx = math.random(-130, 130)
    local dur = math.random(10, 20)
    Tween(p, dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, {Position = UDim2.new(p.Position.X.Scale, dx, -0.1, 0)})
    Tween(p, math.random(2, 4), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, {BackgroundTransparency = 0.8, Size = UDim2.new(0, s * 0.4, 0, s * 0.4)})
    delay(dur + 0.5, function() if p then p:Destroy() end end)
end
spawn(function() while keyFrame.Parent do SpawnParticle() wait(math.random(0.3, 1.0)) end end)

--// ═══ SEPARATE STATS BLOCK ═══
local statsBlock = Create("Frame", {
    Name = "StatsBlock",
    Size = UDim2.new(1, -50, 0, 46),
    Position = UDim2.new(0.5, 0, 0, 14),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = CONFIG.Colors.Surface,
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    Parent = keyFrame,
    ZIndex = 15
})
Create("UICorner", {CornerRadius = UDim.new(0, 12), Parent = statsBlock})

local statsList = Create("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    Padding = UDim.new(0, 14),
    Parent = statsBlock
})

local function MakeStatCard(icon, labelName)
    local card = Create("Frame", {
        Name = labelName,
        Size = UDim2.new(0, 120, 0, 34),
        BackgroundColor3 = CONFIG.Colors.SurfaceLight,
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Parent = statsBlock,
        ZIndex = 16
    })
    Create("UICorner", {CornerRadius = UDim.new(0, 8), Parent = card})
    Create("TextLabel", {
        Size = UDim2.new(0, 26, 1, 0),
        Position = UDim2.new(0, 6, 0, 0),
        BackgroundTransparency = 1,
        Text = icon,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        Parent = card,
        ZIndex = 17
    })
    return Create("TextLabel", {
        Name = "Value",
        Size = UDim2.new(0, 80, 1, 0),
        Position = UDim2.new(0, 30, 0, 0),
        BackgroundTransparency = 1,
        Text = "--",
        TextColor3 = CONFIG.Colors.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = card,
        ZIndex = 17
    })
end

local fpsLabel = MakeStatCard("⚡", "FPS")
local msLabel = MakeStatCard("📶", "MS")
local timeLabel = MakeStatCard("🕐", "TIME")

--// ═══ TITLE ═══
local titleBox = Create("Frame", {Size = UDim2.new(1, 0, 0, 90), Position = UDim2.new(0, 0, 0, 68), BackgroundTransparency = 1, Parent = keyFrame, ZIndex = 10})

local titleLbl = Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 52),
    Position = UDim2.new(0.5, 0, 0, 0),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "MAXX HUB",
    TextColor3 = CONFIG.Colors.Text,
    Font = Enum.Font.GothamBlack,
    TextSize = 48,
    Parent = titleBox,
    ZIndex = 10
})
local titleGrad = Create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 185, 0)),
        ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(160, 230, 255)),
        ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 185, 0))
    }),
    Rotation = 0, Parent = titleLbl
})
spawn(function()
    while titleLbl.Parent do
        Tween(titleGrad, 3.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, {Rotation = 180})
        wait(3.5)
        Tween(titleGrad, 3.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, {Rotation = 0})
        wait(3.5)
    end
end)

Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 20),
    Position = UDim2.new(0.5, 0, 0, 54),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "P R E M I U M   A C C E S S",
    TextColor3 = CONFIG.Colors.SubText,
    Font = Enum.Font.GothamSemibold,
    TextSize = 12,
    Parent = titleBox,
    ZIndex = 10
})

--// ═══ UPDATES BLOCK ═══
local updatesBlock = Create("Frame", {
    Name = "UpdatesBlock",
    Size = UDim2.new(1, -60, 0, 85),
    Position = UDim2.new(0.5, 0, 0, 168),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = CONFIG.Colors.Surface,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    Parent = keyFrame,
    ZIndex = 10
})
Create("UICorner", {CornerRadius = UDim.new(0, 14), Parent = updatesBlock})
Create("UIStroke", {Color = CONFIG.Colors.Secondary, Transparency = 0.7, Thickness = 1.2, Parent = updatesBlock})

Create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 22),
    Position = UDim2.new(0.5, 0, 0, 8),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "📝  U P D A T E S",
    TextColor3 = CONFIG.Colors.Secondary,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    Parent = updatesBlock,
    ZIndex = 11
})

Create("TextLabel", {
    Size = UDim2.new(1, -24, 0, 50),
    Position = UDim2.new(0.5, 0, 0, 30),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "• Fixed Some Issue\n• Improved overall stability\n• Enhanced security protocols",
    TextColor3 = CONFIG.Colors.SubText,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextWrapped = true,
    TextYAlignment = Enum.TextYAlignment.Top,
    Parent = updatesBlock,
    ZIndex = 11
})

--// ═══ KEY INPUT ═══
local inputHolder = Create("Frame", {
    Size = UDim2.new(1, -60, 0, 58),
    Position = UDim2.new(0.5, 0, 0, 270),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Parent = keyFrame,
    ZIndex = 10
})

local inputBg = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 50),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = CONFIG.Colors.Surface,
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    Parent = inputHolder,
    ZIndex = 10
})
Create("UICorner", {CornerRadius = UDim.new(0, 14), Parent = inputBg})

local inputStroke = Create("UIStroke", {Color = CONFIG.Colors.SubText, Transparency = 0.5, Thickness = 2, Parent = inputBg})

Create("ImageLabel", {
    Size = UDim2.new(0, 20, 0, 20),
    Position = UDim2.new(0, 14, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    Image = "rbxassetid://3926307971",
    ImageRectOffset = Vector2.new(84, 284),
    ImageRectSize = Vector2.new(36, 36),
    ImageColor3 = CONFIG.Colors.SubText,
    Parent = inputBg,
    ZIndex = 11
})

local keyInput = Create("TextBox", {
    Name = "KeyInput",
    Size = UDim2.new(1, -55, 1, 0),
    Position = UDim2.new(0, 42, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundTransparency = 1,
    Text = "",
    PlaceholderText = "Enter Key...",
    PlaceholderColor3 = CONFIG.Colors.SubText,
    TextColor3 = CONFIG.Colors.Text,
    Font = Enum.Font.GothamSemibold,
    TextSize = 15,
    ClearTextOnFocus = false,
    Parent = inputBg,
    ZIndex = 11
})

keyInput.Focused:Connect(function()
    Tween(inputStroke, 0.3, nil, nil, {Color = CONFIG.Colors.Primary, Transparency = 0.15})
    Tween(inputBg, 0.3, nil, nil, {BackgroundTransparency = 0.05})
end)
keyInput.FocusLost:Connect(function()
    Tween(inputStroke, 0.3, nil, nil, {Color = CONFIG.Colors.SubText, Transparency = 0.5})
    Tween(inputBg, 0.3, nil, nil, {BackgroundTransparency = 0.2})
end)

--// Status
local statusLbl = Create("TextLabel", {
    Size = UDim2.new(1, -60, 0, 24),
    Position = UDim2.new(0.5, 0, 0, 332),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = CONFIG.Colors.Success,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    Parent = keyFrame,
    ZIndex = 10
})

--// Buttons Container
local btnContainer = Create("Frame", {
    Size = UDim2.new(1, -60, 0, 180),
    Position = UDim2.new(0.5, 0, 0, 370),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Parent = keyFrame,
    ZIndex = 10
})

--// PART 2 BELOW — COPY NEXT--// ═══════════════════════════════════════════════════════
--//  CYRAA HUB — EXECUTOR FRAME (Hidden by default)
--// ═══════════════════════════════════════════════════════
local cyraaFrame = Create("Frame", {
    Name = "CyraaFrame",
    Size = UDim2.new(0, 440, 0, 340),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = CONFIG.Colors.Background,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    Parent = screenGui,
    Visible = false,
    ClipsDescendants = true
})
Create("UICorner", {CornerRadius = UDim.new(0, 24), Parent = cyraaFrame})
Create("UIAspectRatioConstraint", {AspectRatio = 1.29, AspectType = Enum.AspectType.FitWithinMaxSize, DominantAxis = Enum.DominantAxis.Width, Parent = cyraaFrame})
Create("UIStroke", {Color = CONFIG.Colors.Cyraa, Transparency = 0.6, Thickness = 1.8, Parent = cyraaFrame})

local cyAmbient = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Parent = cyraaFrame, ZIndex = 0})
local cyAmbGrad = Create("UIGradient", {
    Color = ColorSequence.new({ColorSequenceKeypoint.new(0, CONFIG.Colors.Cyraa), ColorSequenceKeypoint.new(0.5, CONFIG.Colors.Secondary), ColorSequenceKeypoint.new(1, CONFIG.Colors.Cyraa)}),
    Transparency = NumberSequence.new(0.93, 0.96), Rotation = -45, Parent = cyAmbient
})

-- Cyraa Title
local cyTitle = Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 55),
    Position = UDim2.new(0.5, 0, 0, 35),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "CYRAA HUB",
    TextColor3 = CONFIG.Colors.Text,
    Font = Enum.Font.GothamBlack,
    TextSize = 46,
    Parent = cyraaFrame,
    ZIndex = 10
})
local cyTitleGrad = Create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 80, 255)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(80, 210, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 80, 255))
    }),
    Rotation = 0, Parent = cyTitle
})
spawn(function()
    while cyTitle.Parent do
        Tween(cyTitleGrad, 4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, {Rotation = 180})
        wait(4)
        Tween(cyTitleGrad, 4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, {Rotation = 0})
        wait(4)
    end
end)

Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 22),
    Position = UDim2.new(0.5, 0, 0, 88),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "S C R I P T   E X E C U T O R",
    TextColor3 = CONFIG.Colors.SubText,
    Font = Enum.Font.GothamSemibold,
    TextSize = 12,
    Parent = cyraaFrame,
    ZIndex = 10
})

-- Info box
local infoBox = Create("Frame", {
    Size = UDim2.new(1, -60, 0, 70),
    Position = UDim2.new(0.5, 0, 0, 130),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundColor3 = CONFIG.Colors.Surface,
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    Parent = cyraaFrame,
    ZIndex = 10
})
Create("UICorner", {CornerRadius = UDim.new(0, 14), Parent = infoBox})

Create("TextLabel", {
    Size = UDim2.new(1, -20, 1, -10),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundTransparency = 1,
    Text = "✓ Key validated successfully\n✓ Script loaded and ready\nTap the button below to execute",
    TextColor3 = CONFIG.Colors.Success,
    Font = Enum.Font.GothamSemibold,
    TextSize = 13,
    TextWrapped = true,
    Parent = infoBox,
    ZIndex = 11
})

-- Execute Button Container
local execBtnContainer = Create("Frame", {
    Size = UDim2.new(1, -60, 0, 60),
    Position = UDim2.new(0.5, 0, 0, 225),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Parent = cyraaFrame,
    ZIndex = 10
})

-- Cyraa Footer
Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 20),
    Position = UDim2.new(0.5, 0, 1, -28),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "MAXX HUB → CYRAA HUB  •  Secure Execution",
    TextColor3 = CONFIG.Colors.SubText,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    Parent = cyraaFrame,
    ZIndex = 10
})

--// ═══════════════════════════════════════════════════════
--//  BUTTON FACTORY
--// ═══════════════════════════════════════════════════════
local function MakeButton(name, text, parent, pos, accent, callback)
    local btn = Create("TextButton", {
        Name = name,
        Size = UDim2.new(1, 0, 0, 50),
        Position = pos,
        BackgroundColor3 = CONFIG.Colors.Surface,
        BackgroundTransparency = 0.2,
        Text = text,
        TextColor3 = CONFIG.Colors.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        AutoButtonColor = false,
        Parent = parent,
        ZIndex = 10,
        ClipsDescendants = true
    })
    Create("UICorner", {CornerRadius = UDim.new(0, 14), Parent = btn})
    
    local shine = Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, accent),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, accent)
        }),
        Transparency = NumberSequence.new(0.88, 0.92),
        Rotation = 90, Parent = btn
    })
    
    local stroke = Create("UIStroke", {Color = accent, Transparency = 0.45, Thickness = 1.5, Parent = btn})
    
    if name == "DiscordBtn" then
        Create("ImageLabel", {
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.new(0, 16, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
            Image = "rbxassetid://3926307971",
            ImageRectOffset = Vector2.new(404, 844),
            ImageRectSize = Vector2.new(36, 36),
            ImageColor3 = Color3.new(1, 1, 1),
            Parent = btn, ZIndex = 11
        })
        btn.Text = "   " .. text
    end
    
    btn.MouseEnter:Connect(function()
        Tween(btn, 0.35, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, {Size = UDim2.new(1.02, 0, 0, 52), BackgroundTransparency = 0.05})
        Tween(stroke, 0.3, nil, nil, {Transparency = 0.15})
    end)
    btn.MouseLeave:Connect(function()
        Tween(btn, 0.35, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, {Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 0.2})
        Tween(stroke, 0.3, nil, nil, {Transparency = 0.45})
    end)
    btn.MouseButton1Down:Connect(function(x, y)
        Ripple(btn, Vector2.new(x, y) - btn.AbsolutePosition)
        Tween(btn, 0.1, nil, nil, {Size = UDim2.new(0.98, 0, 0, 48)})
    end)
    btn.MouseButton1Up:Connect(function()
        Tween(btn, 0.3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, {Size = UDim2.new(1, 0, 0, 50)})
    end)
    btn.MouseButton1Click:Connect(function() if callback then callback() end end)
    return btn
end

--// ═══════════════════════════════════════════════════════
--//  CORE LOGIC
--// ═══════════════════════════════════════════════════════
local function ExecuteScript()
    local success, err = pcall(function()
        loadstring(game:HttpGet(CONFIG.ScriptURL))()
    end)
    if not success then
        warn("[CYRAA HUB] Execution error: " .. tostring(err))
    end
end

local function ShowCyraaHub()
    Tween(keyFrame, 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {Position = UDim2.new(0.5, 0, 0.5, -30), BackgroundTransparency = 1})
    for _, d in ipairs(keyFrame:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
            Tween(d, 0.4, nil, nil, {TextTransparency = 1})
        elseif d:IsA("Frame") and d.BackgroundTransparency < 1 and d ~= keyFrame then
            Tween(d, 0.4, nil, nil, {BackgroundTransparency = 1})
        end
    end
    Tween(blurOverlay, 0.5, nil, nil, {BackgroundTransparency = 0.6})
    
    wait(0.5)
    keyFrame.Visible = false
    
    cyraaFrame.Visible = true
    cyraaFrame.Size = UDim2.new(0, 0, 0, 0)
    cyraaFrame.BackgroundTransparency = 1
    Tween(cyraaFrame, 0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Size = UDim2.new(0, 440, 0, 340), BackgroundTransparency = 0.08})
    
    for _, d in ipairs(cyraaFrame:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") then
            local ot = d.TextTransparency
            d.TextTransparency = 1
            Tween(d, 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {TextTransparency = ot}, 0.3)
        elseif d:IsA("Frame") and d.BackgroundTransparency < 1 and d ~= cyraaFrame then
            local ob = d.BackgroundTransparency
            d.BackgroundTransparency = 1
            Tween(d, 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {BackgroundTransparency = ob}, 0.2)
        end
    end
end

local function CheckKey()
    local input = keyInput.Text:gsub("^%s*(.-)%s*$", "%1")
    if input == "" then
        statusLbl.Text = "⚠  Enter your access key"
        statusLbl.TextColor3 = CONFIG.Colors.Warning
        return
    end
    statusLbl.Text = "⏳  Verifying key..."
    statusLbl.TextColor3 = CONFIG.Colors.Secondary
    wait(0.6)
    
    if input == CONFIG.Key then
        statusLbl.Text = "✓  Access granted"
        statusLbl.TextColor3 = CONFIG.Colors.Success
        wait(0.3)
        ShowCyraaHub()
    else
        statusLbl.Text = "✕  Invalid key. Get key from Discord."
        statusLbl.TextColor3 = CONFIG.Colors.Error
        local bp = keyFrame.Position
        for i = 1, 6 do
            keyFrame.Position = bp + UDim2.new(0, math.random(-10, 10), 0, 0)
            RunService.Heartbeat:Wait()
        end
        keyFrame.Position = bp
    end
end

local function GetKey()
    statusLbl.Text = "🔗  discord.gg/nqEUcZm4s"
    statusLbl.TextColor3 = CONFIG.Colors.Secondary
    pcall(function() if setclipboard then setclipboard(CONFIG.DiscordLink) statusLbl.Text = "📋  Copied to clipboard!" end end)
end

local function JoinDiscord()
    statusLbl.Text = "🔗  Copied Discord invite"
    statusLbl.TextColor3 = Color3.fromRGB(88, 101, 242)
    pcall(function() if setclipboard then setclipboard(CONFIG.DiscordLink) end end)
end

--// Key System Buttons
MakeButton("CheckKeyBtn", "🔐  Check Key", btnContainer, UDim2.new(0, 0, 0, 0), CONFIG.Colors.Primary, CheckKey)
MakeButton("GetKeyBtn", "🎁  Get Key", btnContainer, UDim2.new(0, 0, 0, 62), CONFIG.Colors.Secondary, GetKey)
MakeButton("DiscordBtn", "Join Discord", btnContainer, UDim2.new(0, 0, 0, 124), Color3.fromRGB(88, 101, 242), JoinDiscord)

--// Footer
Create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 20),
    Position = UDim2.new(0.5, 0, 1, -26),
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    Text = "discord.gg/nqEUcZm4s  •  MAXX HUB © 2026",
    TextColor3 = CONFIG.Colors.SubText,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    Parent = keyFrame,
    ZIndex = 10
})

--// PART 3 BELOW — COPY NEXT--// ═══════════════════════════════════════════════════════
--//  CYRAA HUB — EXECUTE BUTTON
--// ═══════════════════════════════════════════════════════
local execBtn = Create("TextButton", {
    Name = "ExecuteBtn",
    Size = UDim2.new(1, 0, 0, 54),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = CONFIG.Colors.Cyraa,
    BackgroundTransparency = 0.15,
    Text = "▶  EXECUTE SCRIPT",
    TextColor3 = CONFIG.Colors.Text,
    Font = Enum.Font.GothamBlack,
    TextSize = 17,
    AutoButtonColor = false,
    Parent = execBtnContainer,
    ZIndex = 10,
    ClipsDescendants = true
})
Create("UICorner", {CornerRadius = UDim.new(0, 16), Parent = execBtn})

local execStroke = Create("UIStroke", {Color = CONFIG.Colors.Cyraa, Transparency = 0.3, Thickness = 2, Parent = execBtn})
local execShine = Create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CONFIG.Colors.Cyraa),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, CONFIG.Colors.Secondary)
    }),
    Transparency = NumberSequence.new(0.8, 0.85),
    Rotation = 90, Parent = execBtn
})

execBtn.MouseEnter:Connect(function()
    Tween(execBtn, 0.35, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, {Size = UDim2.new(1.03, 0, 0, 56), BackgroundTransparency = 0.05})
    Tween(execStroke, 0.3, nil, nil, {Transparency = 0.1})
end)
execBtn.MouseLeave:Connect(function()
    Tween(execBtn, 0.35, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, {Size = UDim2.new(1, 0, 0, 54), BackgroundTransparency = 0.15})
    Tween(execStroke, 0.3, nil, nil, {Transparency = 0.3})
end)
execBtn.MouseButton1Down:Connect(function(x, y)
    Ripple(execBtn, Vector2.new(x, y) - execBtn.AbsolutePosition)
    Tween(execBtn, 0.1, nil, nil, {Size = UDim2.new(0.97, 0, 0, 52)})
end)
execBtn.MouseButton1Up:Connect(function()
    Tween(execBtn, 0.3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, {Size = UDim2.new(1, 0, 0, 54)})
end)

execBtn.MouseButton1Click:Connect(function()
    execBtn.Text = "⚡  Executing..."
    execBtn.TextColor3 = CONFIG.Colors.Success
    wait(0.4)
    
    spawn(function()
        ExecuteScript()
    end)
    
    Tween(cyraaFrame, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In, {Size = UDim2.new(0, 0, 0, 0), Rotation = 5})
    Tween(blurOverlay, 0.5, nil, nil, {BackgroundTransparency = 1})
    wait(0.5)
    screenGui:Destroy()
end)

--// ═══════════════════════════════════════════════════════
--//  ANIMATIONS & CONNECTIONS
--// ═══════════════════════════════════════════════════════
keyFrame.Size = UDim2.new(0, 0, 0, 0)
keyFrame.Rotation = -4

wait(0.3)
Tween(keyFrame, 0.9, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Size = UDim2.new(0, 500, 0, 620), Rotation = 0})

for _, child in ipairs(keyFrame:GetDescendants()) do
    if child:IsA("TextLabel") or child:IsA("TextButton") or child:IsA("TextBox") then
        local ot = child.TextTransparency
        child.TextTransparency = 1
        Tween(child, 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {TextTransparency = ot}, 0.4)
    elseif child:IsA("Frame") and child.BackgroundTransparency < 1 and child ~= keyFrame and child ~= pContainer and child ~= ambient then
        local ob = child.BackgroundTransparency
        child.BackgroundTransparency = 1
        Tween(child, 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {BackgroundTransparency = ob}, 0.35)
    end
end

-- Ambient rotations
spawn(function()
    while ambient.Parent do
        Tween(ambGrad, 12, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, {Rotation = ambGrad.Rotation + 180})
        wait(12)
    end
end)
spawn(function()
    while cyAmbient.Parent do
        Tween(cyAmbGrad, 12, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, {Rotation = cyAmbGrad.Rotation + 180})
        wait(12)
    end
end)

-- Stats loops
local lastUp = tick()
local fc = 0
RunService.RenderStepped:Connect(function()
    fc += 1
    local n = tick()
    if n - lastUp >= 0.5 then
        fpsLabel.Text = tostring(math.floor(fc / (n - lastUp)))
        fc = 0
        lastUp = n
        local ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        msLabel.Text = string.format("%.0f", ping) .. " ms"
        msLabel.TextColor3 = ping < 100 and CONFIG.Colors.Success or (ping < 200 and CONFIG.Colors.Warning or CONFIG.Colors.Error)
    end
end)
spawn(function()
    while keyFrame.Parent do
        timeLabel.Text = os.date("%H:%M:%S")
        wait(1)
    end
end)

-- Input
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Return or input.KeyCode == Enum.KeyCode.KeypadEnter then
        if keyInput:IsFocused() then CheckKey() end
    end
end)

print("[MAXX HUB] Loaded | Key: Maxx-Hub-Athena | Discord: nqEUcZm4s")
