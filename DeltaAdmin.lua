-- Delta Admin v2.0 - Infinite Yield Style
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Anti-Detect
getgenv().DeltaAdmin = true

-- Criar ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DeltaAdmin"
screenGui.ResetOnSpawn = false
screenGui.Parent = game.CoreGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 700, 0, 500)
mainFrame.Position = UDim2.new(0.5, -350, 0.5, -250)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 45)
titleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 90)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 200, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Δ Delta Admin v2.0"
titleLabel.TextColor3 = Color3.new(1,1,1)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = titleBar

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 40, 0, 30)
closeBtn.Position = UDim2.new(1, -50, 0, 7.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.new(1,1,1)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeBtn

-- Player List (Esquerda)
local playerList = Instance.new("ScrollingFrame")
playerList.Size = UDim2.new(0, 220, 1, -55)
playerList.Position = UDim2.new(0, 10, 0, 55)
playerList.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
playerList.BorderSizePixel = 0
playerList.ScrollBarThickness = 8
playerList.ScrollBarImageColor3 = Color3.fromRGB(100,100,100)
playerList.Parent = mainFrame

local playerCorner = Instance.new("UICorner")
playerCorner.CornerRadius = UDim.new(0, 10)
playerCorner.Parent = playerList

-- Search
local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -20, 0, 35)
searchBox.Position = UDim2.new(0, 10, 0, 5)
searchBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
searchBox.PlaceholderText = "🔍 Procurar jogador..."
searchBox.Text = ""
searchBox.TextColor3 = Color3.new(1,1,1)
searchBox.TextScaled = true
searchBox.Font = Enum.Font.Gotham
searchBox.Parent = playerList

local searchCorner = Instance.new("UICorner")
searchCorner.CornerRadius = UDim.new(0, 8)
searchCorner.Parent = searchBox

-- Commands (Direita)
local cmdFrame = Instance.new("ScrollingFrame")
cmdFrame.Size = UDim2.new(1, -250, 1, -55)
cmdFrame.Position = UDim2.new(0, 235, 0, 55)
cmdFrame.BackgroundTransparency = 1
cmdFrame.ScrollBarThickness = 8
cmdFrame.Parent = mainFrame

-- Funções Admin
local selectedPlayer = nil

local function getPlayer(name)
    name = name:lower()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Name:lower():find(name) or tostring(plr.UserId):find(name) then
            return plr
        end
    end
    return nil
end

local function createButton(name, func, color, pos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 160, 0, 45)
    btn.Position = pos
    btn.BackgroundColor3 = color
    btn.Text = name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.Parent = cmdFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        if selectedPlayer then
            func(selectedPlayer)
            print("✅ " .. name .. ": " .. selectedPlayer.Name)
        else
            game.StarterGui:SetCore("SendNotification", {
                Title = "Delta Admin";
                Text = "Selecione um jogador primeiro!";
                Duration = 3;
            })
        end
    end)
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {Size = UDim2.new(0, 170, 0, 48)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {Size = UDim2.new(0, 160, 0, 45)}):Play()
    end)
end

-- Criar botões
local btnY = 0
local buttons = {
    {"🔨 Kick", function(p) p:Kick("Delta Admin Kick") end, Color3.fromRGB(220, 60, 60)},
    {"💀 Kill", function(p) if p.Character then p.Character:FindFirstChildOfClass("Humanoid").Health = 0 end end, Color3.fromRGB(180, 50, 50)},
    {"🛡️ FF", function(p) 
        if p.Character then
            for _, part in pairs(p.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                    local ff = Instance.new("ForceField")
                    ff.Parent = part
                end
            end
        end 
    end, Color3.fromRGB(60, 160, 220)},
    {"✈️ Fly", function(p) print("Fly em desenvolvimento") end, Color3.fromRGB(100, 200, 100)},
    {"⚡ Speed", function(p) 
        if p.Character then p.Character.Humanoid.WalkSpeed = 100 end 
    end, Color3.fromRGB(255, 200, 50)},
    {"📍 TP", function(p) 
        if player.Character then
            player.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame
        end 
    end, Color3.fromRGB(150, 60, 220)}
}

for i, data in ipairs(buttons) do
    local row = math.floor((i-1)/3)
    local col = (i-1)%3
    createButton(data[1], data[2], data[3], UDim2.new(0, col*185, 0, btnY + row*55))
end

cmdFrame.CanvasSize = UDim2.new(0, 0, 0, math.ceil(#buttons/3)*55)

-- Update Player List
local function updatePlayers()
    for _, child in pairs(playerList:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    
    local yPos = 50
    for _, plr in pairs(Players:GetPlayers()) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -20, 0, 40)
        btn.Position = UDim2.new(0, 10, 0, yPos)
        btn.BackgroundColor3 = plr == player and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(50, 50, 50)
        btn.Text = plr.Name .. "
[" .. plr.UserId .. "]"
        btn.TextColor3 = Color3.new(1,1,1)
        btn.TextScaled = true
        btn.Font = Enum.Font.Gotham
        btn.TextYAlignment = Enum.TextYAlignment.Top
        btn.Parent = playerList
        
        local pCorner = Instance.new("UICorner")
        pCorner.CornerRadius = UDim.new(0, 8)
        pCorner.Parent = btn
        
        btn.MouseButton1Click:Connect(function()
            selectedPlayer = plr
            for _, other in pairs(playerList:GetChildren()) do
                if other:IsA("TextButton") then
                    other.BackgroundColor3 = other.Text:find(plr.Name) and Color3.fromRGB(0, 170, 0) or (plr == player and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(50, 50, 50))
                end
            end
        end)
        
        yPos = yPos + 45
    end
    
    playerList.CanvasSize = UDim2.new(0, 0, 0, yPos)
end

-- Toggle com ";"
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Semicolon then
        mainFrame.Visible = not mainFrame.Visible
    end
end)

-- Close button
closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

-- Drag
local dragging = false
local dragStart = nil
local startPos = nil

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Auto update
spawn(function()
    while wait(2) do
        updatePlayers()
    end
end)

updatePlayers()

print("🌟 Delta Admin carregado! Pressione ';' para abrir!")
game.StarterGui:SetCore("SendNotification", {
    Title = "Delta Admin";
    Text = "Carregado! Pressione ';' para abrir";
    Duration = 5;
})
