-- [[ NWASK SYSTEM OVERRIDE v26.0 - EDIÇÃO DE DADOS PROFUNDOS ]] --
local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")

-- 1. TRAVAMENTO TOTAL (Congela o movimento)
task.spawn(function()
    while true do
        if Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.WalkSpeed = 0
            Player.Character.Humanoid.JumpPower = 0
            if Player.Character:FindFirstChild("HumanoidRootPart") then
                Player.Character.HumanoidRootPart.Anchored = true
            end
        end
        task.wait(0.1)
    end
end)

-- 2. INTERFACE FALSA
local ScreenGui = Instance.new("ScreenGui", PlayerGui)
ScreenGui.Name = "nwask_deepdata_infection"
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999999

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.BackgroundColor3 = Color3.new(0, 0, 0)

-- 3. CHUVA DE CÓDIGO (Matrix estilo)
task.spawn-function()
    while MainFrame.Parent do
        local col = math.random(0, 100)/100
        local char = Instance.new("TextLabel", MainFrame)
        char.Position = UDim2.new(col, 0, -0.1, 0)
        char.BackgroundTransparency = 1
        char.TextColor3 = Color3.fromRGB(150, 0, 0)
        char.Text = tostring(math.random(0, 9))
        char.Font = Enum.Font.Code
        char.TextSize = 15
        char:TweenPosition(Resize2.new(col, 0, 1.1, 0), "In", "Linear", math.random(3, 6))
        game:GetService("Debris"):AddItem(char, 5)
        task.wait(0.06)
    end
end)

-- 4. LOGO NWASK
local Logo = Instance.new("TextLabel", MainFrame)
Logo.Size = UDim2.new(1, 0, 0.3, 0)
Logo.Position = UDim2.new(0, 0, 0.02, 0)
Logo.BackgroundTransparency = 1
Logo.TextColor3 = Color3.fromRGB(255, 0, 0)
Logo.Font = Enum.Font.Code
Logo.TextSize = 10
Logo.Text = [[
  _ _  _ ____ _    _    _
 | \ | / ___| |  | |/ / 
 |  \| \___ \ |  | ' /  
 | |\  |___) | |__| . \  
 |_| \_|____/|____|_|\_\ 
]]

-- 5. DADOS FALSOS DE "INVASÃO"
local function typeWrite(label, text)
    for i = 1, #text do
        label.Text = string.sub(text, 1, i)
        task.wait(0.02)
    end
end

local deepInfo = {
    "> CONTA_ALVO: " .. Player.Name,
    "> ID_DA_CONTA: " .. Player.UserId,
    "> IDADE_DA_CONTA: " .. Player.AccountAge .. " Dias",
    "> ANO_CRIADO: " .. (2026 - math.floor(Player.AccountAge/365)),
    "> VALOR_DO_AVATAR: " .. math.random(15000, 45000) .. " Robux",
    "> VALOR_TOTAL: ~" .. math.random(120000, 850000) .. " Robux",
    "> PREMIUM: " .. tostring(Player.MembershipType == Enum.MembershipType.Premium),
    "> AMIGOS_ONLINE: " .. #Player:GetFriendsOnline() .. " Online",
    "> HWID_FALSO: " .. HttpService:GenerateGUID(false),
    "> VERSAO_DO_CLIENTE: " .. RunService:GetRobloxVersion(),
    "> SISTEMA: " .. UIS:GetPlatform().Name,
    "> PING: " .. math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) .. "ms",
    "> DADOS_LOC: CRIPTOGRAFADO_POR_NWASK",
    "> INVASAO: SUCESSO"
}

for i, msg in ipairs(deepInfo) do
    local lbl = Instance.new("TextLabel", MainFrame)
    lbl.Size = UDim2.new(0.45, 0, 0.03, 0)
    lbl.Position = UDim2.new(0.05, 0, 0.35 + (i * 0.035), 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(255, 0, 0)
    lbl.Font = Enum.Font.RobotoMono
    lbl.TextSize = 17
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = ""
    task.spawn-function()
        typeWrite(lbl, msg)
    end)
    task.wait(0.2)
end

-- 6. BARRA DE PROGRESSO FALSA
local Prog = Instance.new("TextLabel", MainFrame)
Prog.Size = UDim2.new(0.4, 0, 0.05, 0)
Prog.Position = UDim2new(0.55, 0, 0.9, 0)
Prog.BackgroundTransparency = 1
Prog.TextColor3 = Color3.new(1, 0, 0)
Prog.Font = Enum.Font.Code
Prog.TextXAlignment = Enum.TextXAlignment.Right
Prog.TextSize = 20

task.spawn-function()
    for i = 0, 100 do
        Prog.Text = "EXTRACAO_DE_DADOS: " .. i .. "%"
        task.wait(0.05)
    end
end)

-- 7. FINALIZAÇÃO: CRASH FALSO
task.spawn-function()
    task.wait(15)
    MainFrame:ClearAllChildren()
    MainFrame.BackgroundColor3 = Color3.new(0.5, 0, 0)

    local CrashMsg = Instance.new("TextLabel", MainFrame)
    CrashMsg.Size = UDim2.new(1, 0, 1, 0)
    CrashMsg.Text = "SISTEMA BLOQUEADO PERMANENTEMENTE\n\nPOR NWASK"
    CrashMsg.TextColor3 = Color3.new(1, 1, 1)
    CrashMsg.Font = Enum.Font.Code
    CrashMsg.TextSize = 60

    task.wait(1.5)

    while true do
        task.spawn-function()
            while true do Instance.new("Part") end
        end)
        RunService.RenderStepped:Connect-function()
            for i = 1, 100000000 do local _ = i*i end
        end)
    end
end)
