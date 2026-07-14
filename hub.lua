local OrionLib = loadstring(game:HttpGet('https://githubusercontent.com'))()
local Window = OrionLib:MakeWindow({Name = "PSB Custom Tech", HidePremium = true, SaveConfig = false, IntroEnabled = false})

local VIM = game:GetService("VirtualInputManager")
local LP = game:GetService("Players").LocalPlayer
local WS = game:GetService("Workspace")

-- Global Controls
_G.ProfileSelection = "Global"
_G.AutoRecovery = false
_G.CustomSetupDelay = 0.24  
_G.CustomDashCutoff = 0.065 

local function tapKey(key)
    pcall(function()
        VIM:SendKeyEvent(true, key, false, game)
        task.wait(0.025)
        VIM:SendKeyEvent(false, key, false, game)
    end)
end

-- Auto-Recovery Loop
task.spawn(function()
    while true do 
        task.wait(0.02)
        if _G.AutoRecovery then
            pcall(function()
                local c = LP.Character
                local h = c and c:FindFirstChildOfClass("Humanoid")
                local r = c and c:FindFirstChild("HumanoidRootPart")
                if h and r and (h:GetState() == Enum.HumanoidStateType.Ragdoll or h:GetState() == Enum.HumanoidStateType.FallingDown or c:FindFirstChild("Stunned")) then
                    r.CFrame = CFrame.new(r.Position) * CFrame.Angles(0, math.rad(r.Orientation.Y), 0)
                    h:ChangeState(Enum.HumanoidStateType.GettingUp)
                    task.wait(0.01)
                    tapKey(Enum.KeyCode.Space)
                    tapKey(Enum.KeyCode.Q)
                    task.wait(0.3)
                end
            end)
        end
    end
end)

-- Controls Tab
local ControlTab = OrionLib:MakeTab({ Name = "Controls", Icon = "rbxassetid://4483345998", Premium = false })

ControlTab:AddDropdown({
    Name = "Select Character Tech",
    Default = "Global",
    Options = {"Global", "Saitama", "Garrow / Caro", "Easy Mode"},
    Callback = function(Value) 
        _G.ProfileSelection = Value 
    end
})

ControlTab:AddToggle({
    Name = "Toggle Auto-Recovery",
    Default = false,
    Callback = function(Value) 
        _G.AutoRecovery = Value 
    end
})

ControlTab:AddSlider({
    Name = "Setup Move Delay (Seconds)",
    Min = 50,
    Max = 500,
    Default = 240, 
    Color = Color3.fromRGB(0, 120, 255),
    Increment = 10,
    ValueName = "ms",
    Callback = function(Value)
        _G.CustomSetupDelay = Value / 1000
    end    
})

ControlTab:AddSlider({
    Name = "Dash Cutoff Duration (Seconds)",
    Min = 20,
    Max = 200,
    Default = 65, 
    Color = Color3.fromRGB(255, 40, 40),
    Increment = 5,
    ValueName = "ms",
    Callback = function(Value)
        _G.CustomDashCutoff = Value / 1000
    end    
})

-- Combat Execution Tab
local ActionTab = OrionLib:MakeTab({ Name = "Actions", Icon = "rbxassetid://4483345998", Premium = false })

ActionTab:AddButton({
    Name = "Execute Dash Maneuver",
    Callback = function()
        pcall(function()
            local cam = WS.CurrentCamera
            local r = LP.Character.HumanoidRootPart
            
            if _G.ProfileSelection == "Saitama" then
                tapKey(Enum.KeyCode.Two)
                task.wait(_G.CustomSetupDelay) 
                r.CFrame = CFrame.lookAt((r.CFrame * CFrame.new(-3.2, 0, -2.0)).Position, r.Position + cam.CFrame.LookVector * 11)
                tapKey(Enum.KeyCode.Q)
                task.wait(_G.CustomDashCutoff) 
                tapKey(Enum.KeyCode.Four)
                
            elseif _G.ProfileSelection == "Garrow / Caro" then
                tapKey(Enum.KeyCode.Three)
                task.wait(_G.CustomSetupDelay)
                r.CFrame = CFrame.lookAt((r.CFrame * CFrame.new(4.2, 0, -1.2)).Position, r.Position + cam.CFrame.LookVector * 11)
                tapKey(Enum.KeyCode.Q)
                task.wait(_G.CustomDashCutoff)
                tapKey(Enum.KeyCode.One)
                
            elseif _G.ProfileSelection == "Easy Mode" then
                tapKey(Enum.KeyCode.Two)
                task.wait(_G.CustomSetupDelay)
                r.CFrame = CFrame.lookAt((r.CFrame * CFrame.new(-3.0, 0, -1.5)).Position, r.Position + cam.CFrame.LookVector * 11)
                tapKey(Enum.KeyCode.Q)
                task.wait(_G.CustomDashCutoff)
                tapKey(Enum.KeyCode.One)
                
            else -- Global Mode
                tapKey(Enum.KeyCode.Two)
                task.wait(_G.CustomSetupDelay)
                r.CFrame = CFrame.lookAt((r.CFrame * CFrame.new(-3.8, 0, -1.8)).Position, r.Position + cam.CFrame.LookVector * 11)
                tapKey(Enum.KeyCode.Q)
                task.wait(_G.CustomDashCutoff)
                tapKey(Enum.KeyCode.One)
            end
        end)
    end
})

OrionLib:Init()
