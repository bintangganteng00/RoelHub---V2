-- ROEL HUB V1.1 | OFFICIAL RELEASE | OWNER: BINTANGGANTENG00
local player = game:GetService("Players").LocalPlayer
local pgui = player:WaitForChild("PlayerGui")
local runService = game:GetService("RunService")

-- [ CLEANUP ]
if pgui:FindFirstChild("RoelHubV11") then pgui.RoelHubV11:Destroy() end

local ScreenGui = Instance.new("ScreenGui", pgui)
ScreenGui.Name = "RoelHubV11"
ScreenGui.ResetOnSpawn = false

-- [ UI SETUP ]
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 440, 0, 420)
Main.Position = UDim2.new(0.5, -220, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Main.Active = true; Main.Draggable = true; Main.Visible = false 
Instance.new("UICorner", Main)

local MainGradient = Instance.new("UIGradient", Main)
MainGradient.Rotation = 45
MainGradient.Color = ColorSequence.new(Color3.fromRGB(30, 30, 30), Color3.fromRGB(10, 10, 10))

local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 110, 1, 0); Sidebar.BackgroundColor3 = Color3.fromRGB(0, 0, 0); Sidebar.BackgroundTransparency = 0.7; Instance.new("UICorner", Sidebar)

local Content = Instance.new("Frame", Main)
Content.Position = UDim2.new(0, 120, 0, 40); Content.Size = UDim2.new(1, -130, 1, -50); Content.BackgroundTransparency = 1

local PageMain = Instance.new("ScrollingFrame", Content)
local PageEmote = Instance.new("ScrollingFrame", Content)
local PageCustom = Instance.new("ScrollingFrame", Content)
local PageInfo = Instance.new("ScrollingFrame", Content)

local pages = {PageMain, PageEmote, PageCustom, PageInfo}
for _, p in pairs(pages) do
    p.Parent = Content; p.Size = UDim2.new(1, 0, 1, 0); p.BackgroundTransparency = 1; p.Visible = false; p.ScrollBarThickness = 2; p.CanvasSize = UDim2.new(0,0,2.5,0)
end
PageMain.Visible = true

local function Nav(txt, pos, target)
    local b = Instance.new("TextButton", Sidebar); b.Text = txt; b.Size = UDim2.new(1, -10, 0, 35); b.Position = UDim2.new(0, 5, 0, pos); b.BackgroundColor3 = Color3.fromRGB(255, 255, 255); b.BackgroundTransparency = 0.9; b.TextColor3 = Color3.new(1, 1, 1); b.Font = Enum.Font.GothamBold; Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function() for _,p in pairs(pages) do p.Visible = false end; target.Visible = true end)
end

Nav("MAIN", 50, PageMain); Nav("EMOTE", 95, PageEmote); Nav("CUSTOM", 140, PageCustom); Nav("INFO", 185, PageInfo)

local function CreateBtn(txt, pos, parent)
    local b = Instance.new("TextButton", parent); b.Text = txt; b.Size = UDim2.new(1, 0, 0, 35); b.Position = UDim2.new(0, 0, 0, pos); b.BackgroundColor3 = Color3.fromRGB(0, 0, 0); b.BackgroundTransparency = 0.5; b.TextColor3 = Color3.new(1, 1, 1); b.Font = Enum.Font.GothamBold; Instance.new("UICorner", b)
    return b
end

-- [ TAB MAIN ]
local SpdInp = Instance.new("TextBox", PageMain)
SpdInp.Size = UDim2.new(1, 0, 0, 35); SpdInp.PlaceholderText = "SET SPEED (16-800)"; SpdInp.Text = ""; SpdInp.BackgroundColor3 = Color3.fromRGB(0, 0, 0); SpdInp.BackgroundTransparency = 0.5; SpdInp.TextColor3 = Color3.new(1, 1, 1); SpdInp.Font = Enum.Font.GothamBold; Instance.new("UICorner", SpdInp)
local curSpd = 16
SpdInp.FocusLost:Connect(function() curSpd = tonumber(SpdInp.Text) or 16 end)
task.spawn(function() while true do pcall(function() player.Character.Humanoid.WalkSpeed = curSpd end) task.wait(0.1) end end)

local EspActive = false
local EspBtn = CreateBtn("ESP (CHAMS): OFF", 45, PageMain)
EspBtn.MouseButton1Click:Connect(function()
    EspActive = not EspActive; EspBtn.Text = EspActive and "ESP (CHAMS): ON" or "ESP (CHAMS): OFF"
end)

local AimActive = false
local AimBtn = CreateBtn("AIMBOT: OFF", 85, PageMain)
AimBtn.MouseButton1Click:Connect(function() AimActive = not AimActive; AimBtn.Text = AimActive and "AIMBOT: ON" or "AIMBOT: OFF" end)

CreateBtn("CLEAN MAP (REMOVE WAVE)", 125, PageMain).MouseButton1Click:Connect(function()
    for _, v in pairs(workspace:GetDescendants()) do
        if (v:IsA("Part") or v:IsA("MeshPart")) and (v.Name:lower():find("wave") or v.Name:lower():find("water")) then
            v.Transparency = 1; v.CanCollide = false
        end
    end
end)

local slots = {nil, nil, nil}
for i = 1, 3 do
    local y = 170 + ((i-1) * 45)
    local wp = CreateBtn("WAYPOINT "..i..": EMPTY", y, PageMain); wp.Size = UDim2.new(1, -45, 0, 40)
    local clr = CreateBtn("X", y, PageMain); clr.Size = UDim2.new(0, 40, 0, 40); clr.Position = UDim2.new(1, -40, 0, y)
    wp.MouseButton1Click:Connect(function() if player.Character:FindFirstChild("HumanoidRootPart") then if not slots[i] then slots[i] = player.Character.HumanoidRootPart.CFrame; wp.Text = "TELEPORT "..i else player.Character.HumanoidRootPart.CFrame = slots[i] end end end)
    clr.MouseButton1Click:Connect(function() slots[i] = nil; wp.Text = "WAYPOINT "..i..": EMPTY" end)
end

-- [ TAB EMOTE ]
CreateBtn("KICAU MANIA", 0, PageEmote).MouseButton1Click:Connect(function()
    local anim = Instance.new("Animation"); anim.AnimationId = "rbxassetid://135211326811898"
    player.Character.Humanoid:LoadAnimation(anim):Play()
end)

-- [ TAB INFO ]
InfoLabel = Instance.new("TextLabel", PageInfo); InfoLabel.Size = UDim2.new(1,0,0,30); InfoLabel.BackgroundTransparency = 1; InfoLabel.TextColor3 = Color3.new(1,1,1); InfoLabel.Text = "Roel Hub V1.1 - bintangganteng00"
CreateBtn("INFINITE YIELD", 40, PageInfo).MouseButton1Click:Connect(function() loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))() end)
CreateBtn("DEX EXPLORER", 85, PageInfo).MouseButton1Click:Connect(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))() end)

-- [ LOGIC ]
runService.RenderStepped:Connect(function()
    if EspActive then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player and p.Character and not p.Character:FindFirstChild("RoelChams") then
                local ch = Instance.new("Highlight", p.Character); ch.Name =
          
