-- ============================================================
-- CLAN HUB PAGES (MODIFICADO) - CON TRACERS ROJOS Y LOGO
-- + INTRO CON MÚSICA (ID: 98839453510161)
-- ============================================================

repeat task.wait() until game:IsLoaded()
local Players,RunService,UIS,TS,Lighting,HS = game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TweenService"),game:GetService("Lighting"),game:GetService("HttpService")
local LP = Players.LocalPlayer
local NS,CS = 60,30
local LAGGER_SPEED = 15
local LAGGER_SPEED_2 = 8
local CARRY_LAG_SPEED = 8
local speedMode,antiRagdollEnabled,infJumpEnabled = false,false,false
local holdJumpEnabled = false
local laggerToggled = false
local lagger2Toggled = false
local carryLagToggled = false
local medusaCounterEnabled = false
local batCounterEnabled = false
local unwalkEnabled = false
local medusaDebounce,medusaLastUsed,dropActive = false,0,false
local autoLeftEnabled,autoRightEnabled = false,false
local autoLeftSetVisual,autoRightSetVisual = nil,nil
local speedLabel = nil
local speedIndicatorGradient = nil
local autoBatEnabled = false
local autoSwingEnabled = true
local autoBatSetVisual = nil
local autoBatEquippedThisRun = false
local _autoBatTarget = nil
local _autoBatLastScan = 0
local resetAutoBatMotion = nil
local AUTO_BAT_SPEED,AUTO_BAT_VERT_SPEED,AUTO_BAT_DIST,AUTO_BAT_HEIGHT,AUTO_BAT_V_OFF,AUTO_BAT_TURN_SPEED,AUTO_BAT_MAX_TURN_RATE = 58,52,-2.8,4.75,1,285,28
local setBatCounterVisual = nil
local startBatCounter,stopBatCounter
local antiLagEnabled = false
local removeAccessoriesEnabled = false
local antiLagDescConn = nil
local stretchRezEnabled = false
local stretchRezConn = nil
local setStretchRezVisual = nil
local unwalkSavedAnimate = nil
local _anyKeyListening = false
local autoTPEnabled = false
local autoTPHeight = 20
local autoTPConn = nil
local setAutoTPVisual = nil
local cursedResetRemote = nil
local CURSED_RESET_GUID = "f888ee6e-c86d-46e1-93d7-0639d6635d42"
local lagFloatingBtn = nil
local galaxyModeEnabled = false
local pinkModeEnabled = false
local setGalaxyVisual = nil
local setPinkVisual = nil

-- ============================================================
-- INTRO CON MÚSICA (con tu ID)
-- ============================================================
local playIntro = true
local selectedMusic = "Music 1"
local MUSIC_IDS = {
    ["Music 1"] = {id = "rbxassetid://98839453510161", startPos = 0},
    ["Music 2"] = {id = "rbxassetid://9120268680", startPos = 0}, -- Cambia por otro si quieres
}

local function showIntro()
    if not playIntro then return end
    local introSG = Instance.new("ScreenGui")
    introSG.Name = "CLAN_Intro"
    introSG.ResetOnSpawn = false
    introSG.DisplayOrder = 9999
    introSG.IgnoreGuiInset = true
    pcall(function() introSG.Parent = game:GetService("CoreGui") end)
    if not introSG.Parent then
        introSG.Parent = LP:WaitForChild("PlayerGui")
    end

    local bg = Instance.new("Frame", introSG)
    bg.Size = UDim2.new(1,0,1,0)
    bg.BackgroundColor3 = Color3.fromRGB(0,0,0)
    bg.BackgroundTransparency = 0
    bg.BorderSizePixel = 0

    local snd = Instance.new("Sound", bg)
    local mInfo = MUSIC_IDS[selectedMusic] or MUSIC_IDS["Music 1"]
    snd.SoundId = mInfo.id
    snd.Volume = 1
    snd.Looped = false
    pcall(function()
        snd.TimePosition = mInfo.startPos or 0
        snd:Play()
    end)

    local leftTxt = Instance.new("TextLabel", introSG)
    leftTxt.Size = UDim2.new(0.5,-8,0,60)
    leftTxt.Position = UDim2.new(-1.2,0,0.5,-45)
    leftTxt.BackgroundTransparency = 1
    leftTxt.Text = "CLAN"
    leftTxt.TextColor3 = Color3.fromRGB(255,255,255)
    leftTxt.Font = Enum.Font.GothamBlack
    leftTxt.TextSize = 6
    leftTxt.TextXAlignment = Enum.TextXAlignment.Right
    leftTxt.ZIndex = 4
    leftTxt.TextStrokeTransparency = 0.5
    leftTxt.TextStrokeColor3 = Color3.fromRGB(200,200,200)

    local rightTxt = Instance.new("TextLabel", introSG)
    rightTxt.Size = UDim2.new(0.5,-8,0,60)
    rightTxt.Position = UDim2.new(1.2,0,0.5,-45)
    rightTxt.BackgroundTransparency = 1
    rightTxt.Text = "HUB"
    rightTxt.TextColor3 = Color3.fromRGB(255,255,255)
    rightTxt.Font = Enum.Font.GothamBlack
    rightTxt.TextSize = 6
    rightTxt.TextXAlignment = Enum.TextXAlignment.Left
    rightTxt.ZIndex = 4
    rightTxt.TextStrokeTransparency = 0.5
    rightTxt.TextStrokeColor3 = Color3.fromRGB(200,200,200)

    local underline = Instance.new("Frame", introSG)
    underline.Size = UDim2.new(0,0,0,2)
    underline.Position = UDim2.new(0.5,0,0.5,28)
    underline.BackgroundColor3 = Color3.fromRGB(255,255,255)
    underline.BorderSizePixel = 0
    underline.ZIndex = 4

    local subTxt = Instance.new("TextLabel", introSG)
    subTxt.Size = UDim2.new(1,0,0,20)
    subTxt.Position = UDim2.new(0,0,0.5,36)
    subTxt.BackgroundTransparency = 1
    subTxt.Text = "discord.gg/envyhub"
    subTxt.TextColor3 = Color3.fromRGB(180,180,180)
    subTxt.Font = Enum.Font.GothamBold
    subTxt.TextSize = 13
    subTxt.TextXAlignment = Enum.TextXAlignment.Center
    subTxt.TextTransparency = 1
    subTxt.ZIndex = 4

    -- Animaciones
    TweenService:Create(leftTxt,  TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0,0,0.5,-45), TextSize = 36}):Play()
    TweenService:Create(rightTxt, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0.5,8,0.5,-45), TextSize = 36}):Play()
    task.wait(0.6)
    local lw = 280
    TweenService:Create(underline, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0,lw,0,2), Position = UDim2.new(0.5,-lw/2,0.5,28)}):Play()
    TweenService:Create(subTxt,    TweenInfo.new(0.4), {TextTransparency = 0}):Play()

    task.wait(10)

    TweenService:Create(leftTxt,  TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(-1.2,0,0.5,-45), TextSize = 6}):Play()
    TweenService:Create(rightTxt, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(1.2,0,0.5,-45), TextSize = 6}):Play()
    TweenService:Create(subTxt,    TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TweenService:Create(bg,        TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
    task.wait(0.45)
    pcall(function() snd:Stop() end)
    introSG:Destroy()
end

-- ============================================================
-- TRACERS (AGREGADO DESDE AXONIC HUB)
-- ============================================================
local tracersEnabled = false
local tracerLines = {}

local function clearTracers()
    for _, line in pairs(tracerLines) do
        pcall(function() line:Remove() end)
    end
    tracerLines = {}
end

local function updateTracers()
    if not tracersEnabled then
        clearTracers()
        return
    end

    if not Drawing then
        return
    end

    local camera = workspace.CurrentCamera
    local char = LP.Character
    local myHRP = char and char:FindFirstChild("HumanoidRootPart")
    if not myHRP or not camera then
        clearTracers()
        return
    end

    local validKeys = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local tHRP = plr.Character:FindFirstChild("HumanoidRootPart")
            if tHRP then
                validKeys[tostring(plr.UserId)] = {plr = plr, hrp = tHRP}
            end
        end
    end

    for key, line in pairs(tracerLines) do
        if not validKeys[key] then
            pcall(function() line:Remove() end)
            tracerLines[key] = nil
        end
    end

    local screenSize = camera.ViewportSize
    local fromX = screenSize.X / 2
    local fromY = screenSize.Y

    for key, data in pairs(validKeys) do
        local tPos, onScreen = camera:WorldToViewportPoint(data.hrp.Position)
        if onScreen then
            local line = tracerLines[key]
            if not line and Drawing then
                line = Drawing.new("Line")
                line.Thickness = 2
                line.Color = Color3.fromRGB(255,0,0)
                line.Transparency = 0.7
                line.Visible = true
                tracerLines[key] = line
            end
            if line then
                line.From = Vector2.new(fromX, fromY)
                line.To = Vector2.new(tPos.X, tPos.Y)
                line.Visible = true
            end
        else
            local line = tracerLines[key]
            if line then
                line.Visible = false
            end
        end
    end
end

RunService.Heartbeat:Connect(updateTracers)

-- ============================================================
-- BAT V2 - VARIABLES Y FUNCIONES
-- ============================================================
local batV2Toggled = false
local batV2Conn = nil
local batV2PrevAutoRotate = nil
local batV2HitCD = false
local BAT_V2_SWING_CD = 0.35
local BAT_V2_HIT_DIST = 8
local BAT_V2_SPEED = 56
local setBatV2Visual = nil
local setBatV2FloatingVisual = nil

local BAT_V2_LIST = {
    "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", 
    "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap", 
    "Nuclear Slap", "Galaxy Slap", "Glitched Slap"
}

local function findBatV2()
    local char = LP.Character
    if not char then return nil end
    
    for _, name in ipairs(BAT_V2_LIST) do
        local t = char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, name in ipairs(BAT_V2_LIST) do
            local t = bp:FindFirstChild(name)
            if t and t:IsA("Tool") then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(t) end) end
                return t
            end
        end
    end
    
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then
            return ch
        end
    end
    
    return nil
end

local function trySwingV2()
    if batV2HitCD then return end
    batV2HitCD = true
    pcall(function()
        local char = LP.Character
        if char then
            local bat = findBatV2()
            if bat then
                if bat.Parent ~= char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then pcall(function() hum:EquipTool(bat) end) end
                end
                pcall(function() bat:Activate() end)
            end
        end
    end)
    task.delay(BAT_V2_SWING_CD, function() batV2HitCD = false end)
end

local function getClosestTargetV2()
    local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not root then return nil, math.huge end
    
    local closest, minDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if tRoot and hum and hum.Health > 0 then
                local dist = (tRoot.Position - root.Position).Magnitude
                if dist < minDist then 
                    minDist = dist
                    closest = tRoot
                end
            end
        end
    end
    return closest, minDist
end

local function startBatV2()
    if batV2Conn then return end
    
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        if batV2PrevAutoRotate == nil then batV2PrevAutoRotate = hum.AutoRotate end
        hum.AutoRotate = false
    end
    
    batV2Conn = RunService.RenderStepped:Connect(function()
        if not batV2Toggled then return end
        
        local char = LP.Character
        if not char then return end
        
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        
        if not char:FindFirstChildOfClass("Tool") then
            local bat = findBatV2()
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end
        
        local target, targetDist = getClosestTargetV2()
        if not target then return end
        
        local myPos = root.Position
        local targetPos = target.Position
        
        local direction = targetPos - myPos
        local flatDir = Vector3.new(direction.X, 0, direction.Z)
        if flatDir.Magnitude > 0 then flatDir = flatDir.Unit else flatDir = Vector3.zero end
        
        local desiredHeight = targetPos.Y + 3.7
        local yVel = (desiredHeight - myPos.Y) * 19.5
        if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
        yVel = math.clamp(yVel, -70, 110)
        
        local desiredVel = Vector3.new(flatDir.X * BAT_V2_SPEED, yVel, flatDir.Z * BAT_V2_SPEED)
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
        
        local toTarget = targetPos - myPos
        if toTarget.Magnitude > 0.1 then
            local goalCF = CFrame.lookAt(myPos, targetPos)
            local diffCF = root.CFrame:Inverse() * goalCF
            local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
            rx = math.clamp(rx, -2.5, 2.5)
            ry = math.clamp(ry, -2.5, 2.5)
            rz = math.clamp(rz, -2.5, 2.5)
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
        end
        
        if targetDist <= BAT_V2_HIT_DIST then trySwingV2() end
    end)
end

local function stopBatV2()
    if batV2Conn then
        batV2Conn:Disconnect()
        batV2Conn = nil
    end
    
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if root then
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
    
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.AutoRotate = (batV2PrevAutoRotate == nil) and true or batV2PrevAutoRotate
        hum.PlatformStand = false
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end
    
    batV2HitCD = false
end

local function toggleBatV2()
    batV2Toggled = not batV2Toggled
    if batV2Toggled then
        if autoBatEnabled then
            autoBatEnabled = false
            disableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(false) end
        end
        startBatV2()
    else
        stopBatV2()
    end
    saveConfig()
    return batV2Toggled
end

-- ============================================================
-- RESTO DEL CÓDIGO ORIGINAL (ESP, GALAXY, PINK, ETC)
-- ============================================================
local rotatingStrokes = {}
local floatingStrokes = {}

local ROSA_BORDE = Color3.fromRGB(255, 255, 255)
local camera = workspace.CurrentCamera
local C_ACCENT = Color3.fromRGB(255, 255, 255)
local C_WHITE = Color3.fromRGB(255, 255, 255)
local ESP_ENABLED = false
local ESP_REFRESH_RATE = 0.5
local espConns = {}
local espObjects = {}
local setEspVisual = nil

local function createESP(plr)
    if plr == LP then return end
    if not plr.Character then return end
    
    local char = plr.Character
    local root = char:FindFirstChild("HumanoidRootPart")
    local head = char:FindFirstChild("Head")
    if not root or not head then return end
    
    if char:FindFirstChild("CLAN_ESP_Box") then return end
    if char:FindFirstChild("CLAN_ESP_Name") then return end
    
    local box = Instance.new("BoxHandleAdornment")
    box.Name = "CLAN_ESP_Box"
    box.Adornee = root
    box.Size = Vector3.new(4, 6, 2)
    box.Color3 = C_ACCENT
    box.Transparency = 0.45
    box.ZIndex = 10
    box.AlwaysOnTop = true
    box.Parent = char
    
    local bb = Instance.new("BillboardGui")
    bb.Name = "CLAN_ESP_Name"
    bb.Adornee = head
    bb.Size = UDim2.new(0, 100, 0, 25)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.AlwaysOnTop = true
    bb.Parent = char
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = plr.DisplayName
    lbl.TextColor3 = C_WHITE
    lbl.Font = Enum.Font.Bangers
    lbl.TextScaled = true
    lbl.TextStrokeTransparency = 0.5
    lbl.TextStrokeColor3 = C_ACCENT
    lbl.Parent = bb
    
    espObjects[plr] = {box = box, billboard = bb}
end

local function removeESP(plr)
    local objs = espObjects[plr]
    if objs then
        if objs.box and objs.box.Parent then objs.box:Destroy() end
        if objs.billboard and objs.billboard.Parent then objs.billboard:Destroy() end
        espObjects[plr] = nil
    end
    if plr.Character then
        local box = plr.Character:FindFirstChild("CLAN_ESP_Box")
        local name = plr.Character:FindFirstChild("CLAN_ESP_Name")
        if box then box:Destroy() end
        if name then name:Destroy() end
    end
end

local function enableESP()
    ESP_ENABLED = true
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            if plr.Character then
                pcall(function() createESP(plr) end)
            end
            local conn = plr.CharacterAdded:Connect(function()
                task.wait(0.1)
                if ESP_ENABLED then
                    pcall(function() createESP(plr) end)
                end
            end)
            table.insert(espConns, conn)
        end
    end
    
    local conn = Players.PlayerAdded:Connect(function(plr)
        if plr == LP then return end
        local charConn = plr.CharacterAdded:Connect(function()
            task.wait(0.1)
            if ESP_ENABLED then
                pcall(function() createESP(plr) end)
            end
        end)
        table.insert(espConns, charConn)
    end)
    table.insert(espConns, conn)
end

local function disableESP()
    ESP_ENABLED = false
    for _, conn in ipairs(espConns) do
        if conn and conn.Connected then
            conn:Disconnect()
        end
    end
    espConns = {}
    
    for plr, _ in pairs(espObjects) do
        removeESP(plr)
    end
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Character then
            pcall(function() removeESP(plr) end)
        end
    end
end

local function enableGalaxyMode()
    galaxyModeEnabled = true
    if pinkModeEnabled then
        pinkModeEnabled = false
        if setPinkVisual then setPinkVisual(false) end
        for _, v in pairs(Lighting:GetChildren()) do
            if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("SunRaysEffect") then
                v:Destroy()
            end
        end
    end
    
    local sky = Instance.new("Sky")
    sky.Name = "CLANGalaxySky"
    sky.Parent = Lighting
    sky.SkyboxBk = "rbxassetid://159454299"
    sky.SkyboxDn = "rbxassetid://159454296"
    sky.SkyboxFt = "rbxassetid://159454293"
    sky.SkyboxLf = "rbxassetid://159454286"
    sky.SkyboxRt = "rbxassetid://159454300"
    sky.SkyboxUp = "rbxassetid://159454288"
    
    Lighting.ClockTime = 0
    Lighting.Brightness = 2
    Lighting.FogEnd = 100000
    Lighting.Ambient = Color3.fromRGB(120, 0, 255)
    Lighting.OutdoorAmbient = Color3.fromRGB(90, 0, 180)
    
    local atmosphere = Instance.new("Atmosphere")
    atmosphere.Name = "CLANGalaxyAtmosphere"
    atmosphere.Parent = Lighting
    atmosphere.Density = 0.25
    atmosphere.Offset = 0
    atmosphere.Color = Color3.fromRGB(120, 0, 255)
    atmosphere.Decay = Color3.fromRGB(80, 0, 120)
    atmosphere.Glare = 0.2
    atmosphere.Haze = 1
end

local function disableGalaxyMode()
    galaxyModeEnabled = false
    local sky = Lighting:FindFirstChild("CLANGalaxySky")
    if sky then sky:Destroy() end
    local atmosphere = Lighting:FindFirstChild("CLANGalaxyAtmosphere")
    if atmosphere then atmosphere:Destroy() end
    Lighting.ClockTime = 14
    Lighting.Brightness = 1
    Lighting.FogEnd = 100000
    Lighting.Ambient = Color3.fromRGB(0, 0, 0)
    Lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
end

local function enablePinkMode()
    pinkModeEnabled = true
    if galaxyModeEnabled then
        galaxyModeEnabled = false
        if setGalaxyVisual then setGalaxyVisual(false) end
        local sky = Lighting:FindFirstChild("CLANGalaxySky")
        if sky then sky:Destroy() end
        local atmosphere = Lighting:FindFirstChild("CLANGalaxyAtmosphere")
        if atmosphere then atmosphere:Destroy() end
    end
    
    for _, v in pairs(Lighting:GetChildren()) do
        if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("SunRaysEffect") then
            if v.Name ~= "CLANGalaxySky" and v.Name ~= "CLANGalaxyAtmosphere" then
                v:Destroy()
            end
        end
    end
    
    Lighting.ClockTime = 17.8
    Lighting.Brightness = 3
    Lighting.ExposureCompensation = 0.25
    Lighting.ShadowSoftness = 0.15
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    Lighting.FogColor = Color3.fromRGB(255, 255, 255)
    Lighting.FogStart = 0
    Lighting.FogEnd = 650
    
    local Sky = Instance.new("Sky")
    Sky.Name = "CLANPinkSky"
    Sky.Parent = Lighting
    Sky.SkyboxBk = "rbxassetid://271042516"
    Sky.SkyboxDn = "rbxassetid://271077243"
    Sky.SkyboxFt = "rbxassetid://271042556"
    Sky.SkyboxLf = "rbxassetid://271042310"
    Sky.SkyboxRt = "rbxassetid://271042467"
    Sky.SkyboxUp = "rbxassetid://271077958"
    
    local Atmosphere = Instance.new("Atmosphere")
    Atmosphere.Name = "CLANPinkAtmosphere"
    Atmosphere.Parent = Lighting
    Atmosphere.Color = Color3.fromRGB(255, 255, 255)
    Atmosphere.Decay = Color3.fromRGB(255, 255, 255)
    Atmosphere.Density = 0.45
    Atmosphere.Offset = 0.1
    Atmosphere.Glare = 0.3
    Atmosphere.Haze = 2
    
    local Bloom = Instance.new("BloomEffect")
    Bloom.Name = "CLANPinkBloom"
    Bloom.Parent = Lighting
    Bloom.Intensity = 0.4
    Bloom.Size = 42
    Bloom.Threshold = 0.8
    
    local ColorCorrection = Instance.new("ColorCorrectionEffect")
    ColorCorrection.Name = "CLANPinkColorCorrection"
    ColorCorrection.Parent = Lighting
    ColorCorrection.Brightness = 0.05
    ColorCorrection.Contrast = 0.1
    ColorCorrection.Saturation = 0.2
    ColorCorrection.TintColor = Color3.fromRGB(255, 255, 255)
    
    local Rays = Instance.new("SunRaysEffect")
    Rays.Name = "CLANPinkRays"
    Rays.Parent = Lighting
    Rays.Intensity = 0.03
    Rays.Spread = 0.15
end

local function disablePinkMode()
    pinkModeEnabled = false
    local sky = Lighting:FindFirstChild("CLANPinkSky")
    if sky then sky:Destroy() end
    local atmosphere = Lighting:FindFirstChild("CLANPinkAtmosphere")
    if atmosphere then atmosphere:Destroy() end
    local bloom = Lighting:FindFirstChild("CLANPinkBloom")
    if bloom then bloom:Destroy() end
    local cc = Lighting:FindFirstChild("CLANPinkColorCorrection")
    if cc then cc:Destroy() end
    local rays = Lighting:FindFirstChild("CLANPinkRays")
    if rays then rays:Destroy() end
    Lighting.ClockTime = 14
    Lighting.Brightness = 1
    Lighting.FogEnd = 100000
    Lighting.FogColor = Color3.fromRGB(192, 192, 192)
    Lighting.Ambient = Color3.fromRGB(0, 0, 0)
    Lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
    Lighting.ExposureCompensation = 0
    Lighting.ShadowSoftness = 0.2
end

-- BLACKLIST
task.spawn(function()
	local BLACKLIST_URL="https://pastebin.com/2zLUXv2K"
	pcall(function() HS.HttpEnabled=true end)
	local function httpGet(url)
		local methods={
			function() return game:HttpGet(url) end,
			function() return HS:GetAsync(url) end,
			function() return syn.request({Url=url,Method="GET"}).Body end,
			function() return http_request({Url=url,Method="GET"}).Body end,
			function() return request({Url=url,Method="GET"}).Body end
		}
		for _,method in ipairs(methods) do
			local ok,result=pcall(method)
			if ok and result then return result end
		end
		return nil
	end
	while task.wait(3) do
		pcall(function()
			local response=httpGet(BLACKLIST_URL)
			if response and string.find(response,tostring(LP.UserId),1,true) then
				LP:Kick("You have been removed for cheating, please remove any cheats to play | CODE: BAC-1633")
				task.wait(999999)
			end
		end)
	end
end)

pcall(function()
	if hookfunction and newcclosure then
		local oldFire
		oldFire=hookfunction(Instance.new("RemoteEvent").FireServer,newcclosure(function(self,...)
			if not cursedResetRemote and typeof(self)=="Instance" and self:IsA("RemoteEvent") and self.Name:sub(1,3)=="RE/" then cursedResetRemote=self end
			return oldFire(self,...)
		end))
	end
end)

task.spawn(function()
	task.wait(2)
	if cursedResetRemote then return end
	for _,desc in ipairs(game:GetDescendants()) do
		if desc:IsA("RemoteEvent") and desc.Name:sub(1,3)=="RE/" then cursedResetRemote=desc;break end
	end
end)

local function cursedInstaReset()
	if not cursedResetRemote then
		for _,desc in ipairs(game:GetDescendants()) do
			if desc:IsA("RemoteEvent") and desc.Name:sub(1,3)=="RE/" then cursedResetRemote=desc;break end
		end
	end
	if not cursedResetRemote then return end
	local character=LP.Character
	local humanoid=character and character:FindFirstChildOfClass("Humanoid")
	if humanoid and humanoid.Health<=0 then pcall(function() cursedResetRemote:FireServer(CURSED_RESET_GUID,LP,"balloon") end);return end
	local resetDetected=false
	local conns={}
	if humanoid then
		table.insert(conns,humanoid.Died:Connect(function() resetDetected=true end))
		table.insert(conns,humanoid:GetPropertyChangedSignal("Health"):Connect(function() if humanoid.Health<=0 then resetDetected=true end end))
	end
	if character then table.insert(conns,character.AncestryChanged:Connect(function(_,parent) if not parent then resetDetected=true end end)) end
	task.spawn(function()
		for _=1,50 do
			if resetDetected then break end
			pcall(function() cursedResetRemote:FireServer(CURSED_RESET_GUID,LP,"balloon") end)
			task.wait()
		end
		for _,conn in ipairs(conns) do pcall(function() conn:Disconnect() end) end
	end)
end

local KB = {
	SpeedToggle ={kb=Enum.KeyCode.Q,gp=nil},
	LaggerToggle={kb=Enum.KeyCode.R,gp=nil},
	CarryLagToggle={kb=Enum.KeyCode.V,gp=nil},
	AutoBat     ={kb=Enum.KeyCode.E,gp=nil},
	TPFloor     ={kb=Enum.KeyCode.F,gp=nil},
	DropBrainrot={kb=Enum.KeyCode.X,gp=nil},
	InstaReset  ={kb=Enum.KeyCode.T,gp=nil},
	GuiHide     ={kb=Enum.KeyCode.LeftControl,gp=nil},
	AutoLeft    ={kb=Enum.KeyCode.Z,gp=nil},
	AutoRight   ={kb=Enum.KeyCode.C,gp=nil}
}

local AP_L1,AP_L2 = Vector3.new(-476.47,-6.28,92.73),Vector3.new(-483.12,-4.95,94.81)
local AP_R1,AP_R2 = Vector3.new(-476.16,-6.52,25.62),Vector3.new(-483.06,-5.03,25.48)
local Steal = {
	AutoStealEnabled=false,StealRadius=60,StealDuration=1.4,
	Data={}
}
local isStealing = false
local stealStartTime = nil
local Conns = {autoSteal=nil,antiRag=nil,batCounter=nil,anchor={},progress=nil}
local MEDUSA_COOLDOWN = 25
local batCounterDebounce = false
local progressRadLbl,progressFill,progressPct
local modeValLbl
local lastMoveDir = Vector3.new(0,0,0)
local MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
	[Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true}

local function getActiveMoveSpeed()
	if laggerToggled then return LAGGER_SPEED end
	if lagger2Toggled then return LAGGER_SPEED_2 end
	if carryLagToggled then return CARRY_LAG_SPEED end
	if speedMode then return CS end
	return NS
end
local function getAutoPathSpeed()
	if laggerToggled then return LAGGER_SPEED end
	if lagger2Toggled then return LAGGER_SPEED_2 end
	if carryLagToggled then return CARRY_LAG_SPEED end
	return NS
end
local function isRagdollState(hum)
	if not hum then return true end
	local st=hum:GetState()
	return hum.PlatformStand or st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown
end

local function isMyPlotByName(plotName)
	local plots=workspace:FindFirstChild("Plots")
	if not plots then return false end
	local plot=plots:FindFirstChild(plotName)
	if not plot then return false end
	local sign=plot:FindFirstChild("PlotSign")
	if sign then
		local yb=sign:FindFirstChild("YourBase")
		if yb and yb:IsA("BillboardGui") then
			return yb.Enabled==true
		end
	end
	return false
end
local function resetProgressBar()
	if progressPct then progressPct.Text="0%" end
	if progressFill then progressFill.Size=UDim2.new(0,0,1,0) end
end
local function findNearestPrompt()
	local char=LP.Character;if not char then return nil end
	local root=char:FindFirstChild("HumanoidRootPart");if not root then return nil end
	local plots=workspace:FindFirstChild("Plots");if not plots then return nil end
	local nearest,dist=nil,math.huge
	for _,plot in ipairs(plots:GetChildren()) do
		if isMyPlotByName(plot.Name) then continue end
		local pods=plot:FindFirstChild("AnimalPodiums");if not pods then continue end
		for _,pod in ipairs(pods:GetChildren()) do
			local base=pod:FindFirstChild("Base")
			local sp=base and base:FindFirstChild("Spawn")
			if sp then
				local d=(sp.Position-root.Position).Magnitude
				if d<=Steal.StealRadius and d<dist then
					local att=sp:FindFirstChild("PromptAttachment")
					if att then
						for _,prompt in ipairs(att:GetChildren()) do
							if prompt:IsA("ProximityPrompt") and prompt.ActionText:find("Steal") then
								nearest,dist=prompt,d
							end
						end
					end
				end
			end
		end
	end
	return nearest
end
local function executeSteal(prompt)
	if isStealing then return end
	if not Steal.Data[prompt] then
		Steal.Data[prompt]={hold={},trigger={},ready=true}
		if getconnections then
			for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do if c.Function then table.insert(Steal.Data[prompt].hold,c.Function) end end
			for _,c in ipairs(getconnections(prompt.Triggered)) do if c.Function then table.insert(Steal.Data[prompt].trigger,c.Function) end end
		end
	end
	local data=Steal.Data[prompt];if not data.ready then return end
	data.ready=false;isStealing=true;stealStartTime=tick()
	if Conns.progress then Conns.progress:Disconnect() end
	Conns.progress=RunService.Heartbeat:Connect(function()
		if not isStealing then Conns.progress:Disconnect();Conns.progress=nil;return end
		local prog=math.clamp((tick()-stealStartTime)/Steal.StealDuration,0,1)
		if progressFill then progressFill.Size=UDim2.new(prog,0,1,0) end
		if progressPct then progressPct.Text=math.floor(prog*100).."%" end
	end)
	task.spawn(function()
		for _,fn in ipairs(data.hold) do task.spawn(fn) end
		task.wait(Steal.StealDuration)
		for _,fn in ipairs(data.trigger) do task.spawn(fn) end
		if Conns.progress then Conns.progress:Disconnect();Conns.progress=nil end
		resetProgressBar()
		data.ready=true;isStealing=false
	end)
end
local function startAutoSteal()
	if Conns.autoSteal then return end
	Conns.autoSteal=RunService.Heartbeat:Connect(function()
		if not Steal.AutoStealEnabled or isStealing then return end
		local p=findNearestPrompt();if p then executeSteal(p) end
	end)
end
local function stopAutoSteal()
	if Conns.autoSteal then Conns.autoSteal:Disconnect();Conns.autoSteal=nil end
	if Conns.progress then Conns.progress:Disconnect();Conns.progress=nil end
	isStealing=false;resetProgressBar()
end

RunService.Stepped:Connect(function()
	for _,p in ipairs(Players:GetPlayers()) do
		if p~=LP and p.Character then
			for _,part in ipairs(p.Character:GetDescendants()) do
				if part:IsA("BasePart") then part.CanCollide=false end
			end
		end
	end
end)

RunService.RenderStepped:Connect(function()
	local char=LP.Character;if not char then return end
	local hum=char:FindFirstChildOfClass("Humanoid")
	local hrp=char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then return end
	
	if isRagdollState(hum) then lastMoveDir=Vector3.new(0,0,0);return end
	if not autoBatEnabled and not autoLeftEnabled and not autoRightEnabled and not batV2Toggled then
		local md=hum.MoveDirection
		local spd=getActiveMoveSpeed()
		if md.Magnitude>0 then
			lastMoveDir=md
			hrp.Velocity=Vector3.new(md.X*spd,hrp.Velocity.Y,md.Z*spd)
		elseif antiRagdollEnabled and lastMoveDir.Magnitude>0 then
			local anyHeld=false
			for key in pairs(MOVE_KEYS) do if UIS:IsKeyDown(key) then anyHeld=true;break end end
			if anyHeld then hrp.Velocity=Vector3.new(lastMoveDir.X*spd,hrp.Velocity.Y,lastMoveDir.Z*spd) end
		end
	end
	if speedLabel then 
		local spd = hrp and Vector3.new(hrp.Velocity.X,0,hrp.Velocity.Z).Magnitude or 0
		speedLabel.Text=string.format("%.1f",spd)
	end
end)

local alConn,arConn=nil,nil
local alPhase,arPhase=1,1
local function stopAutoLeft()
	if alConn then alConn:Disconnect();alConn=nil end;alPhase=1
	local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end
	if autoLeftSetVisual then autoLeftSetVisual(false) end
end
local function stopAutoRight()
	if arConn then arConn:Disconnect();arConn=nil end;arPhase=1
	local char=LP.Character;if char then local h=char:FindFirstChildOfClass("Humanoid");if h then h:Move(Vector3.zero,false) end end
	if autoRightSetVisual then autoRightSetVisual(false) end
end
local function startAutoLeft()
	if alConn then alConn:Disconnect() end;alPhase=1
	alConn=RunService.Heartbeat:Connect(function()
		if not autoLeftEnabled then return end
		local char=LP.Character;if not char then return end
		local hrp=char:FindFirstChild("HumanoidRootPart")
		local hum=char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then return end
		if isRagdollState(hum) then hum:Move(Vector3.zero,false);return end
		local spd=getAutoPathSpeed()
		if alPhase==1 then
			local tgt=Vector3.new(AP_L1.X,hrp.Position.Y,AP_L1.Z)
			if (tgt-hrp.Position).Magnitude<1 then
				alPhase=2
				local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
				hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
				return
			end
			local d=AP_L1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
			hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
		elseif alPhase==2 then
			local tgt=Vector3.new(AP_L2.X,hrp.Position.Y,AP_L2.Z)
			if (tgt-hrp.Position).Magnitude<1 then
				hum:Move(Vector3.zero,false);hrp.AssemblyLinearVelocity=Vector3.zero
				autoLeftEnabled=false;if alConn then alConn:Disconnect();alConn=nil end
				alPhase=1;if autoLeftSetVisual then autoLeftSetVisual(false) end;return
			end
			local d=AP_L2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
			hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
		end
	end)
end
local function startAutoRight()
	if arConn then arConn:Disconnect() end;arPhase=1
	arConn=RunService.Heartbeat:Connect(function()
		if not autoRightEnabled then return end
		local char=LP.Character;if not char then return end
		local hrp=char:FindFirstChild("HumanoidRootPart")
		local hum=char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then return end
		if isRagdollState(hum) then hum:Move(Vector3.zero,false);return end
		local spd=getAutoPathSpeed()
		if arPhase==1 then
			local tgt=Vector3.new(AP_R1.X,hrp.Position.Y,AP_R1.Z)
			if (tgt-hrp.Position).Magnitude<1 then
				arPhase=2
				local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
				hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
				return
			end
			local d=AP_R1-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
			hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
		elseif arPhase==2 then
			local tgt=Vector3.new(AP_R2.X,hrp.Position.Y,AP_R2.Z)
			if (tgt-hrp.Position).Magnitude<1 then
				hum:Move(Vector3.zero,false);hrp.AssemblyLinearVelocity=Vector3.zero
				autoRightEnabled=false;if arConn then arConn:Disconnect();arConn=nil end
				arPhase=1;if autoRightSetVisual then autoRightSetVisual(false) end;return
			end
			local d=AP_R2-hrp.Position;local mv=Vector3.new(d.X,0,d.Z).Unit
			hum:Move(mv,false);hrp.AssemblyLinearVelocity=Vector3.new(mv.X*spd,hrp.AssemblyLinearVelocity.Y,mv.Z*spd)
		end
	end)
end

local function setupSpeedIndicator(char)
	local head=char:WaitForChild("Head",5);if not head then return end
	local bb=Instance.new("BillboardGui",head)
	bb.Name="CLANSpeedIndicator"
	bb.Size=UDim2.new(0,100,0,28);bb.StudsOffset=Vector3.new(0,2.2,0);bb.AlwaysOnTop=true
	
	local bgFrame=Instance.new("Frame",bb)
	bgFrame.Size=UDim2.new(1,0,1,0);bgFrame.BackgroundColor3=Color3.fromRGB(0,0,0)
	bgFrame.BackgroundTransparency=0.4;bgFrame.BorderSizePixel=0
	Instance.new("UICorner",bgFrame).CornerRadius=UDim.new(0,6)
	
	local indicatorStroke = Instance.new("UIStroke",bgFrame)
	indicatorStroke.Color = ROSA_BORDE
	indicatorStroke.Thickness = 2
	indicatorStroke.Transparency = 0.2
	indicatorStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	
	speedIndicatorGradient = Instance.new("UIGradient",indicatorStroke)
	speedIndicatorGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, ROSA_BORDE),
		ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(1, ROSA_BORDE)
	})
	speedIndicatorGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.7),
		NumberSequenceKeypoint.new(0.4, 0),
		NumberSequenceKeypoint.new(0.6, 0),
		NumberSequenceKeypoint.new(1, 0.7)
	})
	table.insert(rotatingStrokes, speedIndicatorGradient)
	
	speedLabel=Instance.new("TextLabel",bgFrame)
	speedLabel.Size=UDim2.new(1,-4,1,-4);speedLabel.Position=UDim2.new(0,2,0,2)
	speedLabel.BackgroundTransparency=1
	speedLabel.Text="0.0";speedLabel.TextColor3=Color3.fromRGB(255,255,255)
	speedLabel.Font=Enum.Font.GothamBold;speedLabel.TextScaled=true
	speedLabel.TextStrokeTransparency=0;speedLabel.TextStrokeColor3=Color3.fromRGB(0,0,0)
end

-- ============================================================
-- ANTI-RAGDOLL MEJORADO (tomado del script "clan hub dueling")
-- ============================================================
local function startAntiRagdoll()
	if Conns.antiRag then return end
	
	Conns.antiRag = RunService.Heartbeat:Connect(function()
		if not antiRagdollEnabled then
			stopAntiRagdoll()
			return
		end
		
		local char = LP.Character
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local root = char:FindFirstChild("HumanoidRootPart")
		if not hum or not root then return end
		
		local state = hum:GetState()
		local endTime = LP:GetAttribute("RagdollEndTime")
		local ragdolled = state == Enum.HumanoidStateType.Physics
		              or state == Enum.HumanoidStateType.Ragdoll
		              or state == Enum.HumanoidStateType.FallingDown
		              or (endTime and (endTime - workspace:GetServerTimeNow()) > 0)
		
		if ragdolled then
			pcall(function()
				LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow())
			end)
			
			for _, d in ipairs(char:GetDescendants()) do
				if d:IsA("BallSocketConstraint") or (d:IsA("Attachment") and d.Name:find("RagdollAttachment")) then
					d:Destroy()
				end
			end
			
			for _, obj in ipairs(char:GetDescendants()) do
				if obj:IsA("Motor6D") and not obj.Enabled then
					obj.Enabled = true
				end
			end
			
			if hum.Health > 0 then
				hum.PlatformStand = false
				hum.AutoRotate = true
				hum:ChangeState(Enum.HumanoidStateType.Running)
			end
			
			workspace.CurrentCamera.CameraSubject = hum
			root.Anchored = false
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end
	end)
end

local function stopAntiRagdoll()
	if Conns.antiRag then
		Conns.antiRag:Disconnect()
		Conns.antiRag = nil
	end
end
-- ============================================================

UIS.JumpRequest:Connect(function()
	if not infJumpEnabled then return end
	local char = LP.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if root then
		root.Velocity = Vector3.new(root.Velocity.X, 55, root.Velocity.Z)
	end
end)

RunService.Heartbeat:Connect(function()
	if not holdJumpEnabled then return end
	local char = LP.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	local hum2 = char:FindFirstChildOfClass("Humanoid")
	local jumpHeld = UIS:IsKeyDown(Enum.KeyCode.Space) or (hum2 and hum2.Jump == true)
	if jumpHeld and root.Velocity.Y < 30 then
		root.Velocity = Vector3.new(root.Velocity.X, 55, root.Velocity.Z)
	end
	if root.Velocity.Y < -120 then
		root.Velocity = Vector3.new(root.Velocity.X, -120, root.Velocity.Z)
	end
end)

local function startUnwalk()
	local c=LP.Character;if not c then return end
	local hum=c:FindFirstChildOfClass("Humanoid")
	if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end
	local anim=c:FindFirstChild("Animate")
	if anim then unwalkSavedAnimate=anim:Clone();anim:Destroy() end
end
local function stopUnwalk()
	local c=LP.Character
	if c and unwalkSavedAnimate then 
		local newAnim = unwalkSavedAnimate:Clone()
		newAnim.Parent=c
		unwalkSavedAnimate=nil 
	end
end

local _wfConns={}
local function runDrop()
	if dropActive then return end
	if autoBatEnabled then
		autoBatEnabled=false
		if resetAutoBatMotion then resetAutoBatMotion() end
		if autoBatSetVisual then autoBatSetVisual(false) end
	end
	if batV2Toggled then
		toggleBatV2()
		if setBatV2Visual then setBatV2Visual(false) end
		if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
	end
	dropActive=true
	local colConn=RunService.Stepped:Connect(function()
		if not dropActive then return end
		for _,p in ipairs(Players:GetPlayers()) do
			if p~=LP and p.Character then
				for _,part in ipairs(p.Character:GetChildren()) do
					if part:IsA("BasePart") then part.CanCollide=false end
				end
			end
		end
	end)
	table.insert(_wfConns,colConn)
	local flingThread=coroutine.create(function()
		while dropActive do
			RunService.Heartbeat:Wait()
			local c=LP.Character
			local root=c and c:FindFirstChild("HumanoidRootPart")
			if not root then break end
			local vel=root.Velocity
			root.Velocity=vel*10000+Vector3.new(0,10000,0)
			RunService.RenderStepped:Wait()
			if root and root.Parent then root.Velocity=vel end
			RunService.Stepped:Wait()
			if root and root.Parent then root.Velocity=vel+Vector3.new(0,0.1,0) end
		end
	end)
	table.insert(_wfConns,flingThread)
	coroutine.resume(flingThread)
	task.delay(0.1,function()
		dropActive=false
		for _,c in ipairs(_wfConns) do
			if typeof(c)=="RBXScriptConnection" then c:Disconnect()
			elseif type(c)=="thread" then pcall(coroutine.close,c) end
		end
		_wfConns={}
	end)
end

local function doAutoTPDown(force)
	local char=LP.Character;if not char then return end
	local hrp=char:FindFirstChild("HumanoidRootPart");if not hrp then return end
	local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end
	if not force then
		if hum2.FloorMaterial~=Enum.Material.Air then return end
		if hrp.Position.Y<autoTPHeight then return end
	end
	local tpPos = CFrame.new(hrp.Position.X, -7.00, hrp.Position.Z)
	local _, yaw, _ = hrp.CFrame:ToEulerAnglesYXZ()
	tpPos = tpPos * CFrame.Angles(0, yaw, 0)
	hrp.CFrame = tpPos
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
end
local function startAutoTP()
	if autoTPConn then task.cancel(autoTPConn);autoTPConn=nil end
	autoTPConn=task.spawn(function()
		while autoTPEnabled do
			task.wait(0.15)
			pcall(function() doAutoTPDown(false) end)
		end
	end)
end
local function stopAutoTP()
	autoTPEnabled=false
	if autoTPConn then task.cancel(autoTPConn);autoTPConn=nil end
end
local function runTPFloor()
	pcall(function() doAutoTPDown(true) end)
end

local defLightBrightness,defLightClock,defLightAmbient
local function enableStretchRez()
	stretchRezEnabled=true
	workspace.CurrentCamera.FieldOfView=107
	if stretchRezConn then stretchRezConn:Disconnect() end
	stretchRezConn=RunService.RenderStepped:Connect(function()
		if not stretchRezEnabled then stretchRezConn:Disconnect();stretchRezConn=nil;return end
		workspace.CurrentCamera.FieldOfView=107
	end)
end
local function disableStretchRez()
	stretchRezEnabled=false
	if stretchRezConn then stretchRezConn:Disconnect();stretchRezConn=nil end
	workspace.CurrentCamera.FieldOfView=70
end
local function applyAntiLagDerender(obj)
	pcall(function()
		if obj:IsA("Accessory") or obj:IsA("Hat") then obj:Destroy()
		elseif obj:IsA("BasePart") then obj.Material=Enum.Material.Plastic;obj.Reflectance=0;obj.CastShadow=false
		elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency=1
		elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then obj.Enabled=false
		elseif obj:IsA("AnimationController") or obj:IsA("Animator") then
			for _,t in ipairs(obj:GetPlayingAnimationTracks()) do pcall(function() t:Stop(0) end) end
		end
	end)
end
local function enableAntiLag()
	removeAccessoriesEnabled=true
	antiLagEnabled=true
	defLightBrightness=defLightBrightness or Lighting.Brightness
	defLightClock=defLightClock or Lighting.ClockTime
	defLightAmbient=defLightAmbient or Lighting.OutdoorAmbient
	Lighting.GlobalShadows=false;Lighting.FogEnd=1e10;Lighting.Brightness=1
	Lighting.EnvironmentDiffuseScale=0;Lighting.EnvironmentSpecularScale=0
	for _,e in pairs(Lighting:GetChildren()) do
		pcall(function()
			if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then e.Enabled=false end
		end)
	end
	for _,obj in ipairs(workspace:GetDescendants()) do applyAntiLagDerender(obj) end
	if antiLagDescConn then antiLagDescConn:Disconnect() end
	antiLagDescConn=workspace.DescendantAdded:Connect(function(obj)
		if removeAccessoriesEnabled then applyAntiLagDerender(obj) end
	end)
end
local function disableAntiLag()
	removeAccessoriesEnabled=false
	antiLagEnabled=false
	if antiLagDescConn then antiLagDescConn:Disconnect();antiLagDescConn=nil end
	pcall(function()
		if defLightBrightness then Lighting.Brightness=defLightBrightness end
		if defLightClock then Lighting.ClockTime=defLightClock end
		if defLightAmbient then Lighting.OutdoorAmbient=defLightAmbient end
		Lighting.ExposureCompensation=0
	end)
end

local function findMedusa()
	local c=LP.Character;if not c then return nil end
	for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") then local n=t.Name:lower();if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end
	local bp=LP:FindFirstChild("Backpack")
	if bp then for _,t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then local n=t.Name:lower();if n:find("medusa") or n:find("head") or n:find("stone") then return t end end end end
	return nil
end
local function useMedusaCounter()
	if medusaDebounce then return end;if tick()-medusaLastUsed<MEDUSA_COOLDOWN then return end
	local c=LP.Character;if not c then return end;medusaDebounce=true
	local med=findMedusa();if not med then medusaDebounce=false;return end
	if med.Parent~=c then local hum2=c:FindFirstChildOfClass("Humanoid");if hum2 then hum2:EquipTool(med) end end
	pcall(function() med:Activate() end);medusaLastUsed=tick();medusaDebounce=false
end
local function onAnchorChanged(part)
	return part:GetPropertyChangedSignal("Anchored"):Connect(function()
		if part.Anchored and part.Transparency==1 then useMedusaCounter() end
	end)
end
local function setupMedusa(char)
	for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end;Conns.anchor={}
	if not char then return end
	for _,part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end end
	table.insert(Conns.anchor,char.DescendantAdded:Connect(function(part)
		if part:IsA("BasePart") then table.insert(Conns.anchor,onAnchorChanged(part)) end
	end))
end
local function stopMedusaCounter()
	for _,c in pairs(Conns.anchor) do pcall(function() c:Disconnect() end) end;Conns.anchor={}
end

local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}
local function findBatForCounter()
	local c=LP.Character;if not c then return nil end
	local bp=LP:FindFirstChildOfClass("Backpack")
	for _,name in ipairs(BAT_COUNTER_SLAP_LIST) do
		local t=c:FindFirstChild(name) or (bp and bp:FindFirstChild(name));if t then return t end
	end
	for _,ch in ipairs(c:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end
	if bp then for _,ch in ipairs(bp:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end end
	return nil
end
local function swingBatForCounter(bat,char)
	local hum2=char:FindFirstChildOfClass("Humanoid")
	if bat.Parent~=char then if hum2 then pcall(function() hum2:EquipTool(bat) end) end;task.wait(0.05) end
	local remote=bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
	if remote and remote:IsA("RemoteEvent") then
		pcall(function() remote:FireServer() end);task.wait(0.15);pcall(function() remote:FireServer() end)
	else pcall(function() bat:Activate() end);task.wait(0.15);pcall(function() bat:Activate() end) end
end
startBatCounter=function()
	if Conns.batCounter then return end
	Conns.batCounter=RunService.Heartbeat:Connect(function()
		if not batCounterEnabled then return end
		if batCounterDebounce then return end
		local char=LP.Character;if not char then return end
		local hum2=char:FindFirstChildOfClass("Humanoid");if not hum2 then return end
		local st=hum2:GetState()
		if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown then
			batCounterDebounce=true
			task.spawn(function()
				local bat=findBatForCounter()
				if bat then swingBatForCounter(bat,char) end
				task.wait(0.5);batCounterDebounce=false
			end)
		end
	end)
end
stopBatCounter=function()
	if Conns.batCounter then Conns.batCounter:Disconnect();Conns.batCounter=nil end
	batCounterDebounce=false
end

local function getAutoBatTarget()
	local root=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	if not root then return nil end
	local now=tick()
	if now-_autoBatLastScan<=0.1 and _autoBatTarget and _autoBatTarget.Parent then
		local hum=_autoBatTarget.Parent:FindFirstChildOfClass("Humanoid")
		if hum and hum.Health>0 then return _autoBatTarget end
	end
	_autoBatLastScan=now
	_autoBatTarget=nil
	local closest,minDist=nil,math.huge
	for _,plr in ipairs(Players:GetPlayers()) do
		if plr~=LP and plr.Character then
			local tRoot=plr.Character:FindFirstChild("HumanoidRootPart")
			local hum=plr.Character:FindFirstChildOfClass("Humanoid")
			if tRoot and hum and hum.Health>0 then
				local dist=(tRoot.Position-root.Position).Magnitude
				if dist<minDist then minDist=dist;closest=tRoot end
			end
		end
	end
	_autoBatTarget=closest
	return _autoBatTarget
end
resetAutoBatMotion=function()
	local char=LP.Character
	local hrp=char and char:FindFirstChild("HumanoidRootPart")
	local hum=char and char:FindFirstChildOfClass("Humanoid")
	if hrp then hrp.AssemblyLinearVelocity=hrp.AssemblyLinearVelocity*0.3;hrp.AssemblyAngularVelocity=Vector3.zero end
	if hum then hum.AutoRotate=true end
end
local _autoTPWasEnabled=false
local function enableAutoBat()
	if autoLeftEnabled then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;stopAutoLeft() end
	if autoRightEnabled then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;stopAutoRight() end
	if batV2Toggled then
		toggleBatV2()
		if setBatV2Visual then setBatV2Visual(false) end
		if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
	end
	if autoTPEnabled then _autoTPWasEnabled=true;stopAutoTP();if setAutoTPVisual then setAutoTPVisual(false) end else _autoTPWasEnabled=false end
	autoBatEquippedThisRun=false
	autoBatEnabled=true
end
local function disableAutoBat()
	autoBatEnabled=false
	autoBatEquippedThisRun=false
	local char=LP.Character
	if char then
		local hum2=char:FindFirstChildOfClass("Humanoid")
		if hum2 then hum2.AutoRotate=true end
	end
	if resetAutoBatMotion then resetAutoBatMotion() end
	if _autoTPWasEnabled then
		_autoTPWasEnabled=false;autoTPEnabled=true
		if setAutoTPVisual then setAutoTPVisual(true) end;startAutoTP()
	end
end
local function queueAutoLeftStart()
	autoLeftEnabled=true
	if autoRightEnabled then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;stopAutoRight() end
	if autoBatEnabled then disableAutoBat();if autoBatSetVisual then autoBatSetVisual(false) end end
	if batV2Toggled then
		toggleBatV2()
		if setBatV2Visual then setBatV2Visual(false) end
		if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
	end
	startAutoLeft()
end
local function queueAutoRightStart()
	autoRightEnabled=true
	if autoLeftEnabled then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;stopAutoLeft() end
	if autoBatEnabled then disableAutoBat();if autoBatSetVisual then autoBatSetVisual(false) end end
	if batV2Toggled then
		toggleBatV2()
		if setBatV2Visual then setBatV2Visual(false) end
		if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
	end
	startAutoRight()
end
local function queueAutoBatStart()
	if autoLeftEnabled then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;stopAutoLeft() end
	if autoRightEnabled then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;stopAutoRight() end
	if batV2Toggled then
		toggleBatV2()
		if setBatV2Visual then setBatV2Visual(false) end
		if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
	end
	enableAutoBat()
end
local function queueBatV2Start()
	if autoLeftEnabled then autoLeftEnabled=false;if autoLeftSetVisual then autoLeftSetVisual(false) end;stopAutoLeft() end
	if autoRightEnabled then autoRightEnabled=false;if autoRightSetVisual then autoRightSetVisual(false) end;stopAutoRight() end
	if autoBatEnabled then disableAutoBat();if autoBatSetVisual then autoBatSetVisual(false) end end
	local result = toggleBatV2()
	if setBatV2Visual then setBatV2Visual(result) end
	if setBatV2FloatingVisual then setBatV2FloatingVisual(result) end
end

RunService.Heartbeat:Connect(function()
	if not autoBatEnabled then return end
	local char=LP.Character
	local hum=char and char:FindFirstChildOfClass("Humanoid")
	local root=char and char:FindFirstChild("HumanoidRootPart")
	if not root or not hum then return end
	if not autoBatEquippedThisRun then
		autoBatEquippedThisRun=true
		if not char:FindFirstChildOfClass("Tool") then
			local bp=LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack")
			local bpBat=bp and bp:FindFirstChild("Bat")
			if bpBat then pcall(function() hum:EquipTool(bpBat) end) end
		end
	end
	local target=getAutoBatTarget()
	if target then
		local targetVel=target.AssemblyLinearVelocity
		local aimTargetPos=target.Position+(targetVel*math.clamp(targetVel.Magnitude/130,0.05,0.15))+Vector3.new(0,AUTO_BAT_V_OFF,0)
		hum.AutoRotate=false
		local look=aimTargetPos-root.Position
		local flatLook=Vector3.new(look.X,0,look.Z)
		if look.Magnitude>0.01 and flatLook.Magnitude>0.01 then
			local targetYaw=math.deg(math.atan2(-flatLook.X,-flatLook.Z))
			local yawDelta=(targetYaw-root.Orientation.Y+180)%360-180
			local targetPitch=math.deg(math.atan2(look.Y,flatLook.Magnitude))
			local pitchDelta=(targetPitch-root.Orientation.X+180)%360-180
			local yawRate=math.clamp(math.rad(yawDelta)*AUTO_BAT_TURN_SPEED,-AUTO_BAT_MAX_TURN_RATE,AUTO_BAT_MAX_TURN_RATE)
			local pitchRate=math.clamp(math.rad(pitchDelta)*AUTO_BAT_TURN_SPEED,-AUTO_BAT_MAX_TURN_RATE,AUTO_BAT_MAX_TURN_RATE)
			local yawRad=math.rad(root.Orientation.Y)
			local rightAxis=Vector3.new(math.cos(yawRad),0,-math.sin(yawRad))
			root.AssemblyAngularVelocity=Vector3.new(0,yawRate,0)+(rightAxis*pitchRate)
		else
			root.AssemblyAngularVelocity=Vector3.zero
		end
		local dir=look.Magnitude>0.01 and look.Unit or Vector3.zero
		local standPos=aimTargetPos-(dir*AUTO_BAT_DIST)+Vector3.new(0,AUTO_BAT_HEIGHT,0)
		local moveDir=standPos-root.Position
		local hDir=Vector3.new(moveDir.X,0,moveDir.Z)
		local hVel=hDir.Magnitude>0.1 and hDir.Unit*AUTO_BAT_SPEED or Vector3.zero
		local vVel=math.abs(moveDir.Y)>0.1 and Vector3.new(0,math.sign(moveDir.Y)*AUTO_BAT_VERT_SPEED,0) or Vector3.new(0,-2,0)
		root.AssemblyLinearVelocity=hVel+vVel
		if hDir.Magnitude>0.5 then hum:Move(hDir.Unit,false) end
	else
		hum.AutoRotate=true
		root.AssemblyAngularVelocity=Vector3.zero
	end
	if autoSwingEnabled then
		local bat=char:FindFirstChild("Bat")
		if bat and bat:IsA("Tool") then
			bat:Activate()
		end
	end
end)

LP.CharacterAdded:Connect(function(char)
	task.wait(0.5)
	setupSpeedIndicator(char)
	if medusaCounterEnabled then setupMedusa(char) end
	if batCounterEnabled then startBatCounter() end
	if unwalkEnabled then task.wait(0.5);startUnwalk() end
end)
if LP.Character then setupSpeedIndicator(LP.Character) end

-- ============================================================
-- FUNCIONES DE GUARDADO Y CARGA (MODIFICADAS)
-- ============================================================
local function saveConfig()
	local function ks(e) return {kb=e.kb and e.kb.Name or nil,gp=e.gp and e.gp.Name or nil} end
	local cfg={
		normalSpeed=NS,carrySpeed=CS,laggerSpeed=LAGGER_SPEED,laggerSpeed2=LAGGER_SPEED_2,carryLagSpeed=CARRY_LAG_SPEED,
		speedToggleKey=ks(KB.SpeedToggle),laggerToggleKey=ks(KB.LaggerToggle),carryLagToggleKey=ks(KB.CarryLagToggle),
		autoBatKey=ks(KB.AutoBat),tpFloorKey=ks(KB.TPFloor),dropBrainrotKey=ks(KB.DropBrainrot),
		instaResetKey=ks(KB.InstaReset),guiHideKey=ks(KB.GuiHide),autoLeftKey=ks(KB.AutoLeft),autoRightKey=ks(KB.AutoRight),
		grabRadius=Steal.StealRadius,stealDuration=Steal.StealDuration,
		antiRagdoll=antiRagdollEnabled,autoStealEnabled=Steal.AutoStealEnabled,
		infiniteJump=infJumpEnabled,holdJump=holdJumpEnabled,medusaCounter=medusaCounterEnabled,
		batCounter=batCounterEnabled,
		carryMode=speedMode,laggerMode=laggerToggled,lagger2Mode=lagger2Toggled,carryLagMode=carryLagToggled,
		autoBat=autoBatEnabled,autoSwing=autoSwingEnabled,
		unwalkEnabled=unwalkEnabled,
		antiLag=antiLagEnabled,stretchRez=stretchRezEnabled,
		autoTPEnabled=autoTPEnabled,autoTPHeight=autoTPHeight,
		espEnabled=ESP_ENABLED,
		galaxyMode=galaxyModeEnabled,pinkMode=pinkModeEnabled,
		batV2=batV2Toggled,
		uiLocked=globalLocked,
		floatingPanelPos = floatingPanelFrame and {X = floatingPanelFrame.Position.X.Offset, Y = floatingPanelFrame.Position.Y.Offset} or nil,
		tracersEnabled = tracersEnabled,
		playIntro = playIntro,
		selectedMusic = selectedMusic,
	}
	if writefile then pcall(function() writefile("CLAN_config.json",HS:JSONEncode(cfg)) end) end
end

local function loadConfig()
	if not isfile or not isfile("CLAN_config.json") then return end
	local ok, cfg = pcall(function() return HS:JSONDecode(readfile("CLAN_config.json")) end)
	if not ok or not cfg then return end
	
	if cfg.normalSpeed then NS = cfg.normalSpeed end
	if cfg.carrySpeed then CS = cfg.carrySpeed end
	if cfg.laggerSpeed then LAGGER_SPEED = cfg.laggerSpeed end
	if cfg.laggerSpeed2 then LAGGER_SPEED_2 = cfg.laggerSpeed2 end
	if cfg.carryLagSpeed then CARRY_LAG_SPEED = cfg.carryLagSpeed end
	if cfg.grabRadius then Steal.StealRadius = cfg.grabRadius end
	if cfg.stealDuration then Steal.StealDuration = cfg.stealDuration end
	if cfg.autoTPHeight then autoTPHeight = cfg.autoTPHeight end
	if cfg.autoSwing ~= nil then autoSwingEnabled = cfg.autoSwing end
	if cfg.tracersEnabled ~= nil then tracersEnabled = cfg.tracersEnabled end
	if cfg.playIntro ~= nil then playIntro = cfg.playIntro end
	if cfg.selectedMusic then selectedMusic = cfg.selectedMusic end
	
	if cfg.antiRagdoll then antiRagdollEnabled = true; startAntiRagdoll() end
	if cfg.autoStealEnabled then Steal.AutoStealEnabled = true; startAutoSteal() end
	if cfg.infiniteJump then infJumpEnabled = true end
	if cfg.holdJump then holdJumpEnabled = true end
	if cfg.medusaCounter then medusaCounterEnabled = true; setupMedusa(LP.Character) end
	if cfg.batCounter then batCounterEnabled = true; startBatCounter() end
	if cfg.carryMode then speedMode = true end
	if cfg.laggerMode then laggerToggled = true end
	if cfg.lagger2Mode then lagger2Toggled = true end
	if cfg.carryLagMode then carryLagToggled = true end
	if cfg.autoTPEnabled then autoTPEnabled = true; startAutoTP() end
	if cfg.autoBat then autoBatEnabled = true; queueAutoBatStart() end
	if cfg.batV2 then batV2Toggled = true; startBatV2(); if _G.setBatV2FloatingVisual then _G.setBatV2FloatingVisual(true) end end
	if cfg.unwalkEnabled then unwalkEnabled = true; startUnwalk() end
	if cfg.antiLag then enableAntiLag() end
	if cfg.stretchRez then enableStretchRez() end
	if cfg.espEnabled then ESP_ENABLED = true; enableESP() end
	if cfg.galaxyMode then galaxyModeEnabled = true; enableGalaxyMode() end
	if cfg.pinkMode then pinkModeEnabled = true; enablePinkMode() end
	
	if cfg.uiLocked ~= nil then
		globalLocked = cfg.uiLocked
	end
	
	if cfg.floatingPanelPos and floatingPanelFrame then
		local x = cfg.floatingPanelPos.X or -138
		local y = cfg.floatingPanelPos.Y or -150
		floatingPanelFrame.Position = UDim2.new(1, x, 0.5, y)
	end
	
	refreshSpeedModeLabel()
	updateLagButtonText()
	if _G.updateFloatButtons then _G.updateFloatButtons() end
end

local setInstaGrab,setInfJumpVisual,setAntiRagVisual,setMedusaVisual
local setUnwalkVisual,setAntiLagVisual,setAutoSwingVisual,setHoldJumpVisual
local normalBox,carryBox,laggerBox,lagger2Box,carryLagBox,radInput,autoTPHeightBox
local function refreshSpeedModeLabel()
	if modeValLbl then
		if laggerToggled then modeValLbl.Text = "Lag SPD 1"
		elseif lagger2Toggled then modeValLbl.Text = "Lag SPD 2"
		elseif carryLagToggled then modeValLbl.Text = "Lag SPD 2"
		elseif speedMode then modeValLbl.Text = "Carry"
		else modeValLbl.Text = "Normal" end
	end
end

local function updateLagButtonText()
	if lagFloatingBtn then
		if laggerToggled then
			lagFloatingBtn.Text = "LAG\nSPD1"
		elseif lagger2Toggled then
			lagFloatingBtn.Text = "LAG\nSPD2"
		else
			lagFloatingBtn.Text = "LAG\nSPD"
		end
	end
end

local function toggleCarryMode()
	speedMode = not speedMode
	if speedMode then carryLagToggled = false; laggerToggled = false; lagger2Toggled = false end
	refreshSpeedModeLabel()
	updateLagButtonText()
end
local function toggleLaggerMode()
	if not laggerToggled and not lagger2Toggled then
		laggerToggled = true
		lagger2Toggled = false
	elseif laggerToggled then
		laggerToggled = false
		lagger2Toggled = true
	else
		laggerToggled = false
		lagger2Toggled = false
	end
	if laggerToggled or lagger2Toggled then speedMode = false; carryLagToggled = false end
	refreshSpeedModeLabel()
	updateLagButtonText()
end
local function toggleCarryLagMode()
	carryLagToggled = not carryLagToggled
	if carryLagToggled then speedMode = false; laggerToggled = false; lagger2Toggled = false end
	refreshSpeedModeLabel()
	updateLagButtonText()
end

-- ============================================================
-- NUEVA BARRA DE PROGRESO (estilo adaps_cc)
-- ============================================================
local function createHUD()
    local hudGui = Instance.new("ScreenGui")
    hudGui.Name = "CLAN_HUB"
    hudGui.ResetOnSpawn = false
    hudGui.IgnoreGuiInset = true
    hudGui.DisplayOrder = 15
    if not pcall(function() hudGui.Parent = game:GetService("CoreGui") end) then
        hudGui.Parent = LP:WaitForChild("PlayerGui")
    end

    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(0, 235, 0, 29)
    topBar.Position = UDim2.new(0.5, -117.5, 0, 12)
    topBar.BackgroundColor3 = Color3.fromRGB(8,8,10)
    topBar.BackgroundTransparency = 0.25
    topBar.BorderSizePixel = 0
    topBar.Visible = true
    topBar.Parent = hudGui
    Instance.new("UICorner", topBar).CornerRadius = UDim.new(0,9)
    local topStroke = Instance.new("UIStroke", topBar)
    topStroke.Thickness = 1.3
    topStroke.Color = Color3.fromRGB(255,255,255)
    topStroke.Transparency = 0.90
    local topLabel = Instance.new("TextLabel", topBar)
    topLabel.Size = UDim2.new(1,-10,1,0)
    topLabel.Position = UDim2.new(0,5,0,0)
    topLabel.BackgroundTransparency = 1
    topLabel.Text = "CLAN STEAL  | FPS: 0 PING: 0ms"
    topLabel.TextColor3 = Color3.fromRGB(255,255,255)
    topLabel.Font = Enum.Font.GothamBold
    topLabel.TextSize = 12.5
    topLabel.TextStrokeTransparency = 0.6
    topLabel.TextStrokeColor3 = Color3.fromRGB(0,0,0)
    topLabel.TextScaled = false
    topLabel.ClipsDescendants = true
    topLabel.Name = "HUDTopLabel"

    local progFrame = Instance.new("Frame")
    progFrame.Size = UDim2.new(0, 235, 0, 15)
    progFrame.Position = UDim2.new(0.5, -117.5, 0, 38)
    progFrame.BackgroundColor3 = Color3.fromRGB(8,8,10)
    progFrame.BackgroundTransparency = 0.35
    progFrame.BorderSizePixel = 0
    progFrame.Visible = true
    progFrame.Parent = hudGui
    progFrame.ClipsDescendants = true
    Instance.new("UICorner", progFrame).CornerRadius = UDim.new(0,6)
    local progStroke = Instance.new("UIStroke", progFrame)
    progStroke.Thickness = 1.1
    progStroke.Color = Color3.fromRGB(255,255,255)
    progStroke.Transparency = 0.88

    progressFill = Instance.new("Frame", progFrame)
    progressFill.Size = UDim2.new(0, 0, 1, 0)
    progressFill.Position = UDim2.new(0, 0, 0, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(255,255,255)
    progressFill.BorderSizePixel = 0
    Instance.new("UICorner", progressFill).CornerRadius = UDim.new(0,4)

    progressPct = Instance.new("TextLabel", progFrame)
    progressPct.Size = UDim2.new(1, 0, 1, 0)
    progressPct.BackgroundTransparency = 1
    progressPct.Text = "0%"
    progressPct.TextColor3 = Color3.fromRGB(0,0,0)
    progressPct.Font = Enum.Font.GothamBold
    progressPct.TextSize = 10.5
    progressPct.TextStrokeTransparency = 0.7

    local _hudTimer = 0
    local fpsCount = 0
    local lastFpsTime = tick()
    local currentFPS = 0
    RunService.Heartbeat:Connect(function(dt)
        _hudTimer = _hudTimer + dt
        fpsCount = fpsCount + 1
        local now = tick()
        if now - lastFpsTime >= 1 then
            currentFPS = math.floor(fpsCount / (now - lastFpsTime))
            fpsCount = 0
            lastFpsTime = now
        end
        if _hudTimer >= 0.5 then
            _hudTimer = 0
            local ping = 0
            pcall(function() ping = math.floor(LP:GetNetworkPing() * 1000) end)
            topLabel.Text = "CLAN | FPS: " .. currentFPS .. " PING: " .. ping .. "ms"
        end
    end)
end

-- ============================================================
-- NUEVO PANEL FLOTANTE (con BAT y BAT V2 separados)
-- ============================================================
local floatingPanelFrame = nil
local floatingPanelGui = nil
local _setPButtonActive = nil
local globalLocked = false

local function createFloatingButtonPanel()
    local panelGui = Instance.new("ScreenGui")
    panelGui.Name = "CLAN_FloatingPanel"
    panelGui.ResetOnSpawn = false
    panelGui.IgnoreGuiInset = true
    panelGui.DisplayOrder = 8
    if not pcall(function() panelGui.Parent = game:GetService("CoreGui") end) then
        panelGui.Parent = LP:WaitForChild("PlayerGui")
    end
    floatingPanelGui = panelGui

    local panelFrame = Instance.new("Frame", panelGui)
    panelFrame.Size = UDim2.new(0, 130, 0, 0)
    panelFrame.Position = UDim2.new(1, -138, 0.5, -150)
    panelFrame.BackgroundColor3 = Color3.fromRGB(4,4,6)
    panelFrame.BackgroundTransparency = 1
    panelFrame.BorderSizePixel = 0
    panelFrame.Active = true
    panelFrame.ZIndex = 20
    panelFrame.AutomaticSize = Enum.AutomaticSize.Y
    Instance.new("UICorner", panelFrame).CornerRadius = UDim.new(0,14)
    floatingPanelFrame = panelFrame

    local function makeDraggable(f)
        local dragging, dragStart, startPos = false, nil, nil
        f.InputBegan:Connect(function(inp)
            if globalLocked then return end
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = inp.Position
                startPos = f.Position
                inp.Changed:Connect(function()
                    if inp.UserInputState == Enum.UserInputState.End then dragging = false end
                end)
            end
        end)
        UIS.InputChanged:Connect(function(inp)
            if globalLocked then dragging = false; return end
            if not dragging then return end
            if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
                local delta = inp.Position - dragStart
                if delta.Magnitude > 2 then
                    local newX = startPos.X.Offset + delta.X
                    local newY = startPos.Y.Offset + delta.Y
                    f.Position = UDim2.new(startPos.X.Scale, newX, startPos.Y.Scale, newY)
                    saveConfig()
                end
            end
        end)
    end
    makeDraggable(panelFrame)

    local btnGrid = Instance.new("Frame", panelFrame)
    btnGrid.Size = UDim2.new(1, -8, 0, 0)
    btnGrid.Position = UDim2.new(0, 4, 0, 20)
    btnGrid.BackgroundTransparency = 1
    btnGrid.ZIndex = 21
    btnGrid.AutomaticSize = Enum.AutomaticSize.Y

    local gridLayout = Instance.new("UIGridLayout", btnGrid)
    gridLayout.CellSize = UDim2.new(0.5, -4, 0, 55)
    gridLayout.CellPadding = UDim2.new(0, 8, 0, 10)
    gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    gridLayout.FillDirectionMaxCells = 2

    local pad = Instance.new("UIPadding", btnGrid)
    pad.PaddingLeft = UDim.new(0,2)
    pad.PaddingRight = UDim.new(0,2)
    pad.PaddingTop = UDim.new(0,2)
    pad.PaddingBottom = UDim.new(0,2)

    local BLACK_OFF = Color3.fromRGB(0,0,0)
    local WHITE_ON = Color3.fromRGB(255,255,255)
    local STROKE_OFF = Color3.fromRGB(100,100,100)
    local STROKE_ON = Color3.fromRGB(255,255,255)

    local function makePButton(label1, label2, order)
        local btn = Instance.new("TextButton", btnGrid)
        btn.LayoutOrder = order
        btn.BackgroundColor3 = BLACK_OFF
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.ZIndex = 22
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)
        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = STROKE_OFF
        stroke.Thickness = 1
        stroke.Transparency = 0.2

        local t1 = Instance.new("TextLabel", btn)
        t1.Size = UDim2.new(1, 0, 0.55, 0)
        t1.Position = UDim2.new(0, 0, 0.06, 0)
        t1.BackgroundTransparency = 1
        t1.Text = label1
        t1.TextColor3 = WHITE_ON
        t1.Font = Enum.Font.GothamBlack
        t1.TextSize = 10
        t1.TextXAlignment = Enum.TextXAlignment.Center
        t1.ZIndex = 23

        local t2 = Instance.new("TextLabel", btn)
        t2.Size = UDim2.new(1, 0, 0.4, 0)
        t2.Position = UDim2.new(0, 0, 0.55, 0)
        t2.BackgroundTransparency = 1
        t2.Text = label2
        t2.TextColor3 = WHITE_ON
        t2.Font = Enum.Font.GothamBlack
        t2.TextSize = 8
        t2.TextXAlignment = Enum.TextXAlignment.Center
        t2.ZIndex = 23

        if label1 == "DROP" then
            t2.Visible = false
            t1.Size = UDim2.new(1,0,1,0)
            t1.Position = UDim2.new(0,0,0,0)
            t1.TextScaled = false
            t1.TextSize = 11
        end

        return btn, stroke, t1, t2
    end

    local function setButtonActive(btn, stroke, label1, label2, active)
        btn.BackgroundColor3 = active and WHITE_ON or BLACK_OFF
        stroke.Color = active and STROKE_ON or STROKE_OFF
        stroke.Transparency = active and 0 or 0.2
        local textColor = active and Color3.fromRGB(0,0,0) or WHITE_ON
        if label1 then label1.TextColor3 = textColor end
        if label2 then label2.TextColor3 = textColor end
    end
    _setPButtonActive = setButtonActive

    -- Crear 10 botones (5 filas de 2)
    local btnDROP, bsDROP, l1DROP, l2DROP = makePButton("DROP", "BRAINROT", 1)
    local btnAL, bsAL, l1AL, l2AL = makePButton("AUTO", "LEFT", 2)
    local btnBAT, bsBAT, l1BAT, l2BAT = makePButton("BAT", "AIMBOT", 3)
    local btnAR, bsAR, l1AR, l2AR = makePButton("AUTO", "RIGHT", 4)
    local btnTP, bsTP, l1TP, l2TP = makePButton("TP", "DOWN", 5)
    local btnCS, bsCS, l1CS, l2CS = makePButton("CARRY", "SPD", 6)
    local btnLAG, bsLAG, l1LAG, l2LAG = makePButton("LAG", "SPD", 7)
    local btnCL, bsCL, l1CL, l2CL = makePButton("CARRY", "LAG", 8)
    local btnBV2, bsBV2, l1BV2, l2BV2 = makePButton("BAT", "V2", 9)
    local btnATD, bsATD, l1ATD, l2ATD = makePButton("AUTO", "TP", 10)

    -- Referencias para actualización
    local floatingBtns = {
        lagger = btnLAG, strokeLagger = bsLAG, l1Lagger = l1LAG, l2Lagger = l2LAG,
        carry = btnCS, strokeCarry = bsCS, l1Carry = l1CS, l2Carry = l2CS,
        carryLag = btnCL, strokeCarryLag = bsCL, l1CarryLag = l1CL, l2CarryLag = l2CL,
        autoLeft = btnAL, strokeAutoLeft = bsAL, l1AutoLeft = l1AL, l2AutoLeft = l2AL,
        autoRight = btnAR, strokeAutoRight = bsAR, l1AutoRight = l1AR, l2AutoRight = l2AR,
        bat = btnBAT, strokeBat = bsBAT, l1Bat = l1BAT, l2Bat = l2BAT,
        batV2 = btnBV2, strokeBatV2 = bsBV2, l1BatV2 = l1BV2, l2BatV2 = l2BV2,
        autoTPDown = btnATD, strokeAutoTPDown = bsATD, l1AutoTPDown = l1ATD, l2AutoTPDown = l2ATD,
    }

    -- Función para actualizar todos los botones desde fuera
    local function updateFloatingButtons()
        setButtonActive(btnCS, bsCS, l1CS, l2CS, speedMode)
        setButtonActive(btnAL, bsAL, l1AL, l2AL, autoLeftEnabled)
        setButtonActive(btnAR, bsAR, l1AR, l2AR, autoRightEnabled)
        setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, autoBatEnabled)
        setButtonActive(btnBV2, bsBV2, l1BV2, l2BV2, batV2Toggled)
        setButtonActive(btnCL, bsCL, l1CL, l2CL, carryLagToggled)
        setButtonActive(btnATD, bsATD, l1ATD, l2ATD, autoTPEnabled)
        if laggerToggled then
            l2LAG.Text = "1"
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, true)
        elseif lagger2Toggled then
            l2LAG.Text = "2"
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, true)
        else
            l2LAG.Text = "OFF"
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, false)
        end
    end

    -- Asignar eventos
    btnDROP.MouseButton1Click:Connect(function()
        setButtonActive(btnDROP, bsDROP, l1DROP, l2DROP, true)
        task.delay(0.5, function() setButtonActive(btnDROP, bsDROP, l1DROP, l2DROP, false) end)
        runDrop()
    end)

    btnTP.MouseButton1Click:Connect(function()
        setButtonActive(btnTP, bsTP, l1TP, l2TP, true)
        task.delay(0.35, function() setButtonActive(btnTP, bsTP, l1TP, l2TP, false) end)
        runTPFloor()
    end)

    -- BAT normal
    btnBAT.MouseButton1Click:Connect(function()
        if not autoBatEnabled then
            if autoLeftEnabled then
                autoLeftEnabled = false
                stopAutoLeft()
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                setButtonActive(btnAL, bsAL, l1AL, l2AL, false)
            end
            if autoRightEnabled then
                autoRightEnabled = false
                stopAutoRight()
                if autoRightSetVisual then autoRightSetVisual(false) end
                setButtonActive(btnAR, bsAR, l1AR, l2AR, false)
            end
            if batV2Toggled then
                toggleBatV2()
                setButtonActive(btnBV2, bsBV2, l1BV2, l2BV2, false)
                if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
            end
            queueAutoBatStart()
        else
            autoBatEnabled = false
            disableAutoBat()
        end
        if autoBatSetVisual then autoBatSetVisual(autoBatEnabled) end
        setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, autoBatEnabled)
        saveConfig()
    end)

    -- BAT V2
    btnBV2.MouseButton1Click:Connect(function()
        if autoLeftEnabled then
            autoLeftEnabled = false
            stopAutoLeft()
            if autoLeftSetVisual then autoLeftSetVisual(false) end
            setButtonActive(btnAL, bsAL, l1AL, l2AL, false)
        end
        if autoRightEnabled then
            autoRightEnabled = false
            stopAutoRight()
            if autoRightSetVisual then autoRightSetVisual(false) end
            setButtonActive(btnAR, bsAR, l1AR, l2AR, false)
        end
        if autoBatEnabled then
            autoBatEnabled = false
            disableAutoBat()
            if autoBatSetVisual then autoBatSetVisual(false) end
            setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, false)
        end
        toggleBatV2()
        setButtonActive(btnBV2, bsBV2, l1BV2, l2BV2, batV2Toggled)
        if setBatV2FloatingVisual then setBatV2FloatingVisual(batV2Toggled) end
        saveConfig()
    end)

    btnAL.MouseButton1Click:Connect(function()
        autoLeftEnabled = not autoLeftEnabled
        if autoLeftEnabled then
            if autoRightEnabled then
                autoRightEnabled = false
                stopAutoRight()
                if autoRightSetVisual then autoRightSetVisual(false) end
                setButtonActive(btnAR, bsAR, l1AR, l2AR, false)
            end
            if autoBatEnabled then
                autoBatEnabled = false
                disableAutoBat()
                if autoBatSetVisual then autoBatSetVisual(false) end
                setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, false)
            end
            if batV2Toggled then
                toggleBatV2()
                setButtonActive(btnBV2, bsBV2, l1BV2, l2BV2, false)
                if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
            end
            queueAutoLeftStart()
        else
            stopAutoLeft()
        end
        if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
        setButtonActive(btnAL, bsAL, l1AL, l2AL, autoLeftEnabled)
        saveConfig()
    end)

    btnAR.MouseButton1Click:Connect(function()
        autoRightEnabled = not autoRightEnabled
        if autoRightEnabled then
            if autoLeftEnabled then
                autoLeftEnabled = false
                stopAutoLeft()
                if autoLeftSetVisual then autoLeftSetVisual(false) end
                setButtonActive(btnAL, bsAL, l1AL, l2AL, false)
            end
            if autoBatEnabled then
                autoBatEnabled = false
                disableAutoBat()
                if autoBatSetVisual then autoBatSetVisual(false) end
                setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, false)
            end
            if batV2Toggled then
                toggleBatV2()
                setButtonActive(btnBV2, bsBV2, l1BV2, l2BV2, false)
                if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
            end
            queueAutoRightStart()
        else
            stopAutoRight()
        end
        if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
        setButtonActive(btnAR, bsAR, l1AR, l2AR, autoRightEnabled)
        saveConfig()
    end)

    -- LAG SPD: ciclo OFF->1->2->OFF
    btnLAG.MouseButton1Click:Connect(function()
        if speedMode then
            speedMode = false
            setButtonActive(btnCS, bsCS, l1CS, l2CS, false)
        end
        if carryLagToggled then
            carryLagToggled = false
            setButtonActive(btnCL, bsCL, l1CL, l2CL, false)
        end
        if not laggerToggled and not lagger2Toggled then
            laggerToggled = true
            lagger2Toggled = false
        elseif laggerToggled then
            laggerToggled = false
            lagger2Toggled = true
        else
            laggerToggled = false
            lagger2Toggled = false
        end
        refreshSpeedModeLabel()
        updateLagButtonText()
        if laggerToggled then
            l2LAG.Text = "1"
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, true)
        elseif lagger2Toggled then
            l2LAG.Text = "2"
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, true)
        else
            l2LAG.Text = "OFF"
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, false)
        end
        saveConfig()
    end)

    -- CARRY SPD
    btnCS.MouseButton1Click:Connect(function()
        toggleCarryMode()
        setButtonActive(btnCS, bsCS, l1CS, l2CS, speedMode)
        if speedMode then
            laggerToggled = false
            lagger2Toggled = false
            carryLagToggled = false
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, false)
            l2LAG.Text = "OFF"
            setButtonActive(btnCL, bsCL, l1CL, l2CL, false)
        end
        saveConfig()
    end)

    -- CARRY LAG
    btnCL.MouseButton1Click:Connect(function()
        toggleCarryLagMode()
        setButtonActive(btnCL, bsCL, l1CL, l2CL, carryLagToggled)
        if carryLagToggled then
            laggerToggled = false
            lagger2Toggled = false
            speedMode = false
            setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, false)
            l2LAG.Text = "OFF"
            setButtonActive(btnCS, bsCS, l1CS, l2CS, false)
        end
        saveConfig()
    end)

    -- AUTO TP DOWN
    btnATD.MouseButton1Click:Connect(function()
        autoTPEnabled = not autoTPEnabled
        if autoTPEnabled then
            startAutoTP()
        else
            stopAutoTP()
        end
        if setAutoTPVisual then setAutoTPVisual(autoTPEnabled) end
        setButtonActive(btnATD, bsATD, l1ATD, l2ATD, autoTPEnabled)
        saveConfig()
    end)

    -- Estado inicial
    updateFloatingButtons()

    -- Guardar referencias para actualizar desde fuera
    _G.floatingPanelFrame = panelFrame
    _G.updateFloatButtons = updateFloatingButtons
    _G.setBatV2FloatingVisual = function(state)
        setButtonActive(btnBV2, bsBV2, l1BV2, l2BV2, state)
    end
    setBatV2FloatingVisual = _G.setBatV2FloatingVisual

    return panelGui, panelFrame
end

-- ============================================================
-- CONSTRUIR GUI (menú principal) - CON LA IMAGEN EN EL HEADER
-- ============================================================
local function buildGui()
	local BG    = Color3.fromRGB(0,0,0)
	local BG2   = Color3.fromRGB(0,0,0)
	local CARD  = Color3.fromRGB(0,0,0)
	local HOV   = Color3.fromRGB(15,15,15)
	local W     = Color3.fromRGB(255,255,255)
	local DIM   = Color3.fromRGB(100,100,100)
	local INP   = Color3.fromRGB(0,0,0)
	local OFF   = Color3.fromRGB(20,20,20)
	local RED   = Color3.fromRGB(255,0,0)
	local old=game:GetService("CoreGui"):FindFirstChild("CLANhub");if old then old:Destroy() end
	local pg=LP:FindFirstChild("PlayerGui");if pg then local o=pg:FindFirstChild("CLANhub");if o then o:Destroy() end end
	local gui=Instance.new("ScreenGui")
	gui.Name="CLANhub";gui.ResetOnSpawn=false;gui.DisplayOrder=10;gui.IgnoreGuiInset=true
	pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
	if not pcall(function() gui.Parent=game:GetService("CoreGui") end) then gui.Parent=LP:WaitForChild("PlayerGui") end
	local main=Instance.new("Frame",gui)
	main.Size=UDim2.new(0,280,0,550)
	main.Position=UDim2.new(0,20,0,20)
	main.BackgroundColor3=BG;main.BorderSizePixel=0;main.ClipsDescendants=false
	Instance.new("UICorner",main).CornerRadius=UDim.new(0,12)
	
	local mainStroke = Instance.new("UIStroke",main)
	mainStroke.Color = ROSA_BORDE
	mainStroke.Thickness = 3
	mainStroke.Transparency = 0.2
	mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local mainGradient = Instance.new("UIGradient",mainStroke)
	mainGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, ROSA_BORDE),
		ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(1, ROSA_BORDE)
	})
	mainGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.7),
		NumberSequenceKeypoint.new(0.4, 0),
		NumberSequenceKeypoint.new(0.6, 0),
		NumberSequenceKeypoint.new(1, 0.7)
	})
	table.insert(rotatingStrokes, mainGradient)
	
	local function drag(f)
		local dn,ds,sp,di=false
		f.InputBegan:Connect(function(i)
			if globalLocked then return end
			if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
				dn=true;ds=i.Position;sp=f.Position
				i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dn=false end end)
			end
		end)
		f.InputChanged:Connect(function(i)
			if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then di=i end
		end)
		UIS.InputChanged:Connect(function(i)
			if i==di and dn then
				local nX=sp.X.Offset+(i.Position.X-ds.X)
				local nY=sp.Y.Offset+(i.Position.Y-ds.Y)
				f.Position=UDim2.new(sp.X.Scale,nX,sp.Y.Scale,nY)
			end
		end)
	end
	drag(main)
	local hdr=Instance.new("Frame",main)
	hdr.Size=UDim2.new(1,0,0,40);hdr.BackgroundColor3=BG2;hdr.BorderSizePixel=0
	Instance.new("UICorner",hdr).CornerRadius=UDim.new(0,12)
	
	-- ============================================================
	-- IMAGEN EN EL HEADER (logo)
	-- ============================================================
	local bBox = Instance.new("Frame", hdr)
	bBox.Size = UDim2.new(0, 22, 0, 22)
	bBox.Position = UDim2.new(0, 6, 0.5, -11)
	bBox.BackgroundColor3 = W
	bBox.BorderSizePixel = 0
	Instance.new("UICorner", bBox).CornerRadius = UDim.new(0, 5)

	local bImage = Instance.new("ImageLabel", bBox)
	bImage.Size = UDim2.new(1, 0, 1, 0)
	bImage.BackgroundTransparency = 1
	bImage.Image = "rbxassetid://6996636246"
	bImage.ScaleType = Enum.ScaleType.Fit
	bImage.Parent = bBox
	
	local ttl=Instance.new("TextLabel",hdr)
	ttl.Size=UDim2.new(1,-70,0.5,0);ttl.Position=UDim2.new(0,34,0,3)
	ttl.BackgroundTransparency=1;ttl.Text="CLAN.HUB";ttl.TextColor3=W
	ttl.Font=Enum.Font.GothamBlack;ttl.TextSize=11;ttl.TextXAlignment=Enum.TextXAlignment.Left
	
	local sub=Instance.new("TextLabel",hdr)
	sub.Size=UDim2.new(1,-70,0.4,0);sub.Position=UDim2.new(0,34,0.52,0)
	sub.BackgroundTransparency=1;sub.Text="amoyar owner"
	sub.TextColor3=DIM
	sub.Font=Enum.Font.GothamBold;sub.TextSize=8;sub.TextXAlignment=Enum.TextXAlignment.Left

	local clanText=Instance.new("TextLabel",hdr)
	clanText.Size=UDim2.new(1,-70,0.3,0);clanText.Position=UDim2.new(0,34,0.75,0)
	clanText.BackgroundTransparency=1;clanText.Text="CLAN/HUB BUYER"
	clanText.TextColor3=Color3.fromRGB(255,0,0)
	clanText.Font=Enum.Font.GothamBlack;clanText.TextSize=10;clanText.TextXAlignment=Enum.TextXAlignment.Left
	
	local lockBtn=Instance.new("TextButton",hdr)
	lockBtn.Size=UDim2.new(0,20,0,20);lockBtn.Position=UDim2.new(1,-48,0.5,-10)
	lockBtn.BackgroundColor3=BG2;lockBtn.BorderSizePixel=0
	lockBtn.Text=globalLocked and "🔒" or "🔓"
	lockBtn.TextColor3=W;lockBtn.Font=Enum.Font.GothamBold;lockBtn.TextSize=12
	Instance.new("UICorner",lockBtn).CornerRadius=UDim.new(0,5)
	lockBtn.MouseEnter:Connect(function() TS:Create(lockBtn,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(30,30,30),TextColor3=W}):Play() end)
	lockBtn.MouseLeave:Connect(function() TS:Create(lockBtn,TweenInfo.new(0.1),{BackgroundColor3=BG2,TextColor3=W}):Play() end)
	lockBtn.MouseButton1Click:Connect(function()
		globalLocked = not globalLocked
		lockBtn.Text = globalLocked and "🔒" or "🔓"
		saveConfig()
	end)
	
	local closeBtn=Instance.new("TextButton",hdr)
	closeBtn.Size=UDim2.new(0,20,0,20);closeBtn.Position=UDim2.new(1,-24,0.5,-10)
	closeBtn.BackgroundColor3=BG2;closeBtn.BorderSizePixel=0
	closeBtn.Text="-";closeBtn.TextColor3=W;closeBtn.Font=Enum.Font.GothamBold;closeBtn.TextSize=16
	Instance.new("UICorner",closeBtn).CornerRadius=UDim.new(0,5)
	closeBtn.MouseEnter:Connect(function() TS:Create(closeBtn,TweenInfo.new(0.1),{BackgroundColor3=Color3.fromRGB(30,30,30),TextColor3=W}):Play() end)
	closeBtn.MouseLeave:Connect(function() TS:Create(closeBtn,TweenInfo.new(0.1),{BackgroundColor3=BG2,TextColor3=W}):Play() end)
	
	local miniBtn=Instance.new("TextButton",gui)
	miniBtn.Size=UDim2.new(0,80,0,22);miniBtn.Position=UDim2.new(0,20,0,50)
	miniBtn.BackgroundColor3=BG2;miniBtn.BorderSizePixel=0
	miniBtn.Text="CLAN.MAIN";miniBtn.TextColor3=W;miniBtn.Font=Enum.Font.GothamBold;miniBtn.TextSize=10
	miniBtn.ZIndex=20;miniBtn.Visible=false
	Instance.new("UICorner",miniBtn).CornerRadius=UDim.new(0,7)
	
	local miniStroke = Instance.new("UIStroke",miniBtn)
	miniStroke.Color = ROSA_BORDE
	miniStroke.Thickness = 2
	miniStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local miniGradient = Instance.new("UIGradient",miniStroke)
	miniGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, ROSA_BORDE),
		ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255,255,255)),
		ColorSequenceKeypoint.new(1, ROSA_BORDE)
	})
	miniGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.7),
		NumberSequenceKeypoint.new(0.4, 0),
		NumberSequenceKeypoint.new(0.6, 0),
		NumberSequenceKeypoint.new(1, 0.7)
	})
	table.insert(rotatingStrokes, miniGradient)
	
	drag(miniBtn)
	miniBtn.MouseEnter:Connect(function() TS:Create(miniBtn,TweenInfo.new(0.1),{BackgroundColor3=HOV}):Play() end)
	miniBtn.MouseLeave:Connect(function() TS:Create(miniBtn,TweenInfo.new(0.1),{BackgroundColor3=BG2}):Play() end)
	local function showGui() main.Visible=true;miniBtn.Visible=false end
	local function hideGui() main.Visible=false;miniBtn.Visible=true end
	closeBtn.MouseButton1Click:Connect(hideGui)
	miniBtn.MouseButton1Click:Connect(showGui)
	local sf=Instance.new("ScrollingFrame",main)
	sf.Size=UDim2.new(1,0,1,-40);sf.Position=UDim2.new(0,0,0,40)
	sf.BackgroundTransparency=1;sf.BorderSizePixel=0;sf.ClipsDescendants=true
	sf.ScrollBarThickness=0;sf.ScrollBarImageTransparency=1
	sf.CanvasSize=UDim2.new(0,0,0,0);sf.AutomaticCanvasSize=Enum.AutomaticSize.Y
	local ll=Instance.new("UIListLayout",sf);ll.SortOrder=Enum.SortOrder.LayoutOrder;ll.Padding=UDim.new(0,2)
	local pad=Instance.new("UIPadding",sf)
	pad.PaddingLeft=UDim.new(0,4);pad.PaddingRight=UDim.new(0,4)
	pad.PaddingTop=UDim.new(0,4);pad.PaddingBottom=UDim.new(0,6)
	local lo=0
	local function LO() lo=lo+1;return lo end
	local function mkSect(txt)
		local f=Instance.new("Frame",sf);f.Size=UDim2.new(1,0,0,14);f.BackgroundTransparency=1;f.BorderSizePixel=0;f.LayoutOrder=LO()
		local l=Instance.new("TextLabel",f);l.Size=UDim2.new(1,-8,1,0);l.Position=UDim2.new(0,4,0,0)
		l.BackgroundTransparency=1;l.Text=txt:upper();l.TextColor3=W
		l.Font=Enum.Font.GothamBlack;l.TextSize=7;l.TextXAlignment=Enum.TextXAlignment.Left
		l.TextStrokeTransparency=0.85;l.TextStrokeColor3=Color3.fromRGB(0,0,0)
	end
	local function mkRow(h)
		local f=Instance.new("Frame",sf);f.Size=UDim2.new(1,0,0,h or 24)
		f.BackgroundColor3=CARD;f.BorderSizePixel=0;f.LayoutOrder=LO()
		Instance.new("UICorner",f).CornerRadius=UDim.new(0,5)
		local rowStroke = Instance.new("UIStroke",f)
		rowStroke.Color = ROSA_BORDE
		rowStroke.Thickness = 1
		rowStroke.Transparency = 0.5
		f.MouseEnter:Connect(function() TS:Create(f,TweenInfo.new(0.08),{BackgroundColor3=HOV}):Play() end)
		f.MouseLeave:Connect(function() TS:Create(f,TweenInfo.new(0.08),{BackgroundColor3=CARD}):Play() end)
		return f
	end
	local function mkLabel(row,txt)
		local l=Instance.new("TextLabel",row);l.Size=UDim2.new(0.55,0,1,0);l.Position=UDim2.new(0,5,0,0)
		l.BackgroundTransparency=1;l.Text=txt;l.TextColor3=W
		l.Font=Enum.Font.GothamBold;l.TextSize=8;l.TextXAlignment=Enum.TextXAlignment.Left
	end
	local function mkPill(row,offset)
		local pill=Instance.new("Frame",row);pill.Size=UDim2.new(0,24,0,14)
		pill.Position=UDim2.new(1,-(offset or 32),0.5,-7)
		pill.BackgroundColor3=OFF;pill.BorderSizePixel=0;pill.ZIndex=3
		Instance.new("UICorner",pill).CornerRadius=UDim.new(1,0)
		local pillStroke = Instance.new("UIStroke",pill)
		pillStroke.Color = ROSA_BORDE
		pillStroke.Thickness = 1
		pillStroke.Transparency = 0.4
		local dot=Instance.new("Frame",pill);dot.Size=UDim2.new(0,9,0,9);dot.Position=UDim2.new(0,2,0.5,-4.5)
		dot.BackgroundColor3=DIM;dot.BorderSizePixel=0;dot.ZIndex=4
		Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
		return pill,dot
	end
	local function animPill(pill,dot,on)
		TS:Create(pill,TweenInfo.new(0.18,Enum.EasingStyle.Quad),{BackgroundColor3=on and Color3.fromRGB(50,50,50) or OFF}):Play()
		TS:Create(dot,TweenInfo.new(0.18,Enum.EasingStyle.Back),{
			Position=on and UDim2.new(1,-11,0.5,-4.5) or UDim2.new(0,2,0.5,-4.5),
			BackgroundColor3=on and W or DIM
		}):Play()
	end
	local function animPillRed(pill,dot,on)
		TS:Create(pill,TweenInfo.new(0.18,Enum.EasingStyle.Quad),{BackgroundColor3=on and Color3.fromRGB(50,50,50) or OFF}):Play()
		TS:Create(dot,TweenInfo.new(0.18,Enum.EasingStyle.Back),{
			Position=on and UDim2.new(1,-11,0.5,-4.5) or UDim2.new(0,2,0.5,-4.5),
			BackgroundColor3=on and RED or DIM
		}):Play()
	end
	local function mkToggle(txt,cb)
		local row=mkRow(24);mkLabel(row,txt)
		local pill,dot=mkPill(row,32)
		local on=false
		local function sv(s) on=s;animPill(pill,dot,s) end
		local clk=Instance.new("TextButton",pill);clk.Size=UDim2.new(1,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=5
		clk.Activated:Connect(function() on=not on;sv(on);cb(on) end)
		pill.ZIndex=3;dot.ZIndex=4
		return sv
	end
	local function mkToggleRed(txt,cb)
		local row=mkRow(24);mkLabel(row,txt)
		local pill,dot=mkPill(row,32)
		local on=false
		local function sv(s) on=s;animPillRed(pill,dot,s) end
		local clk=Instance.new("TextButton",pill);clk.Size=UDim2.new(1,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=5
		clk.Activated:Connect(function() on=not on;sv(on);cb(on) end)
		pill.ZIndex=3;dot.ZIndex=4
		return sv
	end
	local function mkBox(parent,default,w,xOff,cb)
		local tb=Instance.new("TextBox",parent)
		tb.Size=UDim2.new(0,w or 36,0,16);tb.Position=UDim2.new(1,-(xOff or 40),0.5,-8)
		tb.BackgroundColor3=INP;tb.BorderSizePixel=0;tb.Text=tostring(default);tb.TextColor3=W
		tb.Font=Enum.Font.GothamBold;tb.TextSize=8;tb.ClearTextOnFocus=false;tb.ZIndex=5
		Instance.new("UICorner",tb).CornerRadius=UDim.new(0,3)
		local bs=Instance.new("UIStroke",tb);bs.Color=ROSA_BORDE;bs.Thickness=1
		tb.Focused:Connect(function() TS:Create(bs,TweenInfo.new(0.12),{Color=Color3.fromRGB(255,255,255)}):Play() end)
		tb.FocusLost:Connect(function()
			TS:Create(bs,TweenInfo.new(0.12),{Color=ROSA_BORDE}):Play()
			if cb then local n=tonumber(tb.Text);if n then cb(n) else tb.Text=tostring(default) end end
		end)
		return tb
	end
	local GAMEPAD_KEYS={
		[Enum.KeyCode.ButtonA]=true,[Enum.KeyCode.ButtonB]=true,[Enum.KeyCode.ButtonX]=true,[Enum.KeyCode.ButtonY]=true,
		[Enum.KeyCode.ButtonL1]=true,[Enum.KeyCode.ButtonR1]=true,[Enum.KeyCode.ButtonL2]=true,[Enum.KeyCode.ButtonR2]=true,
		[Enum.KeyCode.ButtonL3]=true,[Enum.KeyCode.ButtonR3]=true,[Enum.KeyCode.ButtonStart]=true,[Enum.KeyCode.ButtonSelect]=true,
		[Enum.KeyCode.DPadUp]=true,[Enum.KeyCode.DPadDown]=true,[Enum.KeyCode.DPadLeft]=true,[Enum.KeyCode.DPadRight]=true
	}
	local function isGamepadInput(inp) return inp and inp.UserInputType and inp.UserInputType.Name:match("^Gamepad")~=nil end
	local function isBindableInput(inp)
		if not inp or inp.KeyCode==Enum.KeyCode.Unknown then return false end
		if inp.UserInputType==Enum.UserInputType.Keyboard then return true end
		return isGamepadInput(inp) and GAMEPAD_KEYS[inp.KeyCode]==true
	end
	local function kbMatch(entry,kc) return kc and (kc==entry.kb or (entry.gp and kc==entry.gp)) end
	local function mkKB(parent,kbEntry,cb)
		local btn=Instance.new("TextButton",parent)
		btn.Size=UDim2.new(0,34,0,16);btn.Position=UDim2.new(1,-36,0.5,-8)
		btn.BackgroundColor3=INP;btn.BorderSizePixel=0
		local function getLabel() return (kbEntry.gp and kbEntry.gp.Name) or (kbEntry.kb and kbEntry.kb.Name) or "None" end
		btn.Text=getLabel();btn.TextColor3=W
		btn.Font=Enum.Font.GothamBold;btn.TextSize=7;btn.ZIndex=5
		Instance.new("UICorner",btn).CornerRadius=UDim.new(0,3)
		local kbStroke = Instance.new("UIStroke",btn)
		kbStroke.Color = ROSA_BORDE
		kbStroke.Thickness = 1
		local li=false;local lc;local pv=btn.Text;local listenStart=0
		btn.Activated:Connect(function()
			if li then li=false;_anyKeyListening=false;if lc then lc:Disconnect();lc=nil end;btn.Text=pv;btn.TextColor3=W;return end
			pv=btn.Text;li=true;_anyKeyListening=true;listenStart=tick();btn.Text="...";btn.TextColor3=W
			lc=UIS.InputBegan:Connect(function(inp)
				if not li then return end
				if inp.KeyCode==Enum.KeyCode.Escape then li=false;_anyKeyListening=false;if lc then lc:Disconnect();lc=nil end;btn.Text=pv;btn.TextColor3=W;return end
				local isGp=isGamepadInput(inp)
				if isGp and tick()-listenStart<0.15 then return end
				if not isBindableInput(inp) then return end
				btn.Text=inp.KeyCode.Name;pv=inp.KeyCode.Name;btn.TextColor3=W
				li=false;_anyKeyListening=false;if lc then lc:Disconnect();lc=nil end
				if cb then cb(inp.KeyCode,isGp) end
			end)
		end)
		return btn
	end
	local function mkToggleKB(txt,kbEntry,onToggle,onKB)
		local row=mkRow(24);mkLabel(row,txt)
		if kbEntry then mkKB(row,kbEntry,function(k,isGp)
			if isGp then kbEntry.gp=k;kbEntry.kb=nil else kbEntry.kb=k;kbEntry.gp=nil end
			if onKB then onKB(k,isGp) end
		end) end
		local pill,dot=mkPill(row,kbEntry and 76 or 32)
		local on=false
		local function sv(s) on=s;animPill(pill,dot,s) end
		local clk=Instance.new("TextButton",pill);clk.Size=UDim2.new(1,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=5
		clk.Activated:Connect(function() if _anyKeyListening then return end;on=not on;sv(on);if onToggle then onToggle(on) end end)
		pill.ZIndex=3;dot.ZIndex=4
		return sv
	end
	
	mkSect("Speed")
	do local row=mkRow(24);mkLabel(row,"Normal Speed");normalBox=mkBox(row,NS,36,36,function(v) if v>0 and v<=500 then NS=v end;saveConfig() end) end
	do local row=mkRow(24);mkLabel(row,"Carry Speed");carryBox=mkBox(row,CS,36,36,function(v) if v>0 and v<=500 then CS=v end;saveConfig() end) end
	do local row=mkRow(24);mkLabel(row,"Lag SPD 1");laggerBox=mkBox(row,LAGGER_SPEED,36,36,function(v) if v>0 and v<=500 then LAGGER_SPEED=v end;saveConfig() end) end
	do local row=mkRow(24);mkLabel(row,"Lag SPD 2");lagger2Box=mkBox(row,LAGGER_SPEED_2,36,36,function(v) if v>0 and v<=500 then LAGGER_SPEED_2=v end;saveConfig() end) end
	do local row=mkRow(24);mkLabel(row,"Carry Lag Speed");carryLagBox=mkBox(row,CARRY_LAG_SPEED,36,36,function(v) if v>0 and v<=500 then CARRY_LAG_SPEED=v end;saveConfig() end) end
	do
		local row=mkRow(24);mkLabel(row,"Mode")
		modeValLbl=Instance.new("TextLabel",row)
		modeValLbl.Size=UDim2.new(0,70,1,0);modeValLbl.Position=UDim2.new(1,-70,0,0)
		modeValLbl.BackgroundTransparency=1;modeValLbl.Text="Normal";modeValLbl.TextColor3=W
		modeValLbl.Font=Enum.Font.GothamBlack;modeValLbl.TextSize=8;modeValLbl.TextXAlignment=Enum.TextXAlignment.Right
		local clk=Instance.new("TextButton",row);clk.Size=UDim2.new(1,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=2
		clk.Activated:Connect(function()
			if _anyKeyListening then return end
			toggleCarryMode()
			saveConfig()
		end)
	end
	mkSect("Keybinds")
	do local row=mkRow(24);mkLabel(row,"Speed Key [Q]");mkKB(row,KB.SpeedToggle,function(k,isGp) if isGp then KB.SpeedToggle.gp=k;KB.SpeedToggle.kb=nil else KB.SpeedToggle.kb=k;KB.SpeedToggle.gp=nil end;saveConfig() end) end
	do local row=mkRow(24);mkLabel(row,"Lag SPD Key [R]");mkKB(row,KB.LaggerToggle,function(k,isGp) if isGp then KB.LaggerToggle.gp=k;KB.LaggerToggle.kb=nil else KB.LaggerToggle.kb=k;KB.LaggerToggle.gp=nil end;saveConfig() end) end
	do local row=mkRow(24);mkLabel(row,"Carry Lag Key [V]");mkKB(row,KB.CarryLagToggle,function(k,isGp) if isGp then KB.CarryLagToggle.gp=k;KB.CarryLagToggle.kb=nil else KB.CarryLagToggle.kb=k;KB.CarryLagToggle.gp=nil end;saveConfig() end) end
	mkSect("Combat")
	do local row=mkRow(24);mkLabel(row,"Auto Bat Key [E]");mkKB(row,KB.AutoBat,function(k,isGp) if isGp then KB.AutoBat.gp=k;KB.AutoBat.kb=nil else KB.AutoBat.kb=k;KB.AutoBat.gp=nil end;saveConfig() end) end
	do
		local abRow=mkRow(24);mkLabel(abRow,"Auto Bat")
		local abPill,abDot=mkPill(abRow,76)
		abPill.ZIndex=3;abDot.ZIndex=4
		local abOn=false
		local function svAutoBat(s) abOn=s;animPill(abPill,abDot,s) end
		autoBatSetVisual=svAutoBat
		local abClk=Instance.new("TextButton",abPill);abClk.Size=UDim2.new(1,0,1,0);abClk.BackgroundTransparency=1;abClk.Text="";abClk.ZIndex=5
		abClk.Activated:Connect(function()
			if _anyKeyListening then return end
			abOn=not abOn;svAutoBat(abOn)
			if abOn then queueAutoBatStart() else autoBatEnabled=false;disableAutoBat() end
			saveConfig()
		end)
	end
	-- BAT V2 TOGGLE EN EL GUI
	do
		local bvRow=mkRow(24);mkLabel(bvRow,"BAT V2 (╯°□°)╯")
		local bvPill,bvDot=mkPill(bvRow,76)
		bvPill.ZIndex=3;bvDot.ZIndex=4
		local bvOn=false
		local function svBatV2(s) bvOn=s;animPill(bvPill,bvDot,s) end
		setBatV2Visual=svBatV2
		local bvClk=Instance.new("TextButton",bvPill);bvClk.Size=UDim2.new(1,0,1,0);bvClk.BackgroundTransparency=1;bvClk.Text="";bvClk.ZIndex=5
		bvClk.Activated:Connect(function()
			if _anyKeyListening then return end
			bvOn=not bvOn;svBatV2(bvOn)
			if bvOn then queueBatV2Start() else toggleBatV2(); end
			saveConfig()
		end)
	end
	do
		setBatCounterVisual=mkToggle("Bat Counter",function(on)
			batCounterEnabled=on
			if on then startBatCounter() else stopBatCounter() end
			saveConfig()
		end)
	end
	setMedusaVisual=mkToggle("Medusa Counter",function(on)
		medusaCounterEnabled=on
		if on then setupMedusa(LP.Character)
		else stopMedusaCounter() end
		saveConfig()
	end)
	mkSect("Steal")
	do
		local row=mkRow(24);mkLabel(row,"Radius")
		radInput=mkBox(row,Steal.StealRadius,36,40,function(v)
			if v>=0.5 and v<=300 then Steal.StealRadius=v end
			saveConfig()
		end)
	end
	do
		local stealRow=mkRow(24);mkLabel(stealRow,"Auto Steal")
		local pill,dot=mkPill(stealRow,32)
		local on=false
		local function sv(s) on=s;animPill(pill,dot,s) end
		setInstaGrab=sv
		local clk=Instance.new("TextButton",pill);clk.Size=UDim2.new(1,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=5
		clk.Activated:Connect(function()
			on=not on;sv(on);Steal.AutoStealEnabled=on
			if on then if not pcall(startAutoSteal) then Steal.AutoStealEnabled=false;sv(false) end else stopAutoSteal() end
			saveConfig()
		end)
		pill.ZIndex=3;dot.ZIndex=4
	end
	mkSect("Jump")
	setInfJumpVisual=mkToggle("Infinite Jump",function(on)
		if on then
			holdJumpEnabled = false
			if setHoldJumpVisual then setHoldJumpVisual(false) end
		end
		infJumpEnabled = on
		saveConfig()
	end)
	setHoldJumpVisual=mkToggle("Hold Jump",function(on)
		if on then
			infJumpEnabled = false
			if setInfJumpVisual then setInfJumpVisual(false) end
		end
		holdJumpEnabled = on
		saveConfig()
	end)
	mkSect("Misc")
	setAntiRagVisual=mkToggle("Anti Ragdoll",function(on) antiRagdollEnabled=on;if on then startAntiRagdoll() else stopAntiRagdoll() end end)
	setUnwalkVisual=mkToggle("Unwalk",function(on) unwalkEnabled=on;if on then startUnwalk() else stopUnwalk() end end)
	mkSect("Movement")
	do local row=mkRow(24);mkLabel(row,"Auto Left Key [Z]");mkKB(row,KB.AutoLeft,function(k,isGp) if isGp then KB.AutoLeft.gp=k;KB.AutoLeft.kb=nil else KB.AutoLeft.kb=k;KB.AutoLeft.gp=nil end;saveConfig() end) end
	do
		local sv=mkToggleKB("Auto Left",KB.AutoLeft,
			function(on)
				autoLeftEnabled=on
				if on then queueAutoLeftStart() else stopAutoLeft() end
			end,
			function(k,isGp) if isGp then KB.AutoLeft.gp=k;KB.AutoLeft.kb=nil else KB.AutoLeft.kb=k;KB.AutoLeft.gp=nil end;saveConfig() end)
		autoLeftSetVisual=sv
	end
	do local row=mkRow(24);mkLabel(row,"Auto Right Key [C]");mkKB(row,KB.AutoRight,function(k,isGp) if isGp then KB.AutoRight.gp=k;KB.AutoRight.kb=nil else KB.AutoRight.kb=k;KB.AutoRight.gp=nil end;saveConfig() end) end
	do
		local sv=mkToggleKB("Auto Right",KB.AutoRight,
			function(on)
				autoRightEnabled=on
				if on then queueAutoRightStart() else stopAutoRight() end
			end,
			function(k,isGp) if isGp then KB.AutoRight.gp=k;KB.AutoRight.kb=nil else KB.AutoRight.kb=k;KB.AutoRight.gp=nil end;saveConfig() end)
		autoRightSetVisual=sv
	end
	do local row=mkRow(24);mkLabel(row,"Drop Key [X]");mkKB(row,KB.DropBrainrot,function(k,isGp) if isGp then KB.DropBrainrot.gp=k;KB.DropBrainrot.kb=nil else KB.DropBrainrot.kb=k;KB.DropBrainrot.gp=nil end;saveConfig() end) end
	do
		local row=mkRow(24);mkLabel(row,"Drop Brainrot")
		local clk=Instance.new("TextButton",row);clk.Size=UDim2.new(0.55,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=2
		clk.Activated:Connect(function() runDrop() end)
	end
	mkSect("Visual")
	setAntiLagVisual=mkToggle("Anti Lag",function(on)
		if on then enableAntiLag() else disableAntiLag() end
		saveConfig()
	end)
	setEspVisual=mkToggle("Player ESP",function(on)
		if on then
			enableESP()
		else
			disableESP()
		end
		saveConfig()
	end)
	setGalaxyVisual=mkToggle("Galaxy Mode",function(on)
		if on then
			enableGalaxyMode()
		else
			disableGalaxyMode()
		end
		saveConfig()
	end)
	setPinkVisual=mkToggle("Pink Mode",function(on)
		if on then
			enablePinkMode()
		else
			disablePinkMode()
		end
		saveConfig()
	end)

	-- ============================================================
	-- NUEVO TOGGLE PARA TRACERS (ROJO)
	-- ============================================================
	local setTracersVisual
	setTracersVisual = mkToggleRed("Enable Tracers", function(on)
		tracersEnabled = on
		if not on then clearTracers() end
		saveConfig()
	end)
	if tracersEnabled then
		setTracersVisual(true)
	end

	do local row=mkRow(24);mkLabel(row,"TP Down Key [F]");mkKB(row,KB.TPFloor,function(k,isGp) if isGp then KB.TPFloor.gp=k;KB.TPFloor.kb=nil else KB.TPFloor.kb=k;KB.TPFloor.gp=nil end;saveConfig() end) end
	do
		local row=mkRow(24);mkLabel(row,"TP Down")
		local clk=Instance.new("TextButton",row);clk.Size=UDim2.new(0.55,0,1,0);clk.BackgroundTransparency=1;clk.Text="";clk.ZIndex=2
		clk.Activated:Connect(function() runTPFloor() end)
	end
	do
		setAutoTPVisual=mkToggle("Auto TP",function(on)
			autoTPEnabled=on
			if on then startAutoTP() else stopAutoTP() end
			saveConfig()
		end)
	end
	do
		local row=mkRow(24);mkLabel(row,"Auto TP Height")
		autoTPHeightBox=mkBox(row,autoTPHeight,36,40,function(v)
			if v>=0 and v<=500 then autoTPHeight=v else autoTPHeightBox.Text=tostring(autoTPHeight) end
			saveConfig()
		end)
	end

	-- ============================================================
	-- INTERFACE (añadido: Play Intro y selección de música)
	-- ============================================================
	mkSect("Interface")
	do local row=mkRow(24);mkLabel(row,"Hide UI Key [Ctrl]");mkKB(row,KB.GuiHide,function(k,isGp) if isGp then KB.GuiHide.gp=k;KB.GuiHide.kb=nil else KB.GuiHide.kb=k;KB.GuiHide.gp=nil end;saveConfig() end) end
	UIS.InputBegan:Connect(function(input,gpe)
		if _anyKeyListening then return end
		if input.UserInputType==Enum.UserInputType.Keyboard then
			if gpe or UIS:GetFocusedTextBox() then return end
		elseif not isGamepadInput(input) then return end
		if not isBindableInput(input) then return end
		local kc=input.KeyCode
		if kbMatch(KB.LaggerToggle,kc) then
			toggleLaggerMode()
			saveConfig()
		elseif kbMatch(KB.SpeedToggle,kc) then
			toggleCarryMode()
			saveConfig()
		elseif kbMatch(KB.CarryLagToggle,kc) then
			toggleCarryLagMode()
			saveConfig()
		elseif kbMatch(KB.DropBrainrot,kc) then runDrop()
		elseif kbMatch(KB.TPFloor,kc) then runTPFloor()
		elseif kbMatch(KB.InstaReset,kc) then cursedInstaReset()
		elseif kbMatch(KB.AutoLeft,kc) then
			autoLeftEnabled=not autoLeftEnabled
			if autoLeftEnabled then queueAutoLeftStart() else stopAutoLeft() end
			if autoLeftSetVisual then autoLeftSetVisual(autoLeftEnabled) end
		elseif kbMatch(KB.AutoRight,kc) then
			autoRightEnabled=not autoRightEnabled
			if autoRightEnabled then queueAutoRightStart() else stopAutoRight() end
			if autoRightSetVisual then autoRightSetVisual(autoRightEnabled) end
		elseif kbMatch(KB.AutoBat,kc) then
			if not autoBatEnabled then
				if batV2Toggled then
					toggleBatV2()
					if setBatV2Visual then setBatV2Visual(false) end
					if setBatV2FloatingVisual then setBatV2FloatingVisual(false) end
				end
				queueAutoBatStart()
				if autoBatSetVisual then autoBatSetVisual(true) end
			else
				autoBatEnabled=false;disableAutoBat()
				if autoBatSetVisual then autoBatSetVisual(false) end
			end
		elseif kbMatch(KB.GuiHide,kc) then if main.Visible then hideGui() else showGui() end
		end
	end)

	-- Añadir toggle y selector de música en la sección Interface
	do
		local row = mkRow(24)
		mkLabel(row, "Play Intro")
		local pill, dot = mkPill(row, 76)
		local on = playIntro
		local function svIntro(s) on = s; animPill(pill, dot, s); playIntro = s; saveConfig() end
		svIntro(on)
		local clk = Instance.new("TextButton", pill)
		clk.Size = UDim2.new(1,0,1,0); clk.BackgroundTransparency = 1; clk.Text = ""; clk.ZIndex = 5
		clk.Activated:Connect(function()
			if _anyKeyListening then return end
			on = not on; svIntro(on)
		end)
		pill.ZIndex = 3; dot.ZIndex = 4
	end
	do
		local row = mkRow(24)
		mkLabel(row, "Intro Music")
		local musicBtn = Instance.new("TextButton", row)
		musicBtn.Size = UDim2.new(0, 80, 0, 16)
		musicBtn.Position = UDim2.new(1, -86, 0.5, -8)
		musicBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
		musicBtn.BorderSizePixel = 0
		musicBtn.Text = selectedMusic
		musicBtn.TextColor3 = Color3.fromRGB(0,0,0)
		musicBtn.Font = Enum.Font.GothamBold
		musicBtn.TextSize = 8
		musicBtn.ZIndex = 5
		Instance.new("UICorner", musicBtn).CornerRadius = UDim.new(0, 3)
		musicBtn.MouseButton1Click:Connect(function()
			if _anyKeyListening then return end
			selectedMusic = selectedMusic == "Music 1" and "Music 2" or "Music 2"
			musicBtn.Text = selectedMusic
			saveConfig()
		end)
	end
end

-- ============================================================
-- EJECUCIÓN PRINCIPAL
-- ============================================================
createHUD()
createFloatingButtonPanel()
buildGui()
loadConfig()

-- Mostrar intro (si está activada)
showIntro()

print("CLAN.vs Loaded | Logo personalizado | Tracers rojos | Intro con música (ID: 98839453510161)")