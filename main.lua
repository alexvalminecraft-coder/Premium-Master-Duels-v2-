--// SERVICES
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")

--// BLUR
local Blur = Instance.new("BlurEffect")
Blur.Size = 0
Blur.Parent = Lighting

--// KEYS
local KEYS = {
    "Master",
    "Vip",
    "Alex",
    "Master Duels"
}

local function isValidKey(input)
    for _, key in pairs(KEYS) do
        if input == key then
            return true
        end
    end
    return false
end

--// GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

--// MAIN
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 0, 0, 0)
Main.Position = UDim2.new(0.5, 0, 0.5, 0)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(15,15,20)
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Thickness = 2
Stroke.Color = Color3.fromRGB(60,60,80)

--// TOP BAR
local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1,0,0,40)
TopBar.BackgroundColor3 = Color3.fromRGB(25,25,35)
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0,10)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1,-20,1,0)
Title.Position = UDim2.new(0,10,0,0)
Title.BackgroundTransparency = 1
Title.Text = "Master Duels | Key System"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 18
Title.TextColor3 = Color3.fromRGB(0,200,255)
Title.TextXAlignment = Enum.TextXAlignment.Left

--// CONTENT
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1,0,1,-40)
Content.Position = UDim2.new(0,0,0,40)
Content.BackgroundTransparency = 1

--// TEXTBOX
local TextBox = Instance.new("TextBox", Content)
TextBox.Size = UDim2.new(0.7,0,0.22,0)
TextBox.Position = UDim2.new(0.15,0,0.15,0)
TextBox.PlaceholderText = "Enter Key..."
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(25,25,35)
TextBox.TextColor3 = Color3.fromRGB(255,255,255)
TextBox.Font = Enum.Font.GothamBold
TextBox.TextSize = 13
Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0,8)

local TextStroke = Instance.new("UIStroke", TextBox)
TextStroke.Color = Color3.fromRGB(60,60,80)
TextStroke.Thickness = 1.5

--// CHECK BUTTON
local Check = Instance.new("TextButton", Content)
Check.Size = UDim2.new(0.7,0,0.18,0)
Check.Position = UDim2.new(0.15,0,0.4,0)
Check.BackgroundColor3 = Color3.fromRGB(25,25,35)
Check.Text = "CHECK KEY"
Check.Font = Enum.Font.GothamBold
Check.TextSize = 13
Check.TextColor3 = Color3.fromRGB(255,255,255)
Instance.new("UICorner", Check).CornerRadius = UDim.new(0,8)

local CheckStroke = Instance.new("UIStroke", Check)
CheckStroke.Color = Color3.fromRGB(60,60,80)
CheckStroke.Thickness = 1.5

--// GET KEY BUTTON
local GetKey = Instance.new("TextButton", Content)
GetKey.Size = UDim2.new(0.7,0,0.18,0)
GetKey.Position = UDim2.new(0.15,0,0.65,0)
GetKey.BackgroundColor3 = Color3.fromRGB(25,25,35)
GetKey.Text = "GET KEY"
GetKey.Font = Enum.Font.GothamBold
GetKey.TextSize = 13
GetKey.TextColor3 = Color3.fromRGB(255,255,255)
Instance.new("UICorner", GetKey).CornerRadius = UDim.new(0,8)

local GetStroke = Instance.new("UIStroke", GetKey)
GetStroke.Color = Color3.fromRGB(60,60,80)
GetStroke.Thickness = 1.5

--// ENTRY ANIMATION
TweenService:Create(Main, TweenInfo.new(0.35, Enum.EasingStyle.Back), {
    Size = UDim2.new(0,260,0,160)
}):Play()

TweenService:Create(Blur, TweenInfo.new(0.35), {Size = 12}):Play()

--// FLOAT EFFECT
local basePos = Main.Position
RunService.RenderStepped:Connect(function()
    local t = tick()
    if not dragging then
        Main.Position = basePos + UDim2.new(0, math.sin(t*2)*2, 0, math.cos(t*2)*2)
    end
end)

--// BUTTON FX (HOVER + GLOW)
local function applyFX(button)
    local stroke = button:FindFirstChildOfClass("UIStroke")
    local normalSize = button.Size

    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(40,40,55),
            TextColor3 = Color3.fromRGB(0,200,255)
        }):Play()

        TweenService:Create(stroke, TweenInfo.new(0.2), {
            Thickness = 2.5,
            Transparency = 0,
            Color = Color3.fromRGB(0,200,255)
        }):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(25,25,35),
            TextColor3 = Color3.fromRGB(255,255,255)
        }):Play()

        TweenService:Create(stroke, TweenInfo.new(0.2), {
            Thickness = 1.5,
            Color = Color3.fromRGB(60,60,80)
        }):Play()
    end)
end

applyFX(Check)
applyFX(GetKey)

--// GET KEY
GetKey.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard("https://discord.gg/yUTfebAd24")
    end
end)

--// CHECK LOGIC
Check.MouseButton1Click:Connect(function()
    if isValidKey(TextBox.Text) then
        ScreenGui:Destroy()

        if setclipboard then
            setclipboard("https://discord.gg/yUTfebAd24")
        end

        loadstring(game:HttpGet("https://raw.githubusercontent.com/alexvalminecraft-coder/EclipseX/main/main.lua"))()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Op-Brainrott/Sab/refs/heads/main/InstantGrab"))()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/knoxexploits/KnoxHub/refs/heads/main/KnoxHubSpeedBypass.txt"))()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/knoxexploits/KnoxHub/main/KnoxAntiLag.lua.txt"))()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/knoxexploits/KnoxHub/refs/heads/main/StealABrainrot.txt"))()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/alexvalminecraft-coder/Master-Insta-Reset/main/main.lua"))()
        

      
    else
        TextBox.Text = "Wrong Key"
    end
end)

--// DRAG SYSTEM PRO (FINAL)
local dragging = false
local dragStart
local startPos
local screenSize = workspace.CurrentCamera.ViewportSize

local function clamp(pos)
    local x = math.clamp(pos.X.Offset, 0, screenSize.X - Main.AbsoluteSize.X)
    local y = math.clamp(pos.Y.Offset, 0, screenSize.Y - Main.AbsoluteSize.Y)
    return UDim2.new(0, x, 0, y)
end

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                basePos = Main.Position
            end
        end)
    end
end)

RunService.RenderStepped:Connect(function()
    if dragging then
        local delta = UserInputService:GetMouseLocation() - dragStart

        local newPos = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )

        Main.Position = clamp(newPos)
    end
end)
