-- NIGHTFALL v5 - NEVERLOSE STYLE (BHOOP + FIXED SOUND & WALLBANG)
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local LP = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

_G.NightFall = {
    -- Rage
    AimEnabled = false,
    WallBang = false,
    FovSize = 120,
    Smoothness = 6,
    Hitbox = false,
    HitboxSize = 5,
    -- Legit
    Bhop = false,
    -- Visual
    ESP = false,
    Tracers = false,
    ShootSound = false,
    Spinbot = false,
    ThirdPerson = false
}

local function GetContainer()
    local success, result = pcall(function()
        if gethui then return gethui() end
        if syn and syn.protect_gui then return CoreGui end
        return LP:FindFirstChildOfClass("PlayerGui") or CoreGui
    end)
    return success and result or CoreGui
end

local TargetContainer = GetContainer()

if TargetContainer:FindFirstChild("NightFallUI") then
    TargetContainer.NightFallUI:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "NightFallUI"
Gui.Parent = TargetContainer
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local OpenBtn = Instance.new("TextButton")
OpenBtn.Parent = Gui
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 10, 0.5, -25)
OpenBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
OpenBtn.Text = "NF"
OpenBtn.TextColor3 = Color3.fromRGB(0, 215, 255)
OpenBtn.Font = Enum.Font.GothamBlack
OpenBtn.TextSize = 15
OpenBtn.Visible = false
OpenBtn.ZIndex = 1000
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 12)
local OpenStroke = Instance.new("UIStroke", OpenBtn)
OpenStroke.Color = Color3.fromRGB(0, 215, 255)
OpenStroke.Thickness = 1.5

local Main = Instance.new("Frame")
Main.Parent = Gui
Main.Size = UDim2.new(0, 420, 0, 320)
Main.Position = UDim2.new(0.5, -210, 0.5, -160)
Main.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
Main.Visible = true
Main.Active = true
Main.Draggable = true
Main.ZIndex = 999
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Border = Instance.new("UIStroke")
Border.Parent = Main
Border.Color = Color3.fromRGB(25, 25, 30)
Border.Thickness = 1.5

local Header = Instance.new("Frame")
Header.Parent = Main
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local AccentLine = Instance.new("Frame")
AccentLine.Parent = Header
AccentLine.Size = UDim2.new(1, 0, 0, 2)
AccentLine.Position = UDim2.new(0, 0, 1, -2)
AccentLine.BackgroundColor3 = Color3.fromRGB(0, 215, 255)
AccentLine.BorderSizePixel = 0

local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "NIGHTFALL"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton")
MinBtn.Parent = Header
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -34, 0.5, -13)
MinBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 12
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = true
    OpenBtn.Visible = false
end)

local TabHolder = Instance.new("Frame")
TabHolder.Parent = Main
TabHolder.Size = UDim2.new(0, 110, 1, -40)
TabHolder.Position = UDim2.new(0, 0, 0, 40)
TabHolder.BackgroundColor3 = Color3.fromRGB(10, 10, 12)

local TabLayout = Instance.new("UIListLayout")
TabLayout.Parent = TabHolder
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Padding = UDim.new(0, 5)

local TabPadding = Instance.new("UIPadding")
TabPadding.Parent = TabHolder
TabPadding.PaddingTop = UDim.new(0, 10)
TabPadding.PaddingLeft = UDim.new(0, 8)

local Content = Instance.new("Frame")
Content.Parent = Main
Content.Size = UDim2.new(1, -120, 1, -50)
Content.Position = UDim2.new(0, 115, 0, 45)
Content.BackgroundTransparency = 1

local Pages = {}
local TabButtons = {}

local function CreateTab(name)
    local btn = Instance.new("TextButton")
    btn.Parent = TabHolder
    btn.Size = UDim2.new(0.95, 0, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(140, 140, 150)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local page = Instance.new("ScrollingFrame")
    page.Parent = Content
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Color3.fromRGB(0, 215, 255)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    
    local layout = Instance.new("UIListLayout")
    layout.Parent = page
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 6)
    
    Pages[name] = page
    TabButtons[name] = btn
    
    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        page.Visible = true
        for _, b in pairs(TabButtons) do
            b.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
            b.TextColor3 = Color3.fromRGB(140, 140, 150)
        end
        btn.BackgroundColor3 = Color3.fromRGB(0, 215, 255)
        btn.TextColor3 = Color3.fromRGB(0, 0, 0)
    end)
    
    return page
end

local RagePage = CreateTab("Rage")
local LegitPage = CreateTab("Legit")
local VisualPage = CreateTab("Visual")

Pages["Rage"].Visible = true
TabButtons["Rage"].BackgroundColor3 = Color3.fromRGB(0, 215, 255)
TabButtons["Rage"].TextColor3 = Color3.fromRGB(0, 0, 0)

local function AddToggle(page, text, key)
    local c = Instance.new("Frame")
    c.Parent = page
    c.Size = UDim2.new(0.95, 0, 0, 34)
    c.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    Instance.new("UICorner", c).CornerRadius = UDim.new(0, 6)
    
    local btn = Instance.new("TextButton")
    btn.Parent = c
    btn.Size = UDim2.new(1, -45, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(200, 200, 210)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Position = UDim2.new(0, 8, 0, 0)
    
    local dot = Instance.new("Frame")
    dot.Parent = c
    dot.Size = UDim2.new(0, 14, 0, 14)
    dot.Position = UDim2.new(1, -24, 0.5, -7)
    dot.BackgroundColor3 = _G.NightFall[key] and Color3.fromRGB(0, 215, 255) or Color3.fromRGB(35, 35, 40)
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    
    btn.MouseButton1Click:Connect(function()
        _G.NightFall[key] = not _G.NightFall[key]
        dot.BackgroundColor3 = _G.NightFall[key] and Color3.fromRGB(0, 215, 255) or Color3.fromRGB(35, 35, 40)
    end)
end

local function AddSlider(page, text, key, min, max)
    local c = Instance.new("Frame")
    c.Parent = page
    c.Size = UDim2.new(0.95, 0, 0, 46)
    c.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    Instance.new("UICorner", c).CornerRadius = UDim.new(0, 6)
    
    local label = Instance.new("TextLabel")
    label.Parent = c
    label.Size = UDim2.new(1, -20, 0, 20)
    label.Position = UDim2.new(0, 8, 0, 2)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. _G.NightFall[key]
    label.TextColor3 = Color3.fromRGB(200, 200, 210)
    label.Font = Enum.Font.Gotham
    label.TextSize = 10
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    local minus = Instance.new("TextButton")
    minus.Parent = c
    minus.Size = UDim2.new(0, 25, 0, 18)
    minus.Position = UDim2.new(0, 8, 0, 23)
    minus.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    minus.Text = "-"
    minus.TextColor3 = Color3.fromRGB(255, 255, 255)
    minus.TextSize = 11
    Instance.new("UICorner", minus).CornerRadius = UDim.new(0, 4)
    
    local plus = Instance.new("TextButton")
    plus.Parent = c
    plus.Size = UDim2.new(0, 25, 0, 18)
    plus.Position = UDim2.new(1, -33, 0, 23)
    plus.BackgroundColor3 = Color3.fromRGB(0, 215, 255)
    plus.Text = "+"
    plus.TextColor3 = Color3.fromRGB(0, 0, 0)
    plus.TextSize = 11
    Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 4)
    
    minus.MouseButton1Click:Connect(function()
        if _G.NightFall[key] > min then
            _G.NightFall[key] = _G.NightFall[key] - 1
            label.Text = text .. ": " .. _G.NightFall[key]
        end
    end)
    
    plus.MouseButton1Click:Connect(function()
        if _G.NightFall[key] < max then
            _G.NightFall[key] = _G.NightFall[key] + 1
            label.Text = text .. ": " .. _G.NightFall[key]
        end
    end)
end

AddToggle(RagePage, "Aim Assist", "AimEnabled")
AddToggle(RagePage, "WallBang (Прострел сквозь стены)", "WallBang")
AddSlider(RagePage, "FOV Size", "FovSize", 30, 300)
AddToggle(RagePage, "Hitbox Expand", "Hitbox")
AddSlider(RagePage, "Hitbox Size", "HitboxSize", 0, 16)

AddToggle(LegitPage, "BunnyHop (Низкий и быстрый прыжок)", "Bhop")
AddSlider(LegitPage, "Aim Smoothness", "Smoothness", 1, 15)

AddToggle(VisualPage, "Red Highlight ESP", "ESP")
AddToggle(VisualPage, "Bullet Tracers", "Tracers")
AddToggle(VisualPage, "Shoot Sound", "ShootSound")
AddToggle(VisualPage, "Spinbot", "Spinbot")
AddToggle(VisualPage, "Third Person", "ThirdPerson")

local function IsTeammate(player)
    if player == LP then return true end
    if LP.Team and player.Team and LP.Team == player.Team then return true end
    if player:GetAttribute("Team") and LP:GetAttribute("Team") then
        if player:GetAttribute("Team") == LP:GetAttribute("Team") then return true end
    end
    return false
end

local function IsVisible(targetPart, char)
    local origin = Camera.CFrame.Position
    local direction = (targetPart.Position - origin)
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = {LP.Character, char}
    raycastParams.IgnoreWater = true

    local result = workspace:Raycast(origin, direction, raycastParams)
    return (not result or result.Instance:IsDescendantOf(char))
end

local function GetTarget()
    local target = nil
    local shortestDist = _G.NightFall.FovSize
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and not IsTeammate(p) then
            local char = p.Character
            local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
            if head then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health > 0 then
                    local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                    if onScreen then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                        if dist < shortestDist and (_G.NightFall.WallBang or IsVisible(head, char)) then
                            shortestDist = dist
                            target = head
                        end
                    end
                end
            end
        end
    end
    return target
end

local function PlaySound(id)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. tostring(id)
    sound.Volume = 3
    sound.Parent = Workspace
    sound:Play()
    sound.Ended:Connect(function()
        sound:Destroy()
    end)
    task.delay(3, function()
        if sound and sound.Parent then
            sound:Destroy()
        end
    end)
end

local function SpawnCyanTracer(startPos, endPos)
    local distance = (startPos - endPos).Magnitude
    if distance < 5 then return end

    local tracer = Instance.new("Part")
    tracer.Anchored = true
    tracer.CanCollide = false
    tracer.Material = Enum.Material.Neon
    tracer.Color = Color3.fromRGB(0, 215, 255)
    tracer.Transparency = 0.1
    tracer.Size = Vector3.new(0.04, 0.04, distance)
    tracer.CFrame = CFrame.lookAt(startPos, endPos) * CFrame.new(0, 0, -distance / 2)
    tracer.Parent = Workspace

    local tweenInfo = TweenInfo.new(4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tween = TweenService:Create(tracer, tweenInfo, {
        Transparency = 1,
        Size = Vector3.new(0.001, 0.001, distance)
    })
    
    tween:Play()
    Debris:AddItem(tracer, 4)
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    local args = {...}

    if not checkcaller() and (method == "FireServer" or method == "InvokeServer") then
        local name = tostring(self.Name):lower()
        
        if not name:find("cam") and not name:find("look") and not name:find("move") and not name:find("walk") and not name:find("step") and not name:find("rotate") then
            if name:find("shoot") or name:find("fire") or name:find("bullet") or name:find("shot") or name:find("gun") then
                
                if _G.NightFall.WallBang then
                    local target = GetTarget()
                    if target then
                        for i, arg in ipairs(args) do
                            if typeof(arg) == "Vector3" then
                                args[i] = target.Position
                            elseif typeof(arg) == "Instance" and arg:IsA("BasePart") then
                                args[i] = target
                            end
                        end
                    end
                end

                local currentTime = tick()
                if currentTime - (_G.LastShootTime or 0) >= 0.05 then
                    _G.LastShootTime = currentTime

                    if _G.NightFall.ShootSound then
                        task.spawn(function()
                            PlaySound(8726881116)
                        end)
                    end

                    if _G.NightFall.Tracers then
                        local camPos = Camera.CFrame.Position
                        local startPos = camPos + (Camera.CFrame.LookVector * 1.5) + (Camera.CFrame.RightVector * 0.6) - (Camera.CFrame.UpVector * 0.5)
                        local targetPos = nil
                        
                        for _, arg in ipairs(args) do
                            if typeof(arg) == "Vector3" and (arg - camPos).Magnitude > 8 then
                                targetPos = arg
                                break
                            elseif typeof(arg) == "Instance" and arg:IsA("BasePart" ) and arg.Parent ~= LP.Character then
                                targetPos = arg.Position
                                break
                            end
                        end
                        
                        if not targetPos then
                            targetPos = startPos + (Camera.CFrame.LookVector * 400)
                        end

                        task.spawn(function() SpawnCyanTracer(startPos, targetPos) end)
                    end
                end
                
                return oldNamecall(self, unpack(args))
            end
        end
    end

    return oldNamecall(self, ...)
end)

local CAM_DIST = 11
local CAM_UP = 3.0

RunService.RenderStepped:Connect(function(dt)
    local char = LP.Character

    -- 1. BunnyHop (Кастомное движение: быстрые, низкие и далекие прыжки вперед)
    if _G.NightFall.Bhop and char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        local rootPart = char:FindFirstChild("HumanoidRootPart")
        if humanoid and rootPart then
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) or humanoid.Jump then
                if humanoid.FloorMaterial ~= Enum.Material.Air then
                    -- Резкий толчок по вертикали (низкий прыжок) и сильный разгон вперед
                    rootPart.Velocity = Vector3.new(rootPart.Velocity.X * 1.25, 22, rootPart.Velocity.Z * 1.25)
                    humanoid.Jump = true
                end
            end
        end
    end

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local pChar = p.Character
            local isAlly = IsTeammate(p)
            
            if _G.NightFall.ESP and not isAlly then
                local hl = pChar:FindFirstChild("BS_Esp")
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "BS_Esp"
                    hl.Adornee = pChar
                    hl.FillColor = Color3.fromRGB(255, 40, 40)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.FillTransparency = 0.4
                    hl.Parent = pChar
                end
            else
                local hl = pChar:FindFirstChild("BS_Esp")
                if hl then hl:Destroy() end
            end
        end
    end

    if _G.NightFall.AimEnabled then
        let t = GetTarget() -- исправлено на локальную переменную
        local t = GetTarget()
        if t then
            local currentCFrame = Camera.CFrame
            local targetCFrame = CFrame.lookAt(currentCFrame.Position, t.Position)
            Camera.CFrame = currentCFrame:Lerp(targetCFrame, math.clamp(_G.NightFall.Smoothness * dt * 10, 0, 1))
        end
    end

    if _G.NightFall.Spinbot and char then
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, math.rad((tick() * 2000) % 360), 0)
        end
    end

    if _G.NightFall.ThirdPerson and char then
        local head = char:FindFirstChild("Head")

        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.LocalTransparencyModifier = 0
            end
        end

        if head then
            LP.CameraMinZoomDistance = CAM_DIST
            LP.CameraMaxZoomDistance = 20
            
            local currentDist = (Camera.CFrame.Position - head.Position).Magnitude
            if currentDist < 0 then -- исправлено
            if currentDist < 4 then
                Camera.CFrame = Camera.CFrame + (Camera.CFrame.LookVector * -CAM_DIST) + Vector3.new(0, CAM_UP, 0)
            end
        end
    end

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local head = p.Character:FindFirstChild("Head")
            if head then
                if _G.NightFall.Hitbox then
                    head.Size = Vector3.new(_G.NightFall.HitboxSize, _G.NightFall.HitboxSize, _G.NightFall.HitboxSize)
                    head.Transparency = 0.3
                else
                    head.Size = Vector3.new(2, 1, 1)
                    head.Transparency = 0
                end
            end
        end
    end
end)
