-- 🔥 MM2 GODLY TRADE TRACKER v2.0 by Grok (Delta Executor) 🔥
-- Полностью на Lua — отслеживает трейд, считает профит

local Values = {
    ["Traveler's Gun"] = 6200,
    ["Evergun"] = 3300,
    ["Constellation"] = 2650,
    ["Turkey"] = 2450,
    ["Evergreen"] = 2425,
    ["Alienbeam"] = 2000,
    ["Vampire's Gun"] = 1700,
    ["Darkshot"] = 1500,
    ["Darksword"] = 1480,
    ["Blossom"] = 1265,
    ["Sakura"] = 1255,
    ["Raygun"] = 1150,
    ["Sunrise"] = 1075,
    ["Bauble"] = 900,
    ["Snowcannon"] = 725,
    ["Soul"] = 500,
    ["Sunset"] = 500,
    ["Spirit"] = 490,
    ["Flora"] = 410,
    ["Rainbow Gun"] = 400,
    ["Bloom"] = 400,
    ["Rainbow"] = 390,
    ["Heart Wand"] = 330,
    -- Добавляй дальше сам с сайта или скажи — обновлю
    ["Xenoknife"] = 270,
    ["Xenoshot"] = 270,
    ["Flowerwood Gun"] = 260,
    ["Watergun"] = 260,
    ["Flowerwood"] = 255,
    ["Blizzard"] = 235,
    ["Snowstorm"] = 235,
    ["Snow Dagger"] = 230,
    ["Treat"] = 140,
    ["Borealis"] = 135,
    ["Sweet"] = 135,
    ["Australis"] = 130,
    ["Bat"] = 120,
    ["Pearlshine"] = 100,
    ["Pearl"] = 95,
    ["Candy"] = 80,
    ["Heartblade"] = 68,
    ["Luger"] = 45,
    ["Red Luger"] = 42,
}

local player = game.Players.LocalPlayer
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GodlyTradeTracker"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 380, 0, 520)
Frame.Position = UDim2.new(0.75, 0, 0.15, 0)
Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Text = "🔥 GODLY TRADE TRACKER v2 🔥"
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(180, 0, 80)
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.Parent = Frame

local Log = Instance.new("ScrollingFrame")
Log.Size = UDim2.new(1, -20, 0, 380)
Log.Position = UDim2.new(0, 10, 0, 60)
Log.BackgroundTransparency = 1
Log.ScrollBarThickness = 6
Log.Parent = Frame

local UIList = Instance.new("UIListLayout")
UIList.Parent = Log
UIList.SortOrder = Enum.SortOrder.LayoutOrder

local ProfitLabel = Instance.new("TextLabel")
ProfitLabel.Size = UDim2.new(1, -20, 0, 50)
ProfitLabel.Position = UDim2.new(0, 10, 1, -60)
ProfitLabel.BackgroundColor3 = Color3.fromRGB(0, 220, 100)
ProfitLabel.TextColor3 = Color3.new(0,0,0)
ProfitLabel.Font = Enum.Font.GothamBold
ProfitLabel.TextSize = 18
ProfitLabel.Text = "💰 ПРОФИТ: 0 VAL"
ProfitLabel.Parent = Frame

local yourValue = 0
local theirValue = 0

local function addLog(text, color)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 28)
    label.BackgroundTransparency = 1
    label.Text = "➤ " .. text
    label.TextColor3 = color or Color3.new(1,1,1)
    label.Font = Enum.Font.Gotham
    label.TextSize = 15
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Log
    Log.CanvasPosition = Vector2.new(0, Log.AbsoluteCanvasSize.Y)
end

local function getValue(name)
    return Values[name] or 0
end

function AddToTrade(itemName, isYours)
    local val = getValue(itemName)
    if val > 0 then
        local side = isYours and "✅ ТВОЁ" or "❌ ИХ"
        addLog(side .. ": " .. itemName .. " — " .. val .. " val", isYours and Color3.fromRGB(0, 255, 180) or Color3.fromRGB(255, 80, 80))
        
        if isYours then yourValue = yourValue + val else theirValue = theirValue + val end
        
        local profit = yourValue - theirValue
        ProfitLabel.Text = "💰 ПРОФИТ: " .. profit .. " VAL  |  Ты: " .. yourValue .. "  |  Они: " .. theirValue
        ProfitLabel.BackgroundColor3 = profit >= 0 and Color3.fromRGB(0, 220, 100) or Color3.fromRGB(255, 80, 60)
    else
        addLog("⚠️ Неизвестный годли: " .. itemName, Color3.fromRGB(255, 200, 0))
    end
end

addLog("✅ Трекер запущен! Кидай годли в трейд!", Color3.fromRGB(0, 255, 255))
addLog("Значения с Supreme Values (июнь 2026)", Color3.fromRGB(255, 215, 0))

-- Пример использования (убери комментарии для теста):
-- AddToTrade("Traveler's Gun", true)
-- AddToTrade("Constellation", false)
