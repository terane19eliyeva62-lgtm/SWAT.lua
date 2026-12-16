--[[
    TACTICAL: SWAT SIMULATOR — TRAINING GUI
    Creator: We Have Motives
    Key: zbrox58
    Open: RightShift
    LocalScript -> StarterPlayerScripts
]]

local Players           = game:GetService("Players")
local Workspace         = game:GetService("Workspace")
local UserInputService  = game:GetService("UserInputService")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local CoreGui           = game:GetService("CoreGui")
local Lighting          = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera      = Workspace.CurrentCamera

--==================== SETTINGS ====================--
local KEY_CODE   = "zbrox58"
local TOGGLE_KEY = Enum.KeyCode.RightShift
local AIM_RANGE  = 350

--==================== STATE ====================--
local Features = {
    AimAssist    = false,
    Aimlock      = false,
    ESP          = false,
    Skeleton     = false,
    AimDistance  = false,
    Outfit       = false,
    OutfitIndex  = 1,
}

local Outfits = {
    "SWAT Standard",
    "Tactical Breach",
    "K9 Unit",
    "Riot Control",
}

--==================== SCREEN GUI ====================--
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SWAT_Training_GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = (RunService:IsStudio() and LocalPlayer:WaitForChild("PlayerGui")) or CoreGui

--==================== CAT BUTTON ====================--
local CatBtn = Instance.new("TextButton")
CatBtn.Name = "CatButton"
CatBtn.Size = UDim2.new(0, 60, 0, 60)
CatBtn.Position = UDim2.new(0, 20, 0.5, -30)
CatBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
CatBtn.BorderSizePixel = 0
CatBtn.Text = "🐱"
CatBtn.TextSize = 34
CatBtn.Font = Enum.Font.FredokaOne
CatBtn.TextColor3 = Color3.fromRGB(255, 210, 130)
CatBtn.AutoButtonColor = true
CatBtn.Parent = ScreenGui

local CatCorner = Instance.new("UICorner")
CatCorner.CornerRadius = UDim.new(1, 0)
CatCorner.Parent = CatBtn

local CatStroke = Instance.new("UIStroke")
CatStroke.Color = Color3.fromRGB(255, 180, 80)
CatStroke.Thickness = 2
CatStroke.Parent = CatBtn

--==================== MAIN PANEL ====================--
local Panel = Instance.new("Frame")
Panel.Name = "MainPanel"
Panel.Size = UDim2.new(0, 320, 0, 470)
Panel.Position = UDim2.new(0.5, -160, 0.5, -235)
Panel.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Panel.BorderSizePixel = 0
Panel.Visible = false
Panel.Parent = ScreenGui

local PanelCorner = Instance.new("UICorner")
PanelCorner.CornerRadius = UDim.new(0, 14)
PanelCorner.Parent = Panel

local PanelStroke = Instance.new("UIStroke")
PanelStroke.Color = Color3.fromRGB(255, 180, 80)
PanelStroke.Thickness = 1.5
PanelStroke.Parent = Panel

--==================== HEADER (CAT SHAPE) ====================--
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 66)
Header.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
Header.BorderSizePixel = 0
Header.Parent = Panel

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 14)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -70, 0, 34)
Title.Position = UDim2.new(0, 60, 0, 6)
Title.BackgroundTransparency = 1
Title.Text = "🐱 SWAT TRAINING"
Title.TextColor3 = Color3.fromRGB(255, 210, 130)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, -70, 0, 18)
SubTitle.Position = UDim2.new(0, 60, 0, 38)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "We Have Motives  •  zbrox58"
SubTitle.TextColor3 = Color3.fromRGB(160, 160, 175)
SubTitle.TextSize = 12
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Parent = Header

local CatIcon = Instance.new("TextLabel")
CatIcon.Size = UDim2.new(0, 46, 0, 46)
CatIcon.Position = UDim2.new(0, 8, 0, 10)
CatIcon.BackgroundTransparency = 1
CatIcon.Text = "🐱"
CatIcon.TextSize = 32
CatIcon.Font = Enum.Font.FredokaOne
CatIcon.Parent = Header

--==================== WINDOW BUTTONS ====================--
local function makeWindowButton(text, posX, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 28, 0, 28)
    b.Position = UDim2.new(1, posX, 0, 10)
    b.BackgroundColor3 = color
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.TextSize = 16
    b.Font = Enum.Font.GothamBold
    b.Parent = Header
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    return b
end

local MinBtn   = makeWindowButton("—", -66, Color3.fromRGB(70, 70, 85))
local CloseBtn = makeWindowButton("✕", -34, Color3.fromRGB(200, 60, 60))

--==================== FEATURE LIST ====================--
local ListFrame = Instance.new("Frame")
ListFrame.Name = "FeatureList"
ListFrame.Size = UDim2.new(1, -16, 1, -80)
ListFrame.Position = UDim2.new(0, 8, 0, 72)
ListFrame.BackgroundTransparency = 1
ListFrame.Parent = Panel

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 6)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = ListFrame

--==================== ROW BUILDER ====================--
local function makeRow(nameText)
    local row = Instance.new("Frame")
    row.Name = nameText
    row.Size = UDim2.new(1, 0, 0, 42)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    row.BorderSizePixel = 0
    row.Parent = ListFrame

    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 10)
    rc.Parent = row

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = nameText
    lbl.TextColor3 = Color3.fromRGB(230, 230, 240)
    lbl.TextSize = 14
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 62, 0, 26)
    toggle.Position = UDim2.new(1, -70, 0.5, -13)
    toggle.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    toggle.BorderSizePixel = 0
    toggle.Text = "OFF"
    toggle.TextColor3 = Color3.fromRGB(180, 180, 190)
    toggle.TextSize = 12
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = row

    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = toggle

    return row, lbl, toggle
end

local function setToggle(toggle, state)
    toggle.Text = state and "ON" or "OFF"
    toggle.TextColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 190)
    toggle.BackgroundColor3 = state and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(60, 60, 70)
end

--==================== BUILD ROWS ====================--
local featureButtons = {}

local function addFeatureRow(name, stateKey, callback)
    local row, _, toggle = makeRow(name)
    featureButtons[stateKey] = toggle
    setToggle(toggle, Features[stateKey])
    toggle.MouseButton1Click:Connect(function()
        Features[stateKey] = not Features[stateKey]
        setToggle(toggle, Features[stateKey])
        if callback then callback(Features[stateKey]) end
    end)
    return row
end

addFeatureRow("Aim Assist (NPC)",     "AimAssist")
addFeatureRow("Aimlock (Practice)",   "Aimlock")
addFeatureRow("ESP (Developer)",      "ESP")
addFeatureRow("Skeleton View",        "Skeleton")
addFeatureRow("Aim Distance",         "AimDistance")

-- Outfit row
local outfitRow, outfitLabel, outfitToggle = makeRow("Outfit Changer")
outfitToggle.Text = Outfits[1]
outfitToggle.Size = UDim2.new(0, 120, 0, 26)
outfitToggle.Position = UDim2.new(1, -128, 0.5, -13)
setToggle(outfitToggle, true)
outfitToggle.MouseButton1Click:Connect(function()
    Features.OutfitIndex = Features.OutfitIndex % #Outfits + 1
    outfitToggle.Text = Outfits[Features.OutfitIndex]
end)

--==================== DRAGGING ====================--
local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragStart, startPos

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
           or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos  = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

makeDraggable(Panel, Header)
makeDraggable(CatBtn, CatBtn)

--==================== WINDOW BUTTON EVENTS ====================--
MinBtn.MouseButton1Click:Connect(function()
    Panel.Visible = false
end)

CloseBtn.MouseButton1Click:Connect(function()
    Panel.Visible = false
    CatBtn.Visible = true
end)

--==================== CAT BUTTON OPEN ====================--
local function openPanel()
    Panel.Visible = true
end

CatBtn.MouseButton1Click:Connect(openPanel)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == TOGGLE_KEY then
        Panel.Visible = not Panel.Visible
    end
end)

--==================== KEY SYSTEM ====================--
local unlocked = false

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 260, 0, 130)
KeyFrame.Position = UDim2.new(0.5, -130, 0.5, -65)
KeyFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
KeyFrame.BorderSizePixel = 0
KeyFrame.Visible = true
KeyFrame.Parent = ScreenGui

local kc = Instance.new("UICorner")
kc.CornerRadius = UDim.new(0, 12)
kc.Parent = KeyFrame

local ks = Instance.new("UIStroke")
ks.Color = Color3.fromRGB(255, 180, 80)
ks.Thickness = 1.5
ks.Parent = KeyFrame

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.Position = UDim2.new(0, 0, 0, 6)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "🐱 ENTER KEY"
KeyTitle.TextColor3 = Color3.fromRGB(255, 210, 130)
KeyTitle.TextSize = 18
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -40, 0, 40)
KeyBox.Position = UDim2.new(0, 20, 0, 50)
KeyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
KeyBox.BorderSizePixel = 0
KeyBox.PlaceholderText = "Key..."
KeyBox.Text = ""
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.TextSize = 16
KeyBox.Font = Enum.Font.GothamSemibold
KeyBox.Parent = KeyFrame

local kc2 = Instance.new("UICorner")
kc2.CornerRadius = UDim.new(0, 8)
kc2.Parent = KeyBox

local Submit = Instance.new("TextButton")
Submit.Size = UDim2.new(0, 100, 0, 30)
Submit.Position = UDim2.new(0.5, -50, 0, 96)
Submit.BackgroundColor3 = Color3.fromRGB(255, 180, 80)
Submit.BorderSizePixel = 0
Submit.Text = "UNLOCK"
Submit.TextColor3 = Color3.fromRGB(20, 20, 20)
Submit.TextSize = 14
Submit.Font = Enum.Font.GothamBold
Submit.Parent = KeyFrame

local sc = Instance.new("UICorner")
sc.CornerRadius = UDim.new(0, 8)
sc.Parent = Submit

Submit.MouseButton1Click:Connect(function()
    if KeyBox.Text == KEY_CODE then
        unlocked = true
        KeyFrame.Visible = false
        CatBtn.Visible = true
    else
        KeyBox.Text = ""
        KeyBox.PlaceholderText = "Wrong key!"
    end
end)

CatBtn.Visible = false
Panel.Visible = false

--==================== NPC COLLECTION ====================--
local function isNPC(model)
    if not model or not model:IsA("Model") then return false end
    if model == LocalPlayer.Character then return false end
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    return humanoid ~= nil and humanoid.Health > 0
end

local function getNPCs()
    local list = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and isNPC(obj) then
            table.insert(list, obj)
        end
    end
    return list
end

--==================== AIM ASSIST DATA ====================--
local function getClosestNPC()
    local closest, dist = nil, AIM_RANGE
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil, 0 end
    local root = char.HumanoidRootPart

    for _, npc in ipairs(getNPCs()) do
        local head = npc:FindFirstChild("Head")
        if head then
            local d = (root.Position - head.Position).Magnitude
            if d < dist then
                closest, dist = npc, d
            end
        end
    end
    return closest, dist
end

--==================== AIMBOT LOOP ====================--
RunService.RenderStepped:Connect(function()
    if not unlocked then return end
    if not (Features.AimAssist or Features.Aimlock) then return end

    local npc, dist = getClosestNPC()
    if not npc then return end

    local head = npc:FindFirstChild("Head")
    if not head then return end

    local targetCFrame = CFrame.new(Camera.CFrame.Position, head.Position)

    if Features.Aimlock then
        Camera.CFrame = targetCFrame
    elseif Features.AimAssist then
        Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 0.25)
    end
end)

--==================== ESP & SKELETON DRAWING ====================--
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "SWAT_ESP"
ESPFolder.Parent = ScreenGui

local Drawing = Drawing or nil  -- Studio fallback uses ScreenGui

local ESPObjects = {}

local function clearESP()
    for _, obj in pairs(ESPObjects) do
        if typeof(obj) == "Instance" and obj.Parent then
            obj:Destroy()
        elseif typeof(obj) == "table" and obj.Remove then
            obj:Remove()
        end
    end
    ESPObjects = {}
end

local function isNPCVisibleToCamera(npc)
    local head = npc:FindFirstChild("Head")
    if not head then return false end
    local origin = Camera.CFrame.Position
    local dir = (head.Position - origin)
    local ray = Ray.new(origin, dir)
    local ignore = {LocalPlayer.Character, npc}
    local hit = Workspace:FindPartOnRayWithIgnoreList(ray, ignore)
    return hit == nil
end

-- ESP box / distance
local function drawESP(npc, dist)
    local head = npc:FindFirstChild("Head")
    local hrp  = npc:FindFirstChild("HumanoidRootPart")
    if not head or not hrp then return end
    if not isNPCVisibleToCamera(npc) then return end

    local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
    if not onScreen then return end

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 120, 0, 22)
    label.Position = UDim2.new(0, screenPos.X - 60, 0, screenPos.Y - 40)
    label.BackgroundTransparency = 1
    label.Text = string.format("[%s] %dm", npc.Name, math.floor(dist))
    label.TextColor3 = Color3.fromRGB(0, 255, 140)
    label.TextSize = 13
    label.Font = Enum.Font.GothamBold
    label.Parent = ESPFolder
    table.insert(ESPObjects, label)
end

-- Skeleton drawing (simple R15/R6 joints)
local function drawSkeleton(npc)
    local parts = {}
    for _, name in ipairs({"Head", "UpperTorso", "LowerTorso", "Torso",
        "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
        "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg"}) do
        local p = npc:FindFirstChild(name)
        if p and p:IsA("BasePart") then
            table.insert(parts, p)
        end
    end
    if #parts < 2 then return end

    for i = 1, #parts - 1 do
        local a, b = parts[i], parts[i + 1]
        local aPos, aOn = Camera:WorldToViewportPoint(a.Position)
        local bPos, bOn = Camera:WorldToViewportPoint(b.Position)
        if aOn and bOn then
            local line = Instance.new("Frame")
            line.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
            line.BorderSizePixel = 0
            local a2 = Vector2.new(aPos.X, aPos.Y)
            local b2 = Vector2.new(bPos.X, bPos.Y)
            local diff = b2 - a2
            local length = diff.Magnitude
            local angle = math.deg(math.atan2(diff.Y, diff.X))
            line.Size = UDim2.new(0, length, 0, 2)
            line.Position = UDim2.new(0, a2.X, 0, a2.Y)
            line.AnchorPoint = Vector2.new(0, 0.5)
            line.Rotation = angle
            line.Parent = ESPFolder
            table.insert(ESPObjects, line)
        end
    end
end

-- Distance only
local function drawDistance(npc, dist)
    local head = npc:FindFirstChild("Head")
    if not head then return end
    local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
    if not onScreen then return end

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 80, 0, 18)
    lbl.Position = UDim2.new(0, pos.X - 40, 0, pos.Y - 55)
    lbl.BackgroundTransparency = 1
    lbl.Text = string.format("%d m", math.floor(dist))
    lbl.TextColor3 = Color3.fromRGB(255, 200, 60)
    lbl.TextSize = 13
    lbl.Font = Enum.Font.GothamBold
    lbl.Parent = ESPFolder
    table.insert(ESPObjects, lbl)
end

-- Main ESP update loop
RunService.Heartbeat:Connect(function()
    if not unlocked then return end
    if not (Features.ESP or Features.Skeleton or Features.AimDistance) then
        if #ESPObjects > 0 then clearESP() end
        return
    end
    clearESP()

    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart

    for _, npc in ipairs(getNPCs()) do
        local head = npc:FindFirstChild("Head")
        if head then
            local dist = (root.Position - head.Position).Magnitude
            if Features.ESP then
                drawESP(npc, dist)
            elseif Features.AimDistance then
                drawDistance(npc, dist)
            end
            if Features.Skeleton then
                drawSkeleton(npc)
            end
        end
    end
end)

--==================== OUTFIT CHANGER ====================--
local OutfitBodyColors = {
    { -- SWAT Standard
        Head   = Color3.fromRGB(240, 200, 160),
        Torso  = Color3.fromRGB(30, 30, 35),
        Arms   = Color3.fromRGB(30, 30, 35),
        Legs   = Color3.fromRGB(30, 30, 35),
    },
    { -- Tactical Breach
        Head   = Color3.fromRGB(240, 200, 160),
        Torso  = Color3.fromRGB(60, 60, 40),
        Arms   = Color3.fromRGB(60, 60, 40),
        Legs   = Color3.fromRGB(40, 40, 30),
    },
    { -- K9 Unit
        Head   = Color3.fromRGB(200, 160, 120),
        Torso  = Color3.fromRGB(80, 50, 30),
        Arms   = Color3.fromRGB(80, 50, 30),
        Legs   = Color3.fromRGB(50, 30, 20),
    },
    { -- Riot Control
        Head   = Color3.fromRGB(230, 230, 230),
        Torso  = Color3.fromRGB(20, 20, 20),
        Arms   = Color3.fromRGB(20, 20, 20),
        Legs   = Color3.fromRGB(20, 20, 20),
    },
}

local function applyOutfit()
    local char = LocalPlayer.Character
    if not char then return end
    local colors = OutfitBodyColors[Features.OutfitIndex]
    if not colors then return end

    local function paint(name, color)
        local p = char:FindFirstChild(name)
        if p and p:IsA("BasePart") then
            p.Color = color
        end
    end

    paint("Head", colors.Head)
    paint("UpperTorso", colors.Torso)
    paint("LowerTorso", colors.Torso)
    paint("Torso", colors.Torso)
    paint("LeftUpperArm", colors.Arms)
    paint("RightUpperArm", colors.Arms)
    paint("LeftLowerArm", colors.Arms)
    paint("RightLowerArm", 
