-- Kobayashi Hub - Panel + Burbuja + Toggles + Loader Redz (1 archivo)

-- ========= CONFIG =========
local BACKGROUND_IMAGE = "https://raw.githubusercontent.com/brailynestevez27-del/Assets/main/anime_bg.jpg" -- <-- cámbialo por tu imagen directa
local HUB_NAME = "Kobayashi Hub"
local BUBBLE_SIZE = UDim2.fromOffset(64,64)
local PANEL_SIZE = UDim2.fromOffset(600,380)
local ACCENT = Color3.fromRGB(255,170,180)
local REDZ_URL = "https://raw.githubusercontent.com/tlredz/Scripts/refs/heads/main/main.luau"
-- =========================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local Debris = game:GetService("Debris")
local CoreGui = (gethui and gethui()) or game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- limpieza gui previa
pcall(function() if CoreGui:FindFirstChild("KobayashiHub") then CoreGui.KobayashiHub:Destroy() end end)

-- helpers
local function corner(p,r) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r or 10) c.Parent=p return c end
local function stroke(p,w,c,a) local s=Instance.new("UIStroke") s.Thickness=w or 1 s.Color=c or Color3.new(0,0,0) s.Transparency=a or 0 s.Parent=p return s end
local function padding(p,px) local ui=Instance.new("UIPadding") ui.PaddingLeft=UDim.new(0,px) ui.PaddingRight=UDim.new(0,px) ui.PaddingTop=UDim.new(0,px) ui.PaddingBottom=UDim.new(0,px) ui.Parent=p return ui end
local function makeToggle(parent, text, default, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(35,35,35)
    btn.TextColor3 = Color3.fromRGB(235,235,235)
    btn.Font = Enum.Font.FredokaOne
    btn.TextScaled = true
    btn.Text = text .. " : " .. (default and "ON" or "OFF")
    corner(btn,8) stroke(btn,1.5,Color3.fromRGB(60,60,60),0.25)
    btn.Parent = parent
    local state = default and true or false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = text .. " : " .. (state and "ON" or "OFF")
        pcall(callback, state)
    end)
    return setmetatable({}, { __index = function(_,k) if k=="Set" then return function(v) state=v btn.Text=text.." : "..(state and "ON" or "OFF") pcall(callback,state) end end end })
end

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "KobayashiHub"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = CoreGui

-- Burbuja flotante
local bubble = Instance.new("ImageButton")
bubble.Name = "KobaBubble"
bubble.Size = BUBBLE_SIZE
bubble.BackgroundTransparency = 1
bubble.Image = BACKGROUND_IMAGE
bubble.ScaleType = Enum.ScaleType.Crop
bubble.Position = UDim2.new(0, 24, 0.5, -32)
corner(bubble,16); stroke(bubble,2,ACCENT,0.1)
bubble.Parent = gui

-- Panel principal
local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = PANEL_SIZE
panel.AnchorPoint = Vector2.new(0.5,0.5)
panel.Position = UDim2.new(0.5,0,0.5,0)
panel.BackgroundColor3 = Color3.fromRGB(15,15,15)
panel.Visible = true
corner(panel,14); stroke(panel,2,ACCENT,0.25)
panel.Parent = gui

-- Fondo imagen
local bg = Instance.new("ImageLabel")
bg.Size = UDim2.fromScale(1,1)
bg.BackgroundTransparency = 1
bg.Image = BACKGROUND_IMAGE
bg.ImageTransparency = 0.25
bg.ScaleType = Enum.ScaleType.Crop
bg.Parent = panel

-- Cabecera
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -20, 0, 54)
header.Position = UDim2.new(0,10,0,10)
header.BackgroundTransparency = 1
header.Text = "🌸  "..HUB_NAME.."  🌸"
header.Font = Enum.Font.FredokaOne
header.TextScaled = true
header.TextColor3 = Color3.fromRGB(245,245,245)
stroke(header,1.5,Color3.new(0,0,0),0.6)
header.Parent = panel

-- Botón cerrar y minimizar
local buttonsBar = Instance.new("Frame")
buttonsBar.Size = UDim2.new(1,-20,0,40)
buttonsBar.Position = UDim2.new(0,10,0,68)
buttonsBar.BackgroundTransparency = 1
buttonsBar.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0,110,1,0)
closeBtn.Position = UDim2.new(1,-110,0,0)
closeBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)
closeBtn.Text = "Cerrar"
closeBtn.TextColor3 = Color3.fromRGB(255,80,80)
closeBtn.Font = Enum.Font.FredokaOne
closeBtn.TextScaled = true
corner(closeBtn,10) stroke(closeBtn,1.5,Color3.fromRGB(60,60,60),0.2)
closeBtn.Parent = buttonsBar

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0,130,1,0)
minimizeBtn.Position = UDim2.new(1,-255,0,0)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(30,30,30)
minimizeBtn.Text = "Minimizar"
minimizeBtn.TextColor3 = Color3.fromRGB(230,230,230)
minimizeBtn.Font = Enum.Font.FredokaOne
minimizeBtn.TextScaled = true
corner(minimizeBtn,10) stroke(minimizeBtn,1.5,Color3.fromRGB(60,60,60),0.2)
minimizeBtn.Parent = buttonsBar

-- Contenedor de controles
local listHolder = Instance.new("Frame")
listHolder.Size = UDim2.new(1,-20,1,-(68+50+20))
listHolder.Position = UDim2.new(0,10,0,120)
listHolder.BackgroundTransparency = 0.25
listHolder.BackgroundColor3 = Color3.fromRGB(20,20,20)
corner(listHolder,12); stroke(listHolder,1.5,Color3.fromRGB(60,60,60),0.25)
padding(listHolder,8)
listHolder.Parent = panel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,8)
layout.Parent = listHolder

-- Estado
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,-8,0,28)
status.BackgroundTransparency = 1
status.Text = "Estado: cargando funciones..."
status.TextColor3 = Color3.fromRGB(220,220,220)
status.Font = Enum.Font.FredokaOne
status.TextScaled = true
status.Parent = listHolder

-- ======= Loader Redz =======
local function safe(p, f, ...)
    local ok, r = pcall(f, ...)
    if not ok then warn(r) end
    return ok, r
end

local redzLoaded = false
task.spawn(function()
    local ok, res = safe(pcall, function()
        return loadstring(game:HttpGet(REDZ_URL))()
    end)
    if ok then
        redzLoaded = true
        status.Text = "Estado: Redz cargado ✔"
    else
        status.Text = "Estado: error al cargar Redz ❌"
    end
end)

-- Utilidad para empujar opciones al entorno de Redz si existen
local function setRZOption(key, val)
    local env = getgenv and getgenv() or _G
    local opt = rawget(env, "rz_EnabledOptions")
    if opt then
        -- intenta varios nombres comunes
        opt[key] = val
        opt[tostring(key)] = val
    end
end

-- ======= Toggles =======
local showCoordsLabel = Instance.new("TextLabel")
showCoordsLabel.Size = UDim2.new(1,-8,0,28)
showCoordsLabel.BackgroundTransparency = 1
showCoordsLabel.Text = "Coords: OFF"
showCoordsLabel.TextColor3 = Color3.fromRGB(180,220,255)
showCoordsLabel.Font = Enum.Font.FredokaOne
showCoordsLabel.TextScaled = true
showCoordsLabel.Visible = false
showCoordsLabel.Parent = listHolder

local trackConn

local autoFarmToggle = makeToggle(listHolder, "Auto Farm", false, function(v)
    if redzLoaded then
        -- nombres típicos que usa redz; no falla si alguno no existe
        setRZOption("Auto Farm", v)
        setRZOption("AutoFarm", v)
        setRZOption("Auto Farm Level", v)
    end
end)

local espToggle = makeToggle(listHolder, "ESP", false, function(v)
    if redzLoaded then
        setRZOption("ESP", v)
        setRZOption("Esp", v)
        setRZOption("ESP Mobs", v)
        setRZOption("ESP Players", v)
        setRZOption("ESP Chests", v)
    end
end)

local coordsToggle = makeToggle(listHolder, "Mostrar Coordenadas", false, function(v)
    showCoordsLabel.Visible = v
    if v then
        if trackConn then trackConn:Disconnect() end
        trackConn = RS.RenderStepped:Connect(function()
            local ch = LocalPlayer.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            if hrp then
                local p = hrp.Position
                showCoordsLabel.Text = string.format("Coords: %.1f, %.1f, %.1f", p.X, p.Y, p.Z)
            end
        end)
    else
        if trackConn then trackConn:Disconnect() trackConn=nil end
        showCoordsLabel.Text = "Coords: OFF"
    end
end)

-- Botón “Panic / Stop”
local stopBtn = Instance.new("TextButton")
stopBtn.Size = UDim2.new(1,-8,0,36)
stopBtn.BackgroundColor3 = Color3.fromRGB(50,20,20)
stopBtn.TextColor3 = Color3.fromRGB(255,220,220)
stopBtn.Font = Enum.Font.FredokaOne
stopBtn.TextScaled = true
stopBtn.Text = "Parar Todo"
corner(stopBtn,8) stroke(stopBtn,1.5,Color3.fromRGB(90,60,60),0.25)
stopBtn.Parent = listHolder
stopBtn.MouseButton1Click:Connect(function()
    autoFarmToggle.Set(false)
    espToggle.Set(false)
    coordsToggle.Set(false)
end)

-- ======= Burbuja lógica abrir/cerrar =======
local dragging, dragStart, startPos
bubble.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = bubble.Position
    end
end)
bubble.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging = false
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        bubble.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local function togglePanel()
    panel.Visible = not panel.Visible
end
bubble.MouseButton1Click:Connect(togglePanel)
minimizeBtn.MouseButton1Click:Connect(function() panel.Visible=false end)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Mensaje inicial breve
local tip = Instance.new("TextLabel")
tip.Size = UDim2.new(1,0,0,22)
tip.Position = UDim2.new(0,0,1,-24)
tip.BackgroundTransparency = 1
tip.Text = "Consejo: mueve la burbuja y tócala para abrir/cerrar el panel."
tip.Font = Enum.Font.FredokaOne
tip.TextScaled = true
tip.TextColor3 = Color3.fromRGB(230,230,230)
tip.Parent = panel
Debris:AddItem(tip, 7)
