-- VENOM | TEST PANEL
-- Para usar em um jogo seu no Roblox Studio

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VENOM"
gui.ResetOnSpawn = false
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(230, 240)
frame.Position = UDim2.new(0.5, -115, 0.5, -120)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
frame.Parent = gui
frame.Active = true
frame.Draggable = true

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(139, 92, 246)
title.Text = "VENOM"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function createButton(name, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 42)
    button.Position = UDim2.new(0, 10, 0, position)
    button.BackgroundColor3 = Color3.fromRGB(35, 30, 45)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name .. " : OFF"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button
    return button
end

local espButton = createButton("ESP TESTE", 60)
local aimButton = createButton("MIRA TESTE", 110)
local closeButton = createButton("FECHAR", 160)

local espEnabled = false
local aimEnabled = false

espButton.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espButton.Text = "ESP TESTE : " .. (espEnabled and "ON" or "OFF")
end)

aimButton.MouseButton1Click:Connect(function()
    aimEnabled = not aimEnabled
    aimButton.Text = "MIRA TESTE : " .. (aimEnabled and "ON" or "OFF")
end)

closeButton.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("VENOM carregado!")
