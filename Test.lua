-- =============================================
-- MENÚ VERDE + SPEED RÁPIDO + PS LINE (ESP)
-- =============================================

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 360, 0, 500)
frame.Position = UDim2.new(0.02, 0, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(0, 80, 0)
frame.BorderSizePixel = 0
frame.Parent = screenGui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 15)

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,60)
title.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
title.Text = "🌿 MENÚ VERDE"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- VELOCIDAD (Muy Rápida)
local speedBox = Instance.new("TextBox")
speedBox.Position = UDim2.new(0.1,0,0.17,0)
speedBox.Size = UDim2.new(0.8,0,0,45)
speedBox.BackgroundColor3 = Color3.fromRGB(0, 55, 0)
speedBox.Text = "500"
speedBox.TextColor3 = Color3.new(1,1,1)
speedBox.TextScaled = true
speedBox.Parent = frame

local btnSpeed = Instance.new("TextButton")
btnSpeed.Position = UDim2.new(0.1,0,0.27,0)
btnSpeed.Size = UDim2.new(0.8,0,0,50)
btnSpeed.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
btnSpeed.Text = "🚀 ACTIVAR VELOCIDAD RÁPIDA"
btnSpeed.TextColor3 = Color3.new(1,1,1)
btnSpeed.TextScaled = true
btnSpeed.Parent = frame

-- FLY
local flying = false
local btnFly = Instance.new("TextButton")
btnFly.Position = UDim2.new(0.1,0,0.41,0)
btnFly.Size = UDim2.new(0.8,0,0,55)
btnFly.BackgroundColor3 = Color3.fromRGB(0, 160, 0)
btnFly.Text = "🟩 ACTIVAR VOLAR"
btnFly.TextColor3 = Color3.new(1,1,1)
btnFly.TextScaled = true
btnFly.Parent = frame

-- PS LINE (ESP)
local espEnabled = false
local lines = {}
local btnESP = Instance.new("TextButton")
btnESP.Position = UDim2.new(0.1,0,0.56,0)
btnESP.Size = UDim2.new(0.8,0,0,55)
btnESP.BackgroundColor3 = Color3.fromRGB(0, 160, 0)
btnESP.Text = "🔴 ACTIVAR PS LINE"
btnESP.TextColor3 = Color3.new(1,1,1)
btnESP.TextScaled = true
btnESP.Parent = frame

-- Info
local info = Instance.new("TextLabel")
info.Position = UDim2.new(0.05,0,0.78,0)
info.Size = UDim2.new(0.9,0,0,90)
info.BackgroundTransparency = 1
info.Text = "F = Abrir/Cerrar Menú\nWASD + Espacio = Volar\nPS Line marca enemigos en rojo"
info.TextColor3 = Color3.fromRGB(180,255,180)
info.TextScaled = true
info.Parent = frame

-- ================== FUNCIONES ==================

-- Velocidad Rápida
btnSpeed.MouseButton1Click:Connect(function()
    local speed = tonumber(speedBox.Text) or 500
    humanoid.WalkSpeed = speed
    btnSpeed.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
    btnSpeed.Text = "✅ VELOCIDAD ACTIVADA ("..speed..")"
    wait(1.5)
    btnSpeed.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    btnSpeed.Text = "🚀 ACTIVAR VELOCIDAD RÁPIDA"
end)

-- Fly
btnFly.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        btnFly.Text = "🟥 DESACTIVAR VOLAR"
        btnFly.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
        
        local bv = Instance.new("BodyVelocity", character.HumanoidRootPart)
        local bg = Instance.new("BodyGyro", character.HumanoidRootPart)
        bv.MaxForce = Vector3.new(1e5,1e5,1e5)
        bg.MaxTorque = Vector3.new(1e5,1e5,1e5)
        
        spawn(function()
            while flying and character:FindFirstChild("HumanoidRootPart") do
                local move = Vector3.new()
                local uis = game:GetService("UserInputService")
                local cam = workspace.CurrentCamera
                
                if uis:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
                if uis:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
                if uis:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
                if uis:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
                if uis:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
                if uis:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
                
                bv.Velocity = move.Unit * 130
                bg.CFrame = cam.CFrame
                game:GetService("RunService").Heartbeat:Wait()
            end
            if bv then bv:Destroy() end
            if bg then bg:Destroy() end
        end)
    else
        btnFly.Text = "🟩 ACTIVAR VOLAR"
        btnFly.BackgroundColor3 = Color3.fromRGB(0, 160, 0)
    end
end)

-- PS LINE (Marcar Enemigos)
btnESP.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    
    if espEnabled then
        btnESP.Text = "🟢 PS LINE ACTIVADO"
        btnESP.BackgroundColor3 = Color3.fromRGB(0, 255, 80)
        
        local function createESP(plr)
            if plr == player then return end
            local connection
            connection = plr.CharacterAdded:Connect(function(char)
                wait(1)
                local root = char:WaitForChild("HumanoidRootPart", 3)
                if root then
                    local line = Instance.new("BoxHandleAdornment")
                    line.Size = char:GetExtentsSize() + Vector3.new(3,3,3)
                    line.Adornee = root
                    line.AlwaysOnTop = true
                    line.Transparency = 0.5
                    line.Color3 = Color3.fromRGB(255, 0, 0)
                    line.ZIndex = 5
                    line.Parent = player:WaitForChild("PlayerGui")
                    table.insert(lines, line)
                end
            end)
            table.insert(lines, connection)
        end
        
        for _, p in pairs(game.Players:GetPlayers()) do
            createESP(p)
        end
        
        game.Players.PlayerAdded:Connect(createESP)
        
    else
        btnESP.Text = "🔴 ACTIVAR PS LINE"
        btnESP.BackgroundColor3 = Color3.fromRGB(0, 160, 0)
        for _, v in pairs(lines) do
            if v then v:Destroy() end
        end
        lines = {}
    end
end)

-- Cerrar / Abrir Menú con F
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F then
        frame.Visible = not frame.Visible
    end
end)

print("✅ Menú Verde listo - PS Line + Velocidad Rápida")
