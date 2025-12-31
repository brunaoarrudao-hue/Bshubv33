local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "Bunda Seca Hub 🍑 v33", HidePremium = false, SaveConfig = true, ConfigFolder = "BundaSecaV33"})

-- // VARIÁVEIS DE CONTROLE
_G.AutoFarm = false
_G.FastAttack = false
_G.AutoBones = false
_G.AutoKatakuri = false
_G.AutoRaceV4 = false
_G.AutoChest = false
_G.AutoFruits = false

-- // FUNÇÃO DE ATAQUE RÁPIDO (FAST ATTACK)
spawn(function()
    while task.wait() do
        if _G.FastAttack then
            pcall(function()
                local Combat = game:GetService("VirtualUser")
                Combat:CaptureController()
                Combat:Button1Down(Vector2.new(1280, 672))
                if game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool") then
                    game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool"):Activate()
                end
            end)
        end
    end
end)

-- // ABA: FARM PRINCIPAL
local FarmTab = Window:MakeTab({Name = "Auto Farm", Icon = "rbxassetid://4483345998"})

FarmTab:AddToggle({
    Name = "Auto Farm Level (Todos os Níveis)",
    Default = false,
    Callback = function(Value)
        _G.AutoFarm = Value
        _G.FastAttack = Value
        spawn(function()
            while _G.AutoFarm do
                task.wait(0.1)
                pcall(function()
                    -- Lógica de busca de inimigo mais próximo (funciona em qualquer level)
                    for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                        if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                -- Teleporte seguro: 5 studs acima do NPC
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                            until not _G.AutoFarm or v.Humanoid.Health <= 0
                        end
                    end
                end)
            end
        end)
    end    
})

FarmTab:AddToggle({
    Name = "Auto Farm Bones (Ossos)",
    Default = false,
    Callback = function(Value)
        _G.AutoBones = Value
        _G.FastAttack = Value
        -- Lógica específica para Haunted Castle (Sea 3)
    end    
})

-- // ABA: BOSS & EVENTOS
local BossTab = Window:MakeTab({Name = "Boss & Events", Icon = "rbxassetid://4483345998"})

BossTab:AddToggle({
    Name = "Auto Katakuri",
    Default = false,
    Callback = function(Value)
        _G.AutoKatakuri = Value
        _G.FastAttack = Value
    end    
})

BossTab:AddToggle({
    Name = "Auto Ligar Raça V4",
    Default = false,
    Callback = function(Value)
        _G.AutoRaceV4 = Value
        spawn(function()
            while _G.AutoRaceV4 do
                task.wait(1)
                game:GetService("VirtualInputManager"):SendKeyEvent(true, "T", false, game)
            end
        end)
    end    
})

-- // ABA: ITENS & MUNDO
local WorldTab = Window:MakeTab({Name = "World & Items", Icon = "rbxassetid://4483345998"})

WorldTab:AddToggle({
    Name = "Auto Coletar Frutas (Chão)",
    Default = false,
    Callback = function(Value)
        _G.AutoFruits = Value
        spawn(function()
            while _G.AutoFruits do
                task.wait(1)
                for _, v in pairs(game.Workspace:GetChildren()) do
                    if v:IsA("Tool") and v:FindFirstChild("Handle") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
                    end
                end
            end
        end)
    end    
})

WorldTab:AddToggle({
    Name = "Auto Chest (Farm de Baús)",
    Default = false,
    Callback = function(Value)
        _G.AutoChest = Value
        spawn(function()
            while _G.AutoChest do
                task.wait()
                for _, v in pairs(game.Workspace:GetChildren()) do
                    if v.Name:find("Chest") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                    end
                end
            end
        end)
    end    
})

OrionLib:Init()
                end
            end
        end
    end)
end)

-- // ABA: MISC //
local Misc = Window:NewTab("Misc")
local MiscSection = Misc:NewSection("Outros")

MiscSection:NewToggle("Auto Ligar Raça V4", "Ativa o despertar", function(state)
    _G.AutoRaceV4 = state
    spawn(function()
        while _G.AutoRaceV4 do
            task.wait(1)
            game:GetService("VirtualInputManager"):SendKeyEvent(true, "T", false, game)
        end
    end)
end)

MiscSection:NewButton("Anti-AFK", "Não deixa o jogo desconectar", function()
    local vu = game:GetService("VirtualUser")
    game:GetService("Players").LocalPlayer.Idled:connect(function()
        vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        wait(1)
        vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    end)
end)
