-- Key System
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local CORRECT_KEY = "Pmmiwoqozmzxmusqoamzm"
local KEY_LINK = "https://link-center.net/4473711/SVElea84VN2x"
local SAVE_FILE = "saved_key.txt"

-- Check saved key
local function loadSavedKey()
    if isfile(SAVE_FILE) then
        return readfile(SAVE_FILE)
    end
    return nil
end

local function saveKey(key)
    writefile(SAVE_FILE, key)
end

local function executeScript()
    loadstring(game:HttpGet("https://pastefy.app/9pcAuM6z/raw", true))()
end

-- If key already saved, skip key system
local saved = loadSavedKey()
if saved == CORRECT_KEY then
    executeScript()
    return
end

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KeySystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = localPlayer.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 180)
frame.Position = UDim2.new(0.5, -150, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🔑 Key System"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Status label
local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.9, 0, 0, 25)
status.Position = UDim2.new(0.05, 0, 0, 40)
status.BackgroundTransparency = 1
status.Text = "Get your key from the link below"
status.TextColor3 = Color3.fromRGB(180, 180, 180)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = frame

-- TextBox
local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0.9, 0, 0, 35)
textBox.Position = UDim2.new(0.05, 0, 0, 72)
textBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.PlaceholderText = "Enter key here..."
textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
textBox.Text = ""
textBox.TextScaled = true
textBox.Font = Enum.Font.Gotham
textBox.BorderSizePixel = 0
textBox.Parent = frame

local tbCorner = Instance.new("UICorner")
tbCorner.CornerRadius = UDim.new(0, 6)
tbCorner.Parent = textBox

-- Submit Button
local submitBtn = Instance.new("TextButton")
submitBtn.Size = UDim2.new(0.9, 0, 0, 32)
submitBtn.Position = UDim2.new(0.05, 0, 0, 115)
submitBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
submitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
submitBtn.Text = "Submit Key"
submitBtn.TextScaled = true
submitBtn.Font = Enum.Font.GothamBold
submitBtn.BorderSizePixel = 0
submitBtn.Parent = frame

local sbCorner = Instance.new("UICorner")
sbCorner.CornerRadius = UDim.new(0, 6)
sbCorner.Parent = submitBtn

-- Key Link Button
local linkBtn = Instance.new("TextButton")
linkBtn.Size = UDim2.new(0.9, 0, 0, 25)
linkBtn.Position = UDim2.new(0.05, 0, 0, 150)
linkBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
linkBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
linkBtn.Text = "🔗 Get Key"
linkBtn.TextScaled = true
linkBtn.Font = Enum.Font.Gotham
linkBtn.BorderSizePixel = 0
linkBtn.Parent = frame

local lbCorner = Instance.new("UICorner")
lbCorner.CornerRadius = UDim.new(0, 6)
lbCorner.Parent = linkBtn

-- Submit logic
submitBtn.MouseButton1Click:Connect(function()
    local entered = textBox.Text

    if entered == CORRECT_KEY then
        saveKey(entered)
        status.Text = "✅ Correct! Loading script..."
        status.TextColor3 = Color3.fromRGB(0, 255, 100)
        task.wait(1)
        screenGui:Destroy()
        executeScript()
    else
        status.Text = "❌ Wrong key! Try again."
        status.TextColor3 = Color3.fromRGB(255, 80, 80)
        textBox.Text = ""
    end
end)

-- Copy link to clipboard
linkBtn.MouseButton1Click:Connect(function()
    setclipboard(KEY_LINK)
    linkBtn.Text = "✅ Link Copied!"
    task.wait(2)
    linkBtn.Text = "🔗 Get Key"
end)
