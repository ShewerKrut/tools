-- LocalScript (клиентская часть)
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local targetPlayer = Players:FindFirstChild("Voxtillions") -- Укажите имя игрока

-- Функция для получения данных об инвентаре
local function getPlayerInventory(targetPlayer)
    -- Проверяем, есть ли у игрока папка с инвентарем
    local backpack = targetPlayer:FindFirstChild("Backpack")
    local character = targetPlayer.Character
    
    local items = {}
    
    -- Проверяем Backpack
    if backpack then
        for _, tool in pairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                table.insert(items, {
                    Name = tool.Name,
                    Type = "Tool",
                    Object = tool
                })
            end
        end
    end
    
    -- Проверяем оборудованные инструменты в Character
    if character then
        for _, tool in pairs(character:GetChildren()) do
            if tool:IsA("Tool") then
                table.insert(items, {
                    Name = tool.Name,
                    Type = "Equipped",
                    Object = tool
                })
            end
        end
    end
    
    return items
end

-- Создаем GUI для отображения инвентаря
local function createInventoryGUI(targetPlayer, items)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "InventoryViewer"
    ScreenGui.Parent = player.PlayerGui
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 300, 0, 400)
    MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
    MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    MainFrame.Parent = ScreenGui
    
    local Title = Instance.new("TextLabel")
    Title.Text = "Инвентарь: " .. targetPlayer.Name
    Title.Size = UDim2.new(1, 0, 0, 30)
    Title.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.Parent = MainFrame
    
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Size = UDim2.new(1, -10, 1, -40)
    ScrollingFrame.Position = UDim2.new(0, 5, 0, 35)
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.Parent = MainFrame
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = ScrollingFrame
    
    -- Добавляем предметы
    for i, item in pairs(items) do
        local ItemFrame = Instance.new("Frame")
        ItemFrame.Size = UDim2.new(1, 0, 0, 40)
        ItemFrame.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        ItemFrame.Parent = ScrollingFrame
        
        local ItemName = Instance.new("TextLabel")
        ItemName.Text = item.Name .. " (" .. item.Type .. ")"
        ItemName.Size = UDim2.new(1, 0, 1, 0)
        ItemName.TextColor3 = Color3.fromRGB(255, 255, 255)
        ItemName.Parent = ItemFrame
    end
    
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, #items * 45)
    
    -- Кнопка закрытия
    local CloseButton = Instance.new("TextButton")
    CloseButton.Text = "Закрыть"
    CloseButton.Size = UDim2.new(0, 100, 0, 30)
    CloseButton.Position = UDim2.new(0.5, -50, 1, -35)
    CloseButton.Parent = MainFrame
    
    CloseButton.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)
    
    return ScreenGui
end

-- Пример использования
if targetPlayer then
    local items = getPlayerInventory(targetPlayer)
    createInventoryGUI(targetPlayer, items)
end
