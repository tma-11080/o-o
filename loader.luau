local player = game.Players.LocalPlayer

-- HumanoidRootPartを取得する関数
local function getHumanoidRootPart()
    local character = player.Character or player.CharacterAdded:Wait()
    return character:FindFirstChild("HumanoidRootPart")
end

-- マグマ（Lava）削除（ゆうれいのマグマ含む）、水は削除しない
local function removeHazards()
    while true do
        local map = game.Workspace:FindFirstChild("Map")
        if map then
            -- ゆうれいのマグマ削除（GhostShipInterior）
            local ghostShipInterior = map:FindFirstChild("GhostShipInterior")
            if ghostShipInterior then
                local lavaParts = ghostShipInterior:FindFirstChild("LavaParts")
                if lavaParts then
                    local lava = lavaParts:FindFirstChild("Lava")
                    if lava then
                        lava:Destroy()
                        print("ゆうれいのLavaを削除しました。")
                    end
                end
            end

            -- 通常のマグマ削除（Map内のMagmaやLava名のパーツ）
            for _, part in pairs(map:GetDescendants()) do
                if part:IsA("BasePart") and (part.Name:lower():find("magma") or part.Name:lower():find("lava")) then
                    pcall(function()
                        part:Destroy()
                        print("マグマまたはLavaを削除しました: "..part.Name)
                    end)
                end

                -- 水の削除は無効化
                -- if part:IsA("BasePart") and part.Name:lower():find("water") then
                --     pcall(function()
                --         part:Destroy()
                --         print("水を削除しました: "..part.Name)
                --     end)
                -- end
            end
        end
        task.wait(0.01)
    end
end

task.spawn(removeHazards)

-- すでにGUIがある場合は削除
if player.PlayerGui:FindFirstChild("TeleportGui") then
    player.PlayerGui.TeleportGui:Destroy()
end

-- GUI作成
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- ボタン作成の共通関数
local function createTeleportButton(text, position, color, teleportCFrame)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 150, 0, 50)
    button.Position = position
    button.BackgroundColor3 = color
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = text
    button.Font = Enum.Font.SourceSansBold
    button.TextSize = 24
    button.Parent = screenGui
    button.Active = true
    button.Draggable = true

    button.MouseButton1Click:Connect(function()
        local hrp = getHumanoidRootPart()
        if hrp then
            hrp.CFrame = teleportCFrame
            print("テレポート："..text)
        else
            warn("HumanoidRootPartが見つかりません。")
        end
    end)

    return button
end

createTeleportButton("ゆうれい", UDim2.new(0, 50, 0, 100), Color3.fromRGB(0, 170, 255), CFrame.new(938, 249, 32888))
createTeleportButton("カフェ", UDim2.new(0, 50, 0, 170), Color3.fromRGB(255, 50, 0), CFrame.new(2284, 15, 911))
