-- BAGIAN 1: SETUP DELTA, DRAG MOBILE & KEY SYSTEM
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
local targetUser = player.Name

pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "Cherry Hub",
        Text = "Script aktif! Membuka GUI...",
        Duration = 3
    })
end)

local function getHiddenKey()
    local secret = {89, 52, 35, 106, 120, 108}
    local decoded = ""
    for i = 1, #secret do
        decoded = decoded .. string.char(secret[i] - 3)
    end
    return decoded
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CherryRequireGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999

local mounted = pcall(function()
    if CoreGui:FindFirstChild("CherryRequireGUI") then
        CoreGui.CherryRequireGUI:Destroy()
    end
    ScreenGui.Parent = CoreGui
end)

if not mounted or not ScreenGui.Parent then
    local pg = player:WaitForChild("PlayerGui")
    if pg:FindFirstChild("CherryRequireGUI") then
        pg.CherryRequireGUI:Destroy()
    end
    ScreenGui.Parent = pg
end

local NEON_PINK = Color3.fromRGB(255, 65, 155)
local SOFT_PINK = Color3.fromRGB(255, 150, 200)
local DARK_GLASS = Color3.fromRGB(22, 16, 28)

local function makeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local function applyNeonWindow(frame)
    frame.BackgroundColor3 = DARK_GLASS
    frame.BackgroundTransparency = 0.08
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2.2
    stroke.Color = NEON_PINK
    stroke.Transparency = 0.05
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = frame

    local grad = Instance.new("UIGradient")
    grad.Rotation = 90
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 20, 44)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 15, 26)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 18, 40))
    })
    grad.Parent = frame
end

local function applyPillButton(btn, isHighlighted)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1.4
    stroke.Color = isHighlighted and SOFT_PINK or NEON_PINK
    stroke.Transparency = isHighlighted and 0.05 or 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = btn

    local baseBg = isHighlighted and Color3.fromRGB(195, 45, 115) or Color3.fromRGB(36, 26, 44)
  -- BAGIAN 2: KUIS & HUB UTAMA 2 KOLOM
local QuizFrame = Instance.new("Frame", ScreenGui)
QuizFrame.Name = "QuizFrame"
QuizFrame.Size = UDim2.new(0, 285, 0, 285)
QuizFrame.Position = UDim2.new(0.5, -142, 0.5, -142)
QuizFrame.Active = true
QuizFrame.Visible = false
QuizFrame.ZIndex = 5
applyNeonWindow(QuizFrame)
makeDraggable(QuizFrame)

local QuizTitle = Instance.new("TextLabel", QuizFrame)
QuizTitle.Size = UDim2.new(1, -40, 0, 38)
QuizTitle.Position = UDim2.new(0, 14, 0, 2)
QuizTitle.BackgroundTransparency = 1
QuizTitle.Text = "Jawab Untuk Dapat Key"
QuizTitle.TextColor3 = SOFT_PINK
QuizTitle.Font = Enum.Font.GothamBold
QuizTitle.TextSize = 14
QuizTitle.TextXAlignment = Enum.TextXAlignment.Left
QuizTitle.ZIndex = 6

local QuizCloseBtn = Instance.new("TextButton", QuizFrame)
QuizCloseBtn.Size = UDim2.new(0, 26, 0, 26)
QuizCloseBtn.Position = UDim2.new(1, -32, 0, 6)
QuizCloseBtn.BackgroundTransparency = 1
QuizCloseBtn.Text = "X"
QuizCloseBtn.TextColor3 = Color3.fromRGB(255, 200, 225)
QuizCloseBtn.Font = Enum.Font.GothamBold
QuizCloseBtn.TextSize = 14
QuizCloseBtn.ZIndex = 6
QuizCloseBtn.MouseButton1Click:Connect(function()
    QuizFrame.Visible = false
    KeyFrame.Visible = true
end)

local QuestionLabel = Instance.new("TextLabel", QuizFrame)
QuestionLabel.Size = UDim2.new(1, -28, 0, 36)
QuestionLabel.Position = UDim2.new(0, 14, 0, 42)
QuestionLabel.BackgroundColor3 = Color3.fromRGB(36, 24, 44)
QuestionLabel.Text = "0 : 0 = ?"
QuestionLabel.TextColor3 = Color3.fromRGB(255, 235, 245)
QuestionLabel.Font = Enum.Font.GothamBold
QuestionLabel.TextSize = 17
QuestionLabel.ZIndex = 6
Instance.new("UICorner", QuestionLabel).CornerRadius = UDim.new(0, 8)

local QuizStatus = Instance.new("TextLabel", QuizFrame)
QuizStatus.Size = UDim2.new(1, -28, 0, 22)
QuizStatus.Position = UDim2.new(0, 14, 0, 82)
QuizStatus.BackgroundTransparency = 1
QuizStatus.Text = "Pilih jawaban yang benar:"
QuizStatus.TextColor3 = Color3.fromRGB(220, 205, 230)
QuizStatus.Font = Enum.Font.GothamBold
QuizStatus.TextSize = 12
QuizStatus.ZIndex = 6

local options = {
    {text = "A. 1", isCorrect = false},
    {text = "B. 1000", isCorrect = false},
    {text = "C. Kesalahan", isCorrect = true},
    {text = "D. 0", isCorrect = false}
}

local isAnswering = false
for i, opt in ipairs(options) do
    local OptBtn = Instance.new("TextButton", QuizFrame)
    OptBtn.Size = UDim2.new(1, -28, 0, 34)
    OptBtn.Position = UDim2.new(0, 14, 0, 108 + ((i - 1) * 40))
    OptBtn.Text = opt.text
    OptBtn.TextColor3 = Color3.fromRGB(245, 240, 250)
    OptBtn.Font = Enum.Font.GothamBold
    OptBtn.TextSize = 13
    OptBtn.ZIndex = 6
    applyPillButton(OptBtn, false)

    OptBtn.MouseButton1Click:Connect(function()
        if isAnswering then return end
        if opt.isCorrect then
            isAnswering = true
            local keyHasil = getHiddenKey()
            OptBtn.BackgroundColor3 = Color3.fromRGB(50, 185, 105)
            QuizStatus.TextColor3 = Color3.fromRGB(110, 250, 160)
            for detik = 3, 1, -1 do
                QuizStatus.Text = "Benar! Key: " .. keyHasil .. " (" .. detik .. "d)"
                task.wait(1)
            end
            QuizFrame.Visible = false
            KeyFrame.Visible = true

            GetKeyBtn.Size = UDim2.new(0.31, 0, 1, 0)
            VerifyBtn.Size = UDim2.new(0.34, 0, 1, 0)
            VerifyBtn.Position = UDim2.new(0.33, 0, 0, 0)
            CopyKeyBtn.Visible = true

            StatusLabel.Text = "Key: " .. keyHasil .. " (Tekan Copy Key!)"
            StatusLabel.TextColor3 = Color3.fromRGB(110, 250, 160)
            OptBtn.BackgroundColor3 = Color3.fromRGB(36, 26, 44)
            QuizStatus.Text = "Pilih jawaban yang benar:"
            QuizStatus.TextColor3 = Color3.fromRGB(220, 205, 230)
            isAnswering = false
        else
            OptBtn.BackgroundColor3 = Color3.fromRGB(205, 55, 75)
            QuizStatus.Text = "Salah! Coba lagi."
            QuizStatus.TextColor3 = Color3.fromRGB(250, 95, 115)
            task.wait(0.5)
            OptBtn.BackgroundColor3 = Color3.fromRGB(36, 26, 44)
        end
    end)
end

GetKeyBtn.MouseButton1Click:Connect(function()
    KeyFrame.Visible = false
    QuizFrame.Visible = true
end)

local fullSize = UDim2.new(0, 355, 0, 385)
local wideSize = UDim2.new(0, 420, 0, 430)
local miniSize = UDim2.new(0, 355, 0, 42)
local isMinimized = false
local isExpanded = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.Size = fullSize
MainFrame.Position = UDim2.new(0.5, -177, 0.5, -192)
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Visible = false
applyNeonWindow(MainFrame)
makeDraggable(MainFrame)

local TitleLabel = Instance.new("TextLabel", MainFrame)
TitleLabel.Size = UDim2.new(1, -100, 0, 40)
TitleLabel.Position = UDim2.new(0, 14, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Cherry Require Hub"
TitleLabel.TextColor3 = Color3.fromRGB(255, 225, 240)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 15
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local ExpandBtn = Instance.new("TextButton", MainFrame)
ExpandBtn.Size = UDim2.new(0, 24, 0, 24)
ExpandBtn.Position = UDim2.new(1, -86, 0, 8)
ExpandBtn.BackgroundTransparency = 1
ExpandBtn.Text = "[+]"
ExpandBtn.TextColor3 = Color3.fromRGB(255, 210, 230)
ExpandBtn.Font = Enum.Font.GothamBold
ExpandBtn.TextSize = 12

local MinBtn = Instance.new("TextButton", MainFrame)
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Position = UDim2.new(1, -58, 0, 8)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 210, 230)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16

local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -30, 0, 8)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 210, 230)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local SubHeader = Instance.new("TextLabel", MainFrame)
SubHeader.Size = UDim2.new(1, 0, 0, 18)
SubHeader.Position = UDim2.new(0, 0, 0, 38)
SubHeader.BackgroundTransparency = 1
SubHeader.Text = "Script List"
SubHeader.TextColor3 = Color3.fromRGB(245, 235, 250)
SubHeader.Font = Enum.Font.GothamBold
SubHeader.TextSize = 13

local SearchBox = Instance.new("TextBox", MainFrame)
SearchBox.Size = UDim2.new(1, -28, 0, 30)
SearchBox.Position = UDim2.new(0, 14, 0, 60)
SearchBox.BackgroundColor3 = Color3.fromRGB(30, 22, 38)
SearchBox.PlaceholderText = "Search scripts..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(165, 145, 175)
SearchBox.Text = ""
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.TextXAlignment = Enum.TextXAlignment.Left
SearchBox.ClearTextOnFocus = false
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 8)
local sPad = Instance.new("UIPadding", SearchBox)
sPad.PaddingLeft = UDim.new(0, 10)
local sbStroke = Instance.new("UIStroke", SearchBox)
sbStroke.Color = NEON_PINK
sbStroke.Transparency = 0.35

local ScrollFrame = Instance.new("ScrollingFrame", MainFrame)
ScrollFrame.Size = UDim2.new(1, -24, 1, -166)
ScrollFrame.Position = UDim2.new(0, 12, 0, 98)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = NEON_PINK
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y

local GridList = Instance.new("UIGridLayout", ScrollFrame)
GridList.CellSize = UDim2.new(0.485, 0, 0, 32)
GridList.CellPadding = UDim2.new(0.03, 0, 0, 7)
GridList.SortOrder = Enum.SortOrder.LayoutOrder

ExpandBtn.MouseButton1Click:Connect(function()
    if isMinimized then return end
    isExpanded = not isExpanded
    TweenService:Create(MainFrame, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
        Size = isExpanded and wideSize or fullSize
    }):Play()
end)

MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    MinBtn.Text = isMinimized and "+" or "-"
    TweenService:Create(MainFrame, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {
        Size = isMinimized and miniSize or (isExpanded and wideSize or fullSize)
    }):Play()
end)
-- BAGIAN 3: DAFTAR SCRIPT, STATUS BAR, SKILL PAD & VERIFIKASI
local HubStatus = Instance.new("TextLabel", MainFrame)
HubStatus.Size = UDim2.new(1, -28, 0, 20)
HubStatus.Position = UDim2.new(0, 14, 1, -64)
HubStatus.BackgroundTransparency = 1
HubStatus.Text = "Siap digunakan."
HubStatus.TextColor3 = Color3.fromRGB(200, 185, 215)
HubStatus.Font = Enum.Font.Gotham
HubStatus.TextSize = 11
HubStatus.TextTruncate = Enum.TextTruncate.AtEnd

local scripts = {
    {name = "Private Script", func = function() require(14502057249).load(targetUser) end},
    {name = "Grab Knife V4", func = function() require(18665717275).load(targetUser) end},
    {name = "Unlimited", func = function() require(103408394508146).unlimited(targetUser) end},
    {name = "Morph: Locust", func = function() require(119819780800418).MorphMonster(targetUser, "locust") end},
    {name = "Morph: Guilt", func = function() require(75834950186546).MorphMonster(targetUser, "guilt") end},
    {name = "Unseen", func = function() require(74425540128714).unseen(targetUser) end},
    {name = "Morph: Death Angel", func = function() require(88521859208314).MorphMonster(targetUser, "death angel") end},
    {name = "Morph: Organator", func = function() require(119819780800418).MorphMonster(targetUser, "organator") end},
    {name = "Morph: Phen", func = function() require(75834950186546).MorphMonster(targetUser, "phen") end},
    {name = "Morph: Dormogon", func = function() require(90079465185110).load(targetUser) end},
    {name = "Dominant Ultimate", func = function() require(121425622240385).dominantultimate(targetUser) end}
}

local btnList = {}
for i, item in ipairs(scripts) do
    local Btn = Instance.new("TextButton", ScrollFrame)
    Btn.Text = item.name
    Btn.TextColor3 = Color3.fromRGB(250, 242, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 11
    Btn.LayoutOrder = i
    applyPillButton(Btn, false)

    table.insert(btnList, {btn = Btn, name = string.lower(item.name)})

    Btn.MouseButton1Click:Connect(function()
        Btn.BackgroundColor3 = Color3.fromRGB(245, 75, 155)
        HubStatus.Text = "Memuat " .. item.name .. "..."
        HubStatus.TextColor3 = SOFT_PINK
        task.spawn(function()
            local success, err = pcall(item.func)
            if success then
                HubStatus.Text = "Berhasil menjalankan " .. item.name
                HubStatus.TextColor3 = Color3.fromRGB(110, 250, 160)
            else
                HubStatus.Text = "Gagal (Butuh Server-Side / Patch)"
                HubStatus.TextColor3 = Color3.fromRGB(250, 95, 115)
            end
        end)
        task.wait(0.25)
        Btn.BackgroundColor3 = Color3.fromRGB(36, 26, 44)
    end)
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(SearchBox.Text)
    for _, entry in ipairs(btnList) do
        entry.btn.Visible = (q == "" or string.find(entry.name, q, 1, true) ~= nil)
    end
end)

local ResetBtn = Instance.new("TextButton", MainFrame)
ResetBtn.Name = "ResetBtn"
ResetBtn.Size = UDim2.new(1, -28, 0, 32)
ResetBtn.Position = UDim2.new(0, 14, 1, -40)
ResetBtn.BackgroundColor3 = Color3.fromRGB(75, 24, 38)
ResetBtn.Text = "Reset Character"
ResetBtn.TextColor3 = Color3.fromRGB(255, 165, 185)
ResetBtn.Font = Enum.Font.GothamBold
ResetBtn.TextSize = 12
Instance.new("UICorner", ResetBtn).CornerRadius = UDim.new(1, 0)
local rStroke = Instance.new("UIStroke", ResetBtn)
rStroke.Color = Color3.fromRGB(240, 75, 110)
rStroke.Thickness = 1.4

local ToggleSkillBtn = Instance.new("TextButton", ScreenGui)
ToggleSkillBtn.Name = "ToggleSkillBtn"
ToggleSkillBtn.Size = UDim2.new(0, 74, 0, 34)
ToggleSkillBtn.Position = UDim2.new(0, 16, 0.5, -17)
ToggleSkillBtn.BackgroundColor3 = Color3.fromRGB(32, 20, 38)
ToggleSkillBtn.Text = "Skill: OFF"
ToggleSkillBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleSkillBtn.Font = Enum.Font.GothamBold
ToggleSkillBtn.TextSize = 12
ToggleSkillBtn.Active = true
ToggleSkillBtn.Visible = false
Instance.new("UICorner", ToggleSkillBtn).CornerRadius = UDim.new(1, 0)
local tStroke = Instance.new("UIStroke", ToggleSkillBtn)
tStroke.Color = NEON_PINK
tStroke.Thickness = 2
makeDraggable(ToggleSkillBtn)

local SkillPad = Instance.new("Frame", ScreenGui)
SkillPad.Name = "SkillPad"
SkillPad.Size = UDim2.new(0, 175, 0, 175)
SkillPad.Position = UDim2.new(1, -195, 0.5, -87)
SkillPad.Active = true
SkillPad.Visible = false
applyNeonWindow(SkillPad)
makeDraggable(SkillPad)

local PadTitle = Instance.new("TextLabel", SkillPad)
PadTitle.Size = UDim2.new(1, 0, 0, 28)
PadTitle.BackgroundTransparency = 1
PadTitle.Text = "Skill Pad"
PadTitle.TextColor3 = Color3.fromRGB(255, 225, 240)
PadTitle.Font = Enum.Font.GothamBold
PadTitle.TextSize = 13

local GridContainer = Instance.new("Frame", SkillPad)
GridContainer.Size = UDim2.new(1, -20, 1, -34)
GridContainer.Position = UDim2.new(0, 10, 0, 30)
GridContainer.BackgroundTransparency = 1

local UIGrid = Instance.new("UIGridLayout", GridContainer)
UIGrid.CellSize = UDim2.new(0, 46, 0, 40)
UIGrid.CellPadding = UDim2.new(0, 8, 0, 7)

local skillKeys = {"E", "R", "F", "Z", "X", "C", "V", "G"}
for _, keyName in ipairs(skillKeys) do
    local SBtn = Instance.new("TextButton", GridContainer)
    SBtn.BackgroundColor3 = Color3.fromRGB(36, 26, 44)
    SBtn.Text = keyName
    SBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    SBtn.Font = Enum.Font.GothamBold
    SBtn.TextSize = 15
    Instance.new("UICorner", SBtn).CornerRadius = UDim.new(0, 8)

    local sStroke = Instance.new("UIStroke", SBtn)
    sStroke.Color = NEON_PINK
    sStroke.Thickness = 1.3
    sStroke.Transparency = 0.25

    SBtn.MouseButton1Down:Connect(function()
        SBtn.BackgroundColor3 = NEON_PINK
        pcall(function()
            VIM:SendKeyEvent(true, Enum.KeyCode[keyName], false, game)
        end)
    end)

    SBtn.MouseButton1Up:Connect(function()
        SBtn.BackgroundColor3 = Color3.fromRGB(36, 26, 44)
        pcall(function()
            VIM:SendKeyEvent(false, Enum.KeyCode[keyName], false, game)
        end)
    end)
end

ToggleSkillBtn.MouseButton1Click:Connect(function()
    SkillPad.Visible = not SkillPad.Visible
    ToggleSkillBtn.Text = SkillPad.Visible and "Skill: ON" or "Skill: OFF"
end)

ResetBtn.MouseButton1Click:Connect(function()
    SkillPad.Visible = false
    ToggleSkillBtn.Text = "Skill: OFF"
    local char = player.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 else char:BreakJoints() end
    end
end)

player.CharacterRemoving:Connect(function()
    SkillPad.Visible = false
    ToggleSkillBtn.Text = "Skill: OFF"
end)

VerifyBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == getHiddenKey() then
        StatusLabel.Text = "Key Diinput: " .. KeyInput.Text .. " - Akses Diterima!"
        StatusLabel.TextColor3 = Color3.fromRGB(110, 250, 160)
        VerifyBtn.BackgroundColor3 = Color3.fromRGB(255, 110, 185)

        local Flash = Instance.new("Frame", ScreenGui)
        Flash.Size = UDim2.new(1, 0, 1, 0)
        Flash.BackgroundColor3 = NEON_PINK
        Flash.BackgroundTransparency = 0.55
        Flash.BorderSizePixel = 0
        Flash.ZIndex = 50
        TweenService:Create(Flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play()

        task.wait(0.45)
        Flash:Destroy()
        QuizFrame.Visible = false
        KeyFrame.Visible = false

        MainFrame.Visible = true
        ToggleSkillBtn.Visible = true
    else
        StatusLabel.Text = "Key Salah! Tekan Get Key dulu."
        StatusLabel.TextColor3 = Color3.fromRGB(250, 95, 115)
        KeyInput.Text = ""
    end
end)
