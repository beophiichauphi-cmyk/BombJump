-- // Bomb Jump V2 | KDML Style | Delta (Bản Click Chuẩn Sát Bàn Chân + Chỉnh Jump + Cooldown 21s)
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")

local LP = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local Humanoid = Char:WaitForChild("Humanoid")
local HRP = Char:WaitForChild("HumanoidRootPart")
local Camera = workspace.CurrentCamera

-- Mặc định Jump ban đầu là 55 theo ý bạn nè
local selectedJumpPower = 55 

LP.CharacterAdded:Connect(function(c)
    Char = c
    Humanoid = c:WaitForChild("Humanoid")
    HRP = c:WaitForChild("HumanoidRootPart")
end)

-- // GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BombJumpV2"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BackgroundTransparency = 0.5
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.85, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 80, 0, 80)
MainFrame.Active = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 255, 255)
MainStroke.Thickness = 1.5
MainStroke.Transparency = 0.6
MainStroke.Parent = MainFrame

-- // Kéo thả
local dragging, dragInput, dragStart, startPos
local canDrag = true

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if canDrag then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging and canDrag then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- // Nút Bomb
local BombButton = Instance.new("TextButton")
BombButton.Parent = MainFrame
BombButton.BackgroundTransparency = 1
BombButton.Size = UDim2.new(1, -20, 1, -20)
BombButton.Position = UDim2.new(0, 10, 0, 10)
BombButton.Text = "💣"
BombButton.TextScaled = true
BombButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BombButton.Font = Enum.Font.GothamBold

-- // Nút Cài đặt
local SettingsBtn = Instance.new("TextButton")
SettingsBtn.Parent = MainFrame
SettingsBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SettingsBtn.BackgroundTransparency = 0.5
SettingsBtn.BorderSizePixel = 0
SettingsBtn.Size = UDim2.new(0, 16, 0, 16)
SettingsBtn.Position = UDim2.new(1, -18, 0, 2)
SettingsBtn.Text = "⚙"
SettingsBtn.TextScaled = true
SettingsBtn.TextColor3 = Color3.fromRGB(200, 200, 200)

-- Tăng kích thước SettingsFrame tí để chứa thêm nút Jump
local SettingsFrame = Instance.new("Frame")
SettingsFrame.Parent = MainFrame
SettingsFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SettingsFrame.BackgroundTransparency = 0.3
SettingsFrame.BorderSizePixel = 0
SettingsFrame.Position = UDim2.new(1, 5, 0, 0)
SettingsFrame.Size = UDim2.new(0, 100, 0, 85) -- Tăng chiều cao lên 85
SettingsFrame.Visible = false

local SettingsCorner = Instance.new("UICorner")
SettingsCorner.CornerRadius = UDim.new(0, 6)
SettingsCorner.Parent = SettingsFrame

local SettingsStroke = Instance.new("UIStroke")
SettingsStroke.Color = Color3.fromRGB(255, 255, 255)
SettingsStroke.Thickness = 1
SettingsStroke.Transparency = 0.7
SettingsStroke.Parent = SettingsFrame

-- Nút Khóa Drag
local LockDragBtn = Instance.new("TextButton")
LockDragBtn.Parent = SettingsFrame
LockDragBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
LockDragBtn.BorderSizePixel = 0
LockDragBtn.Size = UDim2.new(1, -10, 0, 20)
LockDragBtn.Position = UDim2.new(0, 5, 0, 5)
LockDragBtn.Text = "Lock Drag: OFF"
LockDragBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LockDragBtn.TextScaled = true
LockDragBtn.Font = Enum.Font.Gotham

local LockCorner = Instance.new("UICorner")
LockCorner.CornerRadius = UDim.new(0, 4)
LockCorner.Parent = LockDragBtn

-- Nút Chỉnh Size
local SizeSlider = Instance.new("TextButton")
SizeSlider.Parent = SettingsFrame
SizeSlider.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
SizeSlider.BorderSizePixel = 0
SizeSlider.Size = UDim2.new(1, -10, 0, 20)
SizeSlider.Position = UDim2.new(0, 5, 0, 30)
SizeSlider.Text = "Size: 80"
SizeSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
SizeSlider.TextScaled = true
SizeSlider.Font = Enum.Font.Gotham

local SizeCorner = Instance.new("UICorner")
SizeCorner.CornerRadius = UDim.new(0, 4)
SizeCorner.Parent = SizeSlider

-- NÚT MỚI: CHỈNH ĐỘ CAO NHẢY (JUMP POWER)
local JumpSlider = Instance.new("TextButton")
JumpSlider.Parent = SettingsFrame
JumpSlider.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
JumpSlider.BorderSizePixel = 0
JumpSlider.Size = UDim2.new(1, -10, 0, 20)
JumpSlider.Position = UDim2.new(0, 5, 0, 55)
JumpSlider.Text = "Jump: 55"
JumpSlider.TextColor3 = Color3.fromRGB(150, 255, 150) -- Cho màu xanh lá dễ nhìn
JumpSlider.TextScaled = true
JumpSlider.Font = Enum.Font.Gotham

local JumpCorner = Instance.new("UICorner")
JumpCorner.CornerRadius = UDim.new(0, 4)
JumpCorner.Parent = JumpSlider

SettingsBtn.MouseButton1Click:Connect(function()
    SettingsFrame.Visible = not SettingsFrame.Visible
end)

LockDragBtn.MouseButton1Click:Connect(function()
    canDrag = not canDrag
    LockDragBtn.Text = canDrag and "Lock Drag: OFF" or "Lock Drag: ON"
end)

local currentSize = 80
SizeSlider.MouseButton1Click:Connect(function()
    currentSize = currentSize == 80 and 60 or currentSize == 60 and 100 or 80
    MainFrame.Size = UDim2.new(0, currentSize, 0, currentSize)
    SizeSlider.Text = "Size: " .. currentSize
end)

-- Logic đổi độ cao Nhảy khi nhấn nút (bạn thích số mấy thì cứ đổi các số trong này nhé)
JumpSlider.MouseButton1Click:Connect(function()
    if selectedJumpPower == 55 then
        selectedJumpPower = 65
    elseif selectedJumpPower == 65 then
        selectedJumpPower = 75
    elseif selectedJumpPower == 75 then
        selectedJumpPower = 50
    else
        selectedJumpPower = 55
    end
    JumpSlider.Text = "Jump: " .. selectedJumpPower
end)

-- // TÌM BOMB
local function findBomb()
    for _, tool in pairs(LP.Backpack:GetChildren()) do
        if tool:IsA("Tool") and (string.find(string.lower(tool.Name), "bomb") or string.find(string.lower(tool.Name), "prank")) then
            return tool
        end
    end
    for _, tool in pairs(Char:GetChildren()) do
        if tool:IsA("Tool") and (string.find(string.lower(tool.Name), "bomb") or string.find(string.lower(tool.Name), "prank")) then
            return tool
        end
    end
    return nil
end

-- // COMBO FIXED V3.1: CLICK DƯỚI BÀN CHÂN + ĐỘ CAO TÙY CHỈNH
local isCooldown = false

local function doBombJump()
    if isCooldown or not Humanoid or not HRP then return end
    
    local bomb = findBomb()
    if bomb then
        isCooldown = true
        
        -- 1. Lưu góc camera cũ và dìm góc nhìn sát thắt lưng, chúc thẳng xuống chân
        local oldCFrame = Camera.CFrame
        Camera.CFrame = CFrame.new(HRP.Position + Vector3.new(0, 2, 0), HRP.Position - Vector3.new(0, 3, 0))
        
        -- 2. Equip bom lên tay
        Humanoid:EquipTool(bomb)
        
        -- Chờ bom lên tay hoàn chỉnh
        local timeout = 0
        while bomb.Parent ~= Char and timeout < 15 do 
            task.wait() 
            timeout = timeout + 1
        end
        
        -- 3. Click giả lập ngay tại tâm bàn chân
        task.spawn(function()
            bomb:Activate()
            
            pcall(function()
                local centerX = Camera.ViewportSize.X / 2
                local centerY = Camera.ViewportSize.Y / 2
                VirtualUser:Button1Down(Vector2.new(centerX, centerY))
                task.wait(0.01)
                VirtualUser:Button1Up(Vector2.new(centerX, centerY))
            end)
            
            -- Đồng bộ RemoteEvent nếu có
            for _, child in pairs(bomb:GetDescendants()) do
                if child:IsA("RemoteEvent") and (string.find(string.lower(child.Name), "click") or string.find(string.lower(child.Name), "use") or string.find(string.lower(child.Name), "place")) then
                    child:FireServer(HRP.Position - Vector3.new(0, 3, 0))
                end
            end
        end)
        
        -- 4. Áp dụng độ cao Jump đã chọn trong Settings để nhảy lên + Trả lại camera cũ
        Humanoid.JumpPower = selectedJumpPower
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        task.wait()
        Camera.CFrame = oldCFrame
        
        -- 5. Thời gian hồi chiêu 21 giây hiển thị mượt mà
        task.spawn(function()
            for i = 21, 1, -1 do
                BombButton.Text = tostring(i)
                BombButton.TextColor3 = Color3.fromRGB(255, 100, 100)
                task.wait(1)
            end
            BombButton.Text = "💣"
            BombButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            isCooldown = false
        end)
    else
        BombButton.Text = "❌"
        task.wait(0.3)
        BombButton.Text = "💣"
    end
end

-- Kích hoạt bằng nút hoặc phím R
BombButton.MouseButton1Click:Connect(doBombJump)

UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.R then
        doBombJump()
    end
end)

-- Hiệu ứng co giãn nút khi bấm
BombButton.MouseButton1Down:Connect(function()
    if isCooldown then return end
    TweenService:Create(MainFrame, TweenInfo.new(0.1), {Size = UDim2.new(0, currentSize - 4, 0, currentSize - 4)}):Play()
end)
BombButton.MouseButton1Up:Connect(function()
    if isCooldown then return end
    TweenService:Create(MainFrame, TweenInfo.new(0.1), {Size = UDim2.new(0, currentSize, 0, currentSize)}):Play()
end)
