-- LocalScript en StarterPlayerScripts (RAW / DELTA)

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")

-- ===== PERSONAJE =====
local Character = Player.Character or Player.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")

Player.CharacterAdded:Connect(function(char)
    Character = char
    HRP = char:WaitForChild("HumanoidRootPart")
end)

-- ===== GUI PRINCIPAL =====
local gui = Instance.new("ScreenGui")
gui.Name = "MultiTP_HUB"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

-- ===== FRAME PRINCIPAL =====
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 350)
frame.Position = UDim2.new(0.5, -175, 0.5, -200)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

-- ===== BARRA DE TÍTULO =====
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1,0,0,30)
titleBar.Position = UDim2.new(0,0,0,0)
titleBar.BackgroundColor3 = Color3.fromRGB(50,50,50)
titleBar.Parent = frame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1,0,1,0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "MULTI TP HUB"
titleLabel.TextColor3 = Color3.new(1,1,1)
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 18
titleLabel.Parent = titleBar

-- ===== BOTÓN DE MINIMIZAR =====
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 30, 0, 30)
minBtn.Position = UDim2.new(1, -35, 0, 0)
minBtn.Text = "-"
minBtn.Font = Enum.Font.SourceSansBold
minBtn.TextSize = 20
minBtn.TextColor3 = Color3.new(1,1,1)
minBtn.BackgroundColor3 = Color3.fromRGB(80,80,80)
minBtn.Parent = titleBar
Instance.new("UICorner", minBtn)

-- ===== SCROLLING FRAME =====
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -10, 1, -40)
scroll.Position = UDim2.new(0,5,0,35)
scroll.CanvasSize = UDim2.new(0,0,0,0)
scroll.ScrollBarThickness = 8
scroll.BackgroundTransparency = 1
scroll.Parent = frame

local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Vertical
layout.Padding = UDim.new(0, 10)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = scroll

-- ===== DRAG FRAME (SOLO BARRA TÍTULO) =====
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- ===== FUNCIÓN CREAR FILA DE BOTONES =====
local function createRow(buttons)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -20, 0, 45)
    row.BackgroundTransparency = 1
    row.Parent = scroll

    local rowLayout = Instance.new("UIListLayout")
    rowLayout.FillDirection = Enum.FillDirection.Horizontal
    rowLayout.Padding = UDim.new(0, 10)
    rowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    rowLayout.Parent = row

    for _, info in ipairs(buttons) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 140, 0, 40)
        btn.Text = info.name
        btn.TextSize = 15
        btn.Font = Enum.Font.SourceSansBold
        btn.TextColor3 = Color3.new(0,0,0)
        btn.BackgroundColor3 = info.color
        btn.Parent = row
        Instance.new("UICorner", btn)

        btn.MouseButton1Click:Connect(function()
            if info.func then
                info.func()
            elseif HRP then
                HRP.CFrame = CFrame.new(info.pos + Vector3.new(0, 3, 0))
            end
        end)
    end

    scroll.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 20)
end

-- ===== FILAS DE TELEPORT =====
-- Rojo
createRow({
    { name = "Cubo rojo", pos = Vector3.new(48, 6, -1), color = Color3.fromRGB(170, 50, 50) },
    { name = "Puerta roja", pos = Vector3.new(217, 2, 29), color = Color3.fromRGB(170, 50, 50) }
})

-- Gris
createRow({
    { name = "Destornillador", pos = Vector3.new(230, 6, 21), color = Color3.fromRGB(90, 90, 90) },
    { name = "Ventilación", pos = Vector3.new(128, 2, 56), color = Color3.fromRGB(90, 90, 90) }
})

-- Naranja
createRow({
    { name = "Cubo naranja", pos = Vector3.new(824, 69, -625), color = Color3.fromRGB(255, 140, 0) },
    { name = "Puerta naranja", pos = Vector3.new(271, 2, 41), color = Color3.fromRGB(255, 140, 0) }
})

-- Amarillo
createRow({
    { name = "Cubo amarillo", pos = Vector3.new(279, 6, 42), color = Color3.fromRGB(255, 215, 0) },
    { name = "Puerta amarillo", pos = Vector3.new(205, 2, -54), color = Color3.fromRGB(255, 215, 0) }
})

-- Verde
createRow({
    { name = "Cubo verde", pos = Vector3.new(715, 151, 373), color = Color3.fromRGB(0, 200, 0) },
    { name = "Puerta verde", pos = Vector3.new(324, 2, 89), color = Color3.fromRGB(0, 200, 0) }
})

-- Teal
createRow({
    { name = "Cubo teal", pos = Vector3.new(358, 6, 106), color = Color3.fromRGB(0, 180, 170) },
    { name = "Puerta teal", pos = Vector3.new(861, 69, -595), color = Color3.fromRGB(0, 180, 170) }
})

-- Triángulo
createRow({
    { name = "Cubo triángulo", pos = Vector3.new(867, 72, -593), color = Color3.fromRGB(128, 0, 128) },
    { name = "Puerta triángulo", pos = Vector3.new(323, 2, 91), color = Color3.fromRGB(128, 0, 128) }
})

-- Azul oscuro
createRow({
    { name = "Cubo azul", pos = Vector3.new(323, 6, 115), color = Color3.fromRGB(0, 0, 139) },
    { name = "Puerta azul", pos = Vector3.new(288, 2, -124), color = Color3.fromRGB(0, 0, 139) }
})

-- Sierra
createRow({
    { name = "Sierra", pos = Vector3.new(247, 6, -128), color = Color3.fromRGB(90, 90, 90) },
    { name = "Uso de la sierra", pos = Vector3.new(191, 2, -57), color = Color3.fromRGB(170, 50, 50) }
})

-- Morado
createRow({
    { name = "Cubo morado", pos = Vector3.new(856, 42, -74), color = Color3.fromRGB(128, 0, 128) },
    { name = "Puerta morada", pos = Vector3.new(215, 2, -149), color = Color3.fromRGB(128, 0, 128) }
})

-- Marrón
createRow({
    { name = "Tablón", pos = Vector3.new(189, 2, -75), color = Color3.fromRGB(139, 69, 19) },
    { name = "Uso del tablón", pos = Vector3.new(246, 27, -63), color = Color3.fromRGB(139, 69, 19) }
})

-- Martillo
createRow({
    { name = "Martillo", pos = Vector3.new(249, 27, -22), color = Color3.fromRGB(169,169,169) },
    { name = "Uso del martillo", pos = Vector3.new(226, 2, 14), color = Color3.fromRGB(169,169,169) }
})

-- Rosa
createRow({
    { name = "Cubo rosa", pos = Vector3.new(228, 2, 4), color = Color3.fromRGB(255, 105, 180) },
    { name = "Puerta rosa", pos = Vector3.new(350, 2, 5), color = Color3.fromRGB(255, 105, 180) }
})

-- Llave
createRow({
    { name = "Llave", pos = Vector3.new(362, 6, 6), color = Color3.fromRGB(204, 153, 0) },
    { name = "Uso de la llave", pos = Vector3.new(709, 151, 325), color = Color3.fromRGB(204, 153, 0) }
})

-- Blanco
createRow({
    { name = "Cubo blanco", pos = Vector3.new(-167, -62, -369), color = Color3.fromRGB(255, 255, 255) },
    { name = "Puerta blanca", pos = Vector3.new(-21, 2, 19), color = Color3.fromRGB(255, 255, 255) }
})

-- ===== PIXELS =====
createRow({
    { name = "Pixel 1", pos = Vector3.new(108, 2, -52), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 2", pos = Vector3.new(108, 6, 73), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 3", pos = Vector3.new(216, 2, 72), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 4", pos = Vector3.new(175, 2, -131), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 5", pos = Vector3.new(107, 6, -4), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 6", pos = Vector3.new(313, 31, -126), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 7", pos = Vector3.new(824, 69, -617), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 8", pos = Vector3.new(714, 151, 367), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 9", pos = Vector3.new(361, 6, 105), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 10", pos = Vector3.new(867, 72, -592), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 11", pos = Vector3.new(855, 42, -69), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 12", pos = Vector3.new(192, 27, -115), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 13", pos = Vector3.new(707, 155, 298), color = Color3.fromRGB(255,255,255) }
})

-- COLECTAR PIXELS
createRow({
    { name = "Colectar Pixels", pos = Vector3.new(0,0,0), color = Color3.fromRGB(255,255,255), 
      func = function()
          loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text31/refs/heads/main/Text31.lua", true))()
      end 
    }
})

-- ===== LOGICA DE MINIMIZAR =====
local minimized = false
local originalSize = frame.Size

minBtn.MouseButton1Click:Connect(function()
    if not minimized then
        frame.Size = UDim2.new(0, 350, 0, 30) -- Solo barra de título visible
        scroll.Visible = false
        minimized = true
        minBtn.Text = "+"
    else
        frame.Size = originalSize
        scroll.Visible = true
        minimized = false
        minBtn.Text = "-"
    end
end)
