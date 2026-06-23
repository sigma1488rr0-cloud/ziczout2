local player = game.Players.LocalPlayer
local button = script.Parent
local enabled = false
local boxes = {}

-- Функция для создания квадрата вокруг игрока
local function createESP(targetPlayer)
    if targetPlayer == player then return end

    local box = Drawing.new("Square")
    box.Visible = false
    box.Color = Color3.fromRGB(255, 0, 0) -- Красный цвет
    box.Thickness = 2
    box.Transparency = 1
    box.Filled = false

    boxes[targetPlayer] = box
end

-- Удаление квадрата
local function removeESP(targetPlayer)
    if boxes[targetPlayer] then
        boxes[targetPlayer]:Remove()
        boxes[targetPlayer] = nil
    end
end

-- Обновление позиций квадратов
game:GetService("RunService").RenderStepped:Connect(function()
    if not enabled then
        for _, box in pairs(boxes) do box.Visible = false end
        return
    end

    for targetPlayer, box in pairs(boxes) do
        local character = targetPlayer.Character
        if character and character:FindFirstChild("HumanoidRootPart") then
            local rootPart = character.HumanoidRootPart
            local pos, onScreen = game.Workspace.CurrentCamera:WorldToViewportPoint(rootPart.Position)

            if onScreen then
                -- Рассчитываем размер квадрата в зависимости от дистанции
                local size = 2000 / pos.Z 
                box.Size = Vector2.new(size, size)
                box.Position = Vector2.new(pos.X - size / 2, pos.Y - size / 2)
                box.Visible = true
            else
                box.Visible = false
            end
        else
            box.Visible = false
        end
    end
end)

-- Логика кнопки
button.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        button.Text = "ESP: ВКЛ"
        button.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    else
        button.Text = "ESP: ВЫКЛ"
        button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    end
end)

-- Отслеживание игроков
game.Players.PlayerAdded:Connect(createESP)
game.Players.PlayerRemoving:Connect(removeESP)
for _, p in ipairs(game.Players:GetPlayers()) do createESP(p) end

-- Настройка внешнего вида кнопки при старте
button.Text = "ESP: ВЫКЛ"
button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
