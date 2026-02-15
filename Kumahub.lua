local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local savedPosition = nil
local screenGui = nil

local function createGUI()
    if screenGui and screenGui.Parent then
        screenGui:Destroy()
    end
    
    screenGui = Instance.new("ScreenGui")
    screenGui.Name = "KumaHub"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 220, 0, 150)
    frame.Position = UDim2.new(0.5, -110, 0.5, -75)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    frame.BackgroundTransparency = 0.1
    frame.BorderSizePixel = 0
    frame.Active = true
    frame.Draggable = true
    frame.Parent = screenGui

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 12)
    uiCorner.Parent = frame

    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 35)
    titleBar.Position = UDim2.new(0, 0, 0, 0)
    titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    titleBar.BorderSizePixel = 0
    titleBar.Parent = frame

    local titleBarCorner = Instance.new("UICorner")
    titleBarCorner.CornerRadius = UDim.new(0, 12)
    titleBarCorner.Parent = titleBar

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -45, 1, 0)
    title.Position = UDim2.new(0, 10, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "🐻 KUMA HUB"
    title.TextColor3 = Color3.fromRGB(255, 200, 100)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = titleBar

    local closeButton = Instance.new("TextButton")
    closeButton.Size = UDim2.new(0, 30, 0, 30)
    closeButton.Position = UDim2.new(1, -35, 0, 2.5)
    closeButton.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
    closeButton.Text = "✕"
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.TextScaled = true
    closeButton.Font = Enum.Font.GothamBold
    closeButton.BorderSizePixel = 0
    closeButton.Parent = titleBar

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = closeButton

    local buttonContainer = Instance.new("Frame")
    buttonContainer.Name = "ButtonContainer"
    buttonContainer.Size = UDim2.new(1, -20, 1, -55)
    buttonContainer.Position = UDim2.new(0, 10, 0, 45)
    buttonContainer.BackgroundTransparency = 1
    buttonContainer.Parent = frame

    local tpButton = Instance.new("TextButton")
    tpButton.Size = UDim2.new(1, 0, 0, 40)
    tpButton.Position = UDim2.new(0, 0, 0, 0)
    tpButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    tpButton.Text = "✨ TELEPORTAR"
    tpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    tpButton.TextScaled = true
    tpButton.Font = Enum.Font.GothamBold
    tpButton.Parent = buttonContainer

    local tpCorner = Instance.new("UICorner")
    tpCorner.CornerRadius = UDim.new(0, 8)
    tpCorner.Parent = tpButton

    local saveButton = Instance.new("TextButton")
    saveButton.Size = UDim2.new(1, 0, 0, 40)
    saveButton.Position = UDim2.new(0, 0, 0, 50)
    saveButton.BackgroundColor3 = Color3.fromRGB(0, 170, 85)
    saveButton.Text = "💾 SALVAR POSIÇÃO"
    saveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    saveButton.TextScaled = true
    saveButton.Font = Enum.Font.GothamBold
    saveButton.Parent = buttonContainer

    local saveCorner = Instance.new("UICorner")
    saveCorner.CornerRadius = UDim.new(0, 8)
    saveCorner.Parent = saveButton

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1, 0, 0, 25)
    statusLabel.Position = UDim2.new(0, 0, 1, -25)
    statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    statusLabel.Text = "⏳ Pronto"
    statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    statusLabel.TextScaled = true
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.Parent = buttonContainer

    local statusCorner = Instance.new("UICorner")
    statusCorner.CornerRadius = UDim.new(0, 8)
    statusCorner.Parent = statusLabel

    local function fechar()
        screenGui:Destroy()
        screenGui = nil
    end

    closeButton.MouseButton1Click:Connect(fechar)

    local function savePosition()
        local character = player.Character
        if character then
            local rootPart = character:FindFirstChild("HumanoidRootPart")
            if rootPart then
                savedPosition = rootPart.Position
                statusLabel.Text = "✅ Salvo!"
                statusLabel.BackgroundColor3 = Color3.fromRGB(0, 170, 85)
                
                saveButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                task.wait(0.2)
                saveButton.BackgroundColor3 = Color3.fromRGB(0, 170, 85)
                
                task.wait(1)
                statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
                statusLabel.Text = "⏳ Pronto"
            end
        end
    end

    local function teleport()
        if savedPosition then
            local character = player.Character
            if character then
                local rootPart = character:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    rootPart.CFrame = CFrame.new(savedPosition)
                    
                    statusLabel.Text = "✨ Teleportado!"
                    statusLabel.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
                    
                    tpButton.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
                    task.wait(0.2)
                    tpButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
                    
                    task.wait(1)
                    statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
                    statusLabel.Text = "⏳ Pronto"
                else
                    statusLabel.Text = "❌ Erro!"
                    statusLabel.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
                    task.wait(1)
                    statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
                    statusLabel.Text = "⏳ Pronto"
                end
            else
                statusLabel.Text = "❌ Erro!"
                statusLabel.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
                task.wait(1)
                statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
                statusLabel.Text = "⏳ Pronto"
            end
        else
            statusLabel.Text = "❌ Sem posição!"
            statusLabel.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
            
            tpButton.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
            task.wait(0.2)
            tpButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
            
            task.wait(1)
            statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            statusLabel.Text = "⏳ Pronto"
        end
    end

    saveButton.MouseButton1Click:Connect(savePosition)
    tpButton.MouseButton1Click:Connect(teleport)

    player.CharacterAdded:Connect(function()
        statusLabel.Text = "⏳ Pronto"
    end)

    player.CharacterRemoving:Connect(function()
        statusLabel.Text = "⏳ ..."
        statusLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    end)

    statusLabel.Text = "⏳ Pronto"
end

createGUI()

playerGui.ChildRemoved:Connect(function(child)
    if child.Name == "KumaHub" then
        task.wait(0.1)
        createGUI()
    end
end)
