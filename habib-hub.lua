-- habib hub Main Script
-- Credits to the original creator

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("habib hub", "DarkTheme")

-- Tab 1: Player
local PlayerTab = Window:NewTab("Player")
local PlayerSection = PlayerTab:NewSection("Player Options")

-- Speed
PlayerSection:NewSlider("Speed", "Changes your walkspeed", 100, 16, function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end)

-- Jump Power
PlayerSection:NewSlider("Jump Power", "Changes your jump power", 250, 50, function(s)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
end)

-- Fly
local FlyEnabled = false
local FlySpeed = 50
local function Fly()
    local player = game.Players.LocalPlayer
    local char = player.Character
    local hum = char.Humanoid
    local root = char.HumanoidRootPart
    
    if FlyEnabled then
        FlyEnabled = false
        hum.PlatformStand = false
        return
    end
    
    FlyEnabled = true
    hum.PlatformStand = true
    
    local function BodyVelocity()
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.MaxForce = Vector3.new(1, 1, 1) * 4000
        bv.Parent = root
        return bv
    end
    
    local bv = BodyVelocity()
    
    game:GetService("RunService").RenderStepped:Connect(function()
        if not FlyEnabled or not root or not hum then
            if bv then bv:Destroy() end
            return
        end
        
        local moveDir = Vector3.new(0, 0, 0)
        local camera = workspace.CurrentCamera
        
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
            moveDir = moveDir + camera.CFrame.LookVector
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
            moveDir = moveDir - camera.CFrame.LookVector
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
            moveDir = moveDir - camera.CFrame.RightVector
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
            moveDir = moveDir + camera.CFrame.RightVector
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Space) then
            moveDir = moveDir + Vector3.new(0, 1, 0)
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftShift) then
            moveDir = moveDir - Vector3.new(0, 1, 0)
        end
        
        if moveDir.Magnitude > 0 then
            moveDir = moveDir.Unit * FlySpeed
        end
        
        bv.Velocity = moveDir
    end)
end

PlayerSection:NewButton("Fly", "Toggle fly mode", function()
    Fly()
end)

-- Tab 2: Combat
local CombatTab = Window:NewTab("Combat")
local CombatSection = CombatTab:NewSection("Combat Options")

-- Infinite Yield
CombatSection:NewButton("Infinite Yield", "Loads Infinite Yield", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

-- ESP
local ESPEnabled = false
CombatSection:NewToggle("ESP", "Toggle ESP", function(state)
    ESPEnabled = state
    if ESPEnabled then
        loadstring(game:HttpGet("https://raw.githubusercontent.com/moosetrav/esp/main/esp.lua"))()
    end
end)

-- Tab 3: Misc
local MiscTab = Window:NewTab("Misc")
local MiscSection = MiscTab:NewSection("Misc Options")

-- Anti-AFK
MiscSection:NewToggle("Anti-AFK", "Prevents you from being kicked for idling", function(state)
    if state then
        local vu = game:GetService("VirtualUser")
        game:GetService("Players").LocalPlayer.Idled:Connect(function()
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
    end
end)

-- Tab 4: Credits
local CreditsTab = Window:NewTab("Credits")
local CreditsSection = CreditsTab:NewSection("Credits")

CreditsSection:NewLabel("habib hub")
CreditsSection:NewLabel("Made by habib")
CreditsSection:NewLabel("Thanks for using habib hub!")
