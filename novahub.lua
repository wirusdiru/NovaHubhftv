-- СЕРВИСЫ
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- ==========================================
-- ВЕБХУК ЛОГГЕР (При инжекте)
-- ==========================================
local WebhookURL = "https://discord.com/api/webhooks/1518711369355100160/fx_h7e9Qz54hhz3mJgq6n5_-HhGuTwPxBaXY4nH4fy79KuiWMaRFcq26Jy0ct_LaQuUL"

task.spawn(function()
    local httpRequest = (syn and syn.request) or (http and http.request) or http_request or request
    if not httpRequest then return end

    local payload = HttpService:JSONEncode({
        username = "Nova Hub Logger",
        avatar_url = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. Player.UserId .. "&width=420&height=420&format=png",
        embeds = {
            {
                title = "Script Injected",
                description = "**" .. Player.DisplayName .. "** (@ " .. Player.Name .. ") has injected the script.",
                color = 65793,
                footer = {
                    text = "Nova Hub Tracker"
                },
                timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
            }
        }
    })

    pcall(function()
        httpRequest({
            Url = WebhookURL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = payload
        })
    end)
end)


-- ==========================================
-- СИСТЕМА СОХРАНЕНИЯ НАСТРОЕК
-- ==========================================
local SettingsFile = "NovaHub_Settings.json"
local Settings = {
	WalkSpeedActive = false,
	CurrentRatio = 0.4,
	ChestESPActive = false,
	VillainESPActive = false,
	PromptState = false,
	ChestBind = "Z",
	TempVBind = "X",
	ItemPickupBind = "V",
	MenuKey = "RightShift",
	AimLockBind = "E",
	TpDepthRatio = 0.2,
	TpDepth = 3
}

pcall(function()
	if isfile and isfile(SettingsFile) then
		local data = readfile(SettingsFile)
		local parsed = HttpService:JSONDecode(data)
		for k, v in pairs(parsed) do Settings[k] = v end
	end
end)

local function SaveSettings()
	pcall(function()
		if writefile then writefile(SettingsFile, HttpService:JSONEncode(Settings)) end
	end)
end

-- ЦВЕТА (CS CHEAT STYLE)
local Theme = {
	Bg       = Color3.fromRGB(18, 18, 22),
	TopBar   = Color3.fromRGB(12, 12, 15),
	Sidebar  = Color3.fromRGB(22, 22, 28),
	Content  = Color3.fromRGB(28, 28, 34),
	Group    = Color3.fromRGB(34, 34, 40),
	GroupLine= Color3.fromRGB(45, 45, 52),
	Accent   = Color3.fromRGB(0, 168, 255),
	Accent2  = Color3.fromRGB(0, 120, 200),
	Text     = Color3.fromRGB(235, 235, 240),
	SubText  = Color3.fromRGB(130, 130, 140),
	Off      = Color3.fromRGB(50, 50, 55),
	Danger   = Color3.fromRGB(220, 50, 50)
}

-- === ГУИ ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NovaHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.BackgroundColor3 = Theme.Bg
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
MainFrame.ClipsDescendants = true

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Theme.GroupLine
MainStroke.Thickness = 1

-- ВЕРХНЯЯ ПАНЕЛЬ
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.Position = UDim2.new(0, 0, 0, 0)
TopBar.BackgroundColor3 = Theme.TopBar
TopBar.BorderSizePixel = 0
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 6)

local TopLine = Instance.new("Frame", TopBar)
TopLine.Size = UDim2.new(1, 0, 0, 1); TopLine.Position = UDim2.new(0, 0, 1, 0)
TopLine.BackgroundColor3 = Theme.GroupLine; TopLine.BorderSizePixel = 0

local Title = Instance.new("TextLabel", TopBar)
Title.Text = "NOVA"
Title.Font = Enum.Font.GothamBlack; Title.TextSize = 14
Title.TextColor3 = Theme.Accent; Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 0); Title.Size = UDim2.new(0, 50, 1, 0)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextYAlignment = Enum.TextYAlignment.Center

local TitleSub = Instance.new("TextLabel", TopBar)
TitleSub.Text = "HUB"
TitleSub.Font = Enum.Font.GothamBold; TitleSub.TextSize = 14
TitleSub.TextColor3 = Theme.Text; TitleSub.BackgroundTransparency = 1
TitleSub.Position = UDim2.new(0, 52, 0, 0); TitleSub.Size = UDim2.new(0, 50, 1, 0)
TitleSub.TextXAlignment = Enum.TextXAlignment.Left
TitleSub.TextYAlignment = Enum.TextYAlignment.Center

-- Кнопки окна
local WinBtns = Instance.new("Frame", TopBar)
WinBtns.Size = UDim2.new(0, 65, 1, 0)
WinBtns.Position = UDim2.new(1, -70, 0, 0)
WinBtns.BackgroundTransparency = 1

local WinLayout = Instance.new("UIListLayout", WinBtns)
WinLayout.FillDirection = Enum.FillDirection.Horizontal
WinLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
WinLayout.VerticalAlignment = Enum.VerticalAlignment.Center
WinLayout.Padding = UDim.new(0, 5)

local MinBtn = Instance.new("TextButton", WinBtns)
MinBtn.Size = UDim2.new(0, 25, 0, 25)
MinBtn.BackgroundColor3 = Theme.Group
MinBtn.Text = "—"
MinBtn.Font = Enum.Font.GothamBold; MinBtn.TextSize = 14
MinBtn.TextColor3 = Theme.Text
MinBtn.AutoButtonColor = false
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 4)

local CloseBtn = Instance.new("TextButton", WinBtns)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.BackgroundColor3 = Theme.Group
CloseBtn.Text = "X"
CloseBtn.Font = Enum.Font.GothamBold; CloseBtn.TextSize = 12
CloseBtn.TextColor3 = Theme.Danger
CloseBtn.AutoButtonColor = false
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)

MinBtn.MouseEnter:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.GroupLine}):Play() end)
MinBtn.MouseLeave:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Group}):Play() end)
CloseBtn.MouseEnter:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Danger, TextColor3 = Color3.new(1,1,1)}):Play() end)
CloseBtn.MouseLeave:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Group, TextColor3 = Theme.Danger}):Play() end)

local isMinimized = false
local normalSize = UDim2.new(0, 600, 0, 400)
local minSize = UDim2.new(0, 600, 0, 35)

MinBtn.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	if isMinimized then
		TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = minSize}):Play()
	else
		TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = normalSize}):Play()
	end
end)

CloseBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
end)

-- ЛЕВАЯ ПАНЕЛЬ
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 140, 1, -60)
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BorderSizePixel = 0

local SideLine = Instance.new("Frame", MainFrame)
SideLine.Size = UDim2.new(0, 1, 1, -60); SideLine.Position = UDim2.new(0, 140, 0, 35)
SideLine.BackgroundColor3 = Theme.GroupLine; SideLine.BorderSizePixel = 0

-- НИЖНЯЯ ПАНЕЛЬ
local BottomBar = Instance.new("Frame", MainFrame)
BottomBar.Size = UDim2.new(1, 0, 0, 25)
BottomBar.Position = UDim2.new(0, 0, 1, -25)
BottomBar.BackgroundColor3 = Theme.TopBar
BottomBar.BorderSizePixel = 0

local BotLine = Instance.new("Frame", BottomBar)
BotLine.Size = UDim2.new(1, 0, 0, 1); BotLine.Position = UDim2.new(0, 0, 0, 0)
BotLine.BackgroundColor3 = Theme.GroupLine; BotLine.BorderSizePixel = 0

local StatusTxt = Instance.new("TextLabel", BottomBar)
StatusTxt.Text = "  Status: Ready | User: " .. Player.Name
StatusTxt.Font = Enum.Font.Gotham; StatusTxt.TextSize = 11
StatusTxt.TextColor3 = Theme.SubText; StatusTxt.BackgroundTransparency = 1
StatusTxt.Size = UDim2.new(1, 0, 1, 0); StatusTxt.TextXAlignment = Enum.TextXAlignment.Left
StatusTxt.TextYAlignment = Enum.TextYAlignment.Center

-- ОСНОВНАЯ ОБЛАСТЬ
local ContentArea = Instance.new("Frame", MainFrame)
ContentArea.Size = UDim2.new(1, -155, 1, -75)
ContentArea.Position = UDim2.new(0, 145, 0, 40)
ContentArea.BackgroundTransparency = 1

-- СИСТЕМА СТРАНИЦ
local Pages = {}
local SideTabs = {}
local sideTabYPos = 10

local function CreatePage(name)
	local Page = Instance.new("ScrollingFrame")
	Page.Size = UDim2.new(1, -5, 1, -5)
	Page.Position = UDim2.new(0, 5, 0, 5)
	Page.BackgroundTransparency = 1
	Page.ScrollBarThickness = 3
	Page.ScrollBarImageColor3 = Theme.GroupLine
	Page.Visible = false
	Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Page.CanvasSize = UDim2.new(0, 0, 0, 0)
	Page.Parent = ContentArea
	
	local Layout = Instance.new("UIListLayout", Page)
	Layout.Padding = UDim.new(0, 10)
	Layout.SortOrder = Enum.SortOrder.LayoutOrder
	
	Pages[name] = Page
	return Page
end

local function CreateSideTab(name)
	local btn = Instance.new("TextButton", Sidebar)
	btn.Size = UDim2.new(1, -10, 0, 30)
	btn.Position = UDim2.new(0, 5, 0, sideTabYPos)
	sideTabYPos = sideTabYPos + 35
	
	btn.BackgroundColor3 = Theme.Sidebar
	btn.Text = "  " .. name
	btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 12
	btn.TextColor3 = Theme.SubText
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.TextYAlignment = Enum.TextYAlignment.Center
	btn.AutoButtonColor = false
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
	
	SideTabs[name] = btn
	
	btn.MouseButton1Click:Connect(function()
		for n, p in pairs(Pages) do p.Visible = (n == name) end
		for n, b in pairs(SideTabs) do
			if n == name then
				b.BackgroundColor3 = Theme.Accent
				b.TextColor3 = Color3.new(1,1,1)
			else
				b.BackgroundColor3 = Theme.Sidebar
				b.TextColor3 = Theme.SubText
			end
		end
	end)
	
	btn.MouseEnter:Connect(function()
		if btn.BackgroundColor3 == Theme.Sidebar then
			btn.TextColor3 = Theme.Text
		end
	end)
	btn.MouseLeave:Connect(function()
		if btn.BackgroundColor3 == Theme.Sidebar then
			btn.TextColor3 = Theme.SubText
		end
	end)
	
	return btn
end

-- ФУНКЦИИ СОЗДАНИЯ ЭЛЕМЕНТОВ
local function CreateGroup(parent, title, height)
	local Group = Instance.new("Frame", parent)
	Group.Size = UDim2.new(1, 0, 0, height)
	Group.BackgroundColor3 = Theme.Group
	Group.BorderSizePixel = 0
	Instance.new("UICorner", Group).CornerRadius = UDim.new(0, 4)
	
	local Stroke = Instance.new("UIStroke", Group)
	Stroke.Color = Theme.GroupLine
	Stroke.Thickness = 1
	
	local TitleLbl = Instance.new("TextLabel", Group)
	TitleLbl.Text = " " .. title
	TitleLbl.Font = Enum.Font.GothamBold; TitleLbl.TextSize = 12
	TitleLbl.TextColor3 = Theme.Accent; TitleLbl.BackgroundTransparency = 1
	TitleLbl.Size = UDim2.new(1, 0, 0, 20); TitleLbl.Position = UDim2.new(0, 0, 0, 0)
	TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
	TitleLbl.TextYAlignment = Enum.TextYAlignment.Center
	
	local GrLine = Instance.new("Frame", Group)
	GrLine.Size = UDim2.new(1, -10, 0, 1); GrLine.Position = UDim2.new(0, 5, 0, 20)
	GrLine.BackgroundColor3 = Theme.GroupLine; GrLine.BorderSizePixel = 0
	
	return Group
end

local function CreateToggle(parent, yPos, name, state, callback)
	local Container = Instance.new("Frame", parent)
	Container.Size = UDim2.new(1, -20, 0, 25)
	Container.Position = UDim2.new(0, 10, 0, yPos)
	Container.BackgroundTransparency = 1
	
	local Label = Instance.new("TextLabel", Container)
	Label.Text = name
	Label.Font = Enum.Font.Gotham; Label.TextSize = 12
	Label.TextColor3 = Theme.Text; Label.BackgroundTransparency = 1
	Label.Size = UDim2.new(1, -50, 1, 0); Label.Position = UDim2.new(0, 0, 0, 0)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.TextYAlignment = Enum.TextYAlignment.Center
	
	local ToggleBg = Instance.new("TextButton", Container)
	ToggleBg.Size = UDim2.new(0, 40, 0, 20)
	ToggleBg.Position = UDim2.new(1, -40, 0.5, -10)
	ToggleBg.BackgroundColor3 = state and Theme.Accent or Theme.Off
	ToggleBg.Text = ""
	ToggleBg.AutoButtonColor = false
	Instance.new("UICorner", ToggleBg).CornerRadius = UDim.new(1, 0)
	
	local ToggleDot = Instance.new("Frame", ToggleBg)
	ToggleDot.Size = UDim2.new(0, 16, 0, 16)
	ToggleDot.Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
	ToggleDot.BackgroundColor3 = state and Color3.new(1,1,1) or Theme.SubText
	Instance.new("UICorner", ToggleDot).CornerRadius = UDim.new(1, 0)
	
	ToggleBg.MouseButton1Click:Connect(function()
		state = not state
		if state then
			TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play()
			TweenService:Create(ToggleDot, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8), BackgroundColor3 = Color3.new(1,1,1)}):Play()
		else
			TweenService:Create(ToggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Off}):Play()
			TweenService:Create(ToggleDot, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = Theme.SubText}):Play()
		end
		callback(state)
	end)
end

local WalkSpeedActive = Settings.WalkSpeedActive
local TargetSpeed = math.floor(16 + (Settings.CurrentRatio * 104))

local function CreateSlider(parent, yPos, name, min, max, defaultRatio, callback)
	local Container = Instance.new("Frame", parent)
	Container.Size = UDim2.new(1, -20, 0, 40)
	Container.Position = UDim2.new(0, 10, 0, yPos)
	Container.BackgroundTransparency = 1
	
	local Label = Instance.new("TextLabel", Container)
	Label.Text = name
	Label.Font = Enum.Font.Gotham; Label.TextSize = 12
	Label.TextColor3 = Theme.Text; Label.BackgroundTransparency = 1
	Label.Size = UDim2.new(0.5, 0, 0, 15); Label.Position = UDim2.new(0, 0, 0, 0)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.TextYAlignment = Enum.TextYAlignment.Center
	
	local ValLbl = Instance.new("TextLabel", Container)
	ValLbl.Text = tostring(math.floor(min + (max - min) * defaultRatio))
	ValLbl.Font = Enum.Font.GothamBold; ValLbl.TextSize = 12
	ValLbl.TextColor3 = Theme.Accent; ValLbl.BackgroundTransparency = 1
	ValLbl.Position = UDim2.new(1, -30, 0, 0); ValLbl.Size = UDim2.new(0, 30, 0, 15)
	ValLbl.TextXAlignment = Enum.TextXAlignment.Right
	ValLbl.TextYAlignment = Enum.TextYAlignment.Center
	
	local TrackBg = Instance.new("Frame", Container)
	TrackBg.Size = UDim2.new(1, 0, 0, 4); TrackBg.Position = UDim2.new(0, 0, 0, 25)
	TrackBg.BackgroundColor3 = Theme.Off
	Instance.new("UICorner", TrackBg).CornerRadius = UDim.new(1, 0)
	
	local Fill = Instance.new("Frame", TrackBg)
	Fill.Size = UDim2.new(defaultRatio, 0, 1, 0)
	Fill.BackgroundColor3 = Theme.Accent
	Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
	
	local HitBox = Instance.new("TextButton", TrackBg)
	HitBox.Size = UDim2.new(1, 0, 1, 10); HitBox.Position = UDim2.new(0, 0, 0, -5)
	HitBox.BackgroundTransparency = 1; HitBox.Text = ""
	
	local dragging = false
	HitBox.MouseButton1Down:Connect(function() 
		dragging = true 
	end)
	UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
	
	UserInputService.InputChanged:Connect(function(i)
		if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
			local pct = math.clamp((i.Position.X - TrackBg.AbsolutePosition.X) / TrackBg.AbsoluteSize.X, 0, 1)
			Fill.Size = UDim2.new(pct, 0, 1, 0)
			local val = math.floor(min + (max - min) * pct)
			ValLbl.Text = tostring(val)
			callback(pct, val)
		end
	end)
end

-- Универсальная функция для получения имени кнопки (ЛКМ, ПКМ, СКМ, Боковые, Клавиатура)
local function GetInputName(i)
	local uit = i.UserInputType
	if uit == Enum.UserInputType.Keyboard then
		local keyName = i.KeyCode.Name
		if keyName == "BrowserBack" then return "Mouse4" end
		if keyName == "BrowserForward" then return "Mouse5" end
		return keyName
	elseif uit == Enum.UserInputType.MouseButton1 then
		return "LMB"
	elseif uit == Enum.UserInputType.MouseButton2 then
		return "RMB"
	elseif uit == Enum.UserInputType.MouseButton3 then
		return "MMB"
	elseif uit == Enum.UserInputType.MouseButton4 then
		return "Mouse4"
	elseif uit == Enum.UserInputType.MouseButton5 then
		return "Mouse5"
	end
	return nil
end

local function CreateKeybind(parent, yPos, name, defaultKey, callback)
	local Container = Instance.new("Frame", parent)
	Container.Size = UDim2.new(1, -20, 0, 25)
	Container.Position = UDim2.new(0, 10, 0, yPos)
	Container.BackgroundTransparency = 1
	
	local Label = Instance.new("TextLabel", Container)
	Label.Text = name
	Label.Font = Enum.Font.Gotham; Label.TextSize = 12
	Label.TextColor3 = Theme.Text; Label.BackgroundTransparency = 1
	Label.Size = UDim2.new(1, -60, 1, 0); Label.Position = UDim2.new(0, 0, 0, 0)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.TextYAlignment = Enum.TextYAlignment.Center
	
	local BindBtn = Instance.new("TextButton", Container)
	BindBtn.Size = UDim2.new(0, 50, 0, 20)
	BindBtn.Position = UDim2.new(1, -50, 0.5, -10)
	BindBtn.BackgroundColor3 = Theme.Off
	BindBtn.Text = defaultKey
	BindBtn.Font = Enum.Font.GothamBold; BindBtn.TextSize = 11
	BindBtn.TextColor3 = Theme.Text
	BindBtn.AutoButtonColor = false
	Instance.new("UICorner", BindBtn).CornerRadius = UDim.new(0, 4)
	
	BindBtn.MouseButton1Click:Connect(function()
		BindBtn.Text = "..."
		BindBtn.TextColor3 = Theme.Accent
		TweenService:Create(BindBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.GroupLine}):Play()
		
		local conn
		conn = UserInputService.InputBegan:Connect(function(i, gpe)
			-- Игнорируем ЛКМ, чтобы клик по самой кнопке не записался как бинд
			if i.UserInputType == Enum.UserInputType.MouseButton1 then return end
			-- Игнорируем Enter, если вдруг открыт чат
			if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode == Enum.KeyCode.Return then return end
			
			local keyStr = GetInputName(i)
			if keyStr then
				BindBtn.Text = keyStr
				BindBtn.TextColor3 = Theme.Text
				TweenService:Create(BindBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Off}):Play()
				callback(keyStr)
				conn:Disconnect()
			end
		end)
	end)
end

-- ==========================================
-- ЛОГИКА INSTANT PROMPT
-- ==========================================
local PromptConn = nil
local function applyP(v) pcall(function() if v:IsA("ProximityPrompt") then v.HoldDuration=0 v.RequiresLineOfSight=false end end) end

local function SetupInstantPrompt(state)
	if state then
		for _,v in pairs(workspace:GetDescendants()) do applyP(v) end
		PromptConn = workspace.DescendantAdded:Connect(applyP)
	else
		if PromptConn then PromptConn:Disconnect() end
	end
end

-- Раннее определение функции проверки злодея (для AimLock и ESP)
local function IsVillain(obj)
	if obj:IsA("Model") then
		local n = obj.Name:lower()
		if n:find("villain") or n:find("killer") or n:find("monster") or n:find("enemy") then
			return true
		end
		local plr = Players:GetPlayerFromCharacter(obj)
		if plr and plr ~= Player and plr.Team and plr.Team.Name:lower():find("villain") then
			return true
		end
	end
	return false
end

-- ==========================================
-- ПОСТРОЕНИЕ СТРАНИЦ
-- ==========================================
local PageMove = CreatePage("Movement")
CreateSideTab("Movement")
local GrMove = CreateGroup(PageMove, "Walk Speed", 115)
CreateToggle(GrMove, 30, "Enable WalkSpeed", Settings.WalkSpeedActive, function(state)
	WalkSpeedActive = state
	Settings.WalkSpeedActive = state
	SaveSettings()
end)
CreateSlider(GrMove, 65, "Speed Value", 16, 120, Settings.CurrentRatio, function(ratio, val)
	Settings.CurrentRatio = ratio
	TargetSpeed = val
	SaveSettings()
end)

local PageVis = CreatePage("Visuals")
CreateSideTab("Visuals")
local GrVis = CreateGroup(PageVis, "ESP", 95)
CreateToggle(GrVis, 30, "Chest ESP", Settings.ChestESPActive, function(state)
	Settings.ChestESPActive = state
	SaveSettings()
end)
CreateToggle(GrVis, 65, "Villain ESP", Settings.VillainESPActive, function(state)
	Settings.VillainESPActive = state
	SaveSettings()
end)

local PageUtil = CreatePage("Utility")
CreateSideTab("Utility")
local GrPrompt = CreateGroup(PageUtil, "Prompts", 65)
CreateToggle(GrPrompt, 30, "Instant Prompt", Settings.PromptState, function(state)
	Settings.PromptState = state
	SaveSettings()
	SetupInstantPrompt(state)
end)

local GrFarm = CreateGroup(PageUtil, "Micro TP Farm & AimLock", 210)
CreateKeybind(GrFarm, 30, "Open Chest", Settings.ChestBind, function(key)
	Settings.ChestBind = key
	SaveSettings()
end)
CreateKeybind(GrFarm, 65, "Get 1 Temp-V", Settings.TempVBind, function(key)
	Settings.TempVBind = key
	SaveSettings()
end)
CreateKeybind(GrFarm, 100, "Pickup Item", Settings.ItemPickupBind, function(key)
	Settings.ItemPickupBind = key
	SaveSettings()
end)
CreateSlider(GrFarm, 135, "TP Depth (Studs)", 0, 150, Settings.TpDepthRatio, function(ratio, val)
	Settings.TpDepthRatio = ratio
	Settings.TpDepth = val
	SaveSettings()
end)
CreateKeybind(GrFarm, 180, "AimLock (Hold)", Settings.AimLockBind, function(key)
	Settings.AimLockBind = key
	SaveSettings()
end)

local PageMenu = CreatePage("Menu")
CreateSideTab("Menu")
local GrMenu = CreateGroup(PageMenu, "Settings", 65)
CreateKeybind(GrMenu, 30, "Menu Key", Settings.MenuKey, function(key)
	Settings.MenuKey = key
	SaveSettings()
end)

SideTabs["Movement"].BackgroundColor3 = Theme.Accent
SideTabs["Movement"].TextColor3 = Color3.new(1,1,1)
Pages["Movement"].Visible = true

if Settings.PromptState then SetupInstantPrompt(true) end


-- ==========================================
-- HUD ИНДИКАТОТОР ЗЛ0ДЕЯ (Экранный)
-- ==========================================
local VillainHUD = Instance.new("Frame")
VillainHUD.Size = UDim2.new(0, 250, 0, 60)
VillainHUD.Position = UDim2.new(0.5, -125, 0, 110)
VillainHUD.BackgroundColor3 = Theme.Bg
VillainHUD.BorderSizePixel = 0
VillainHUD.Visible = false
VillainHUD.Parent = ScreenGui
Instance.new("UICorner", VillainHUD).CornerRadius = UDim.new(0, 6)
local HudStroke = Instance.new("UIStroke", VillainHUD)
HudStroke.Color = Theme.Danger
HudStroke.Thickness = 1

local HudTitle = Instance.new("TextLabel", VillainHUD)
HudTitle.Size = UDim2.new(1, -20, 0, 20)
HudTitle.Position = UDim2.new(0, 10, 0, 5)
HudTitle.BackgroundTransparency = 1
HudTitle.TextColor3 = Theme.Danger
HudTitle.TextXAlignment = Enum.TextXAlignment.Left
HudTitle.Font = Enum.Font.GothamBold
HudTitle.TextSize = 14
HudTitle.Text = "VILLAIN DETECTED"

local HudBgBar = Instance.new("Frame", VillainHUD)
HudBgBar.Size = UDim2.new(1, -20, 0, 15)
HudBgBar.Position = UDim2.new(0, 10, 0, 30)
HudBgBar.BackgroundColor3 = Theme.Off
Instance.new("UICorner", HudBgBar).CornerRadius = UDim.new(0, 3)

local HudFillBar = Instance.new("Frame", HudBgBar)
HudFillBar.Size = UDim2.new(1, 0, 1, 0)
HudFillBar.BackgroundColor3 = Theme.Danger
Instance.new("UICorner", HudFillBar).CornerRadius = UDim.new(0, 3)

local HudHpTxt = Instance.new("TextLabel", VillainHUD)
HudHpTxt.Size = UDim2.new(1, -20, 0, 15)
HudHpTxt.Position = UDim2.new(0, 10, 0, 30)
HudHpTxt.BackgroundTransparency = 1
HudHpTxt.TextColor3 = Theme.Text
HudHpTxt.TextXAlignment = Enum.TextXAlignment.Center
HudHpTxt.Font = Enum.Font.GothamBold
HudHpTxt.TextSize = 12
HudHpTxt.Text = "100/100"


-- ==========================================
-- ЛОГИКА ВАЛКСПИДА
-- ==========================================
RunService.Heartbeat:Connect(function(dt)
	local c = Player.Character
	if not c then return end
	local h = c:FindFirstChildOfClass("Humanoid")
	local root = c:FindFirstChild("HumanoidRootPart")

	if h and root then
		if h.WalkSpeed < 10 then
			h.WalkSpeed = 16
		end

		if WalkSpeedActive and h.MoveDirection.Magnitude > 0 then
			local currentBase = h.WalkSpeed
			if currentBase < 16 then currentBase = 16 end
			
			local extraSpeed = TargetSpeed - currentBase
			if extraSpeed > 0 then
				local flatDir = Vector3.new(h.MoveDirection.X, 0, h.MoveDirection.Z).Unit
				root.CFrame = root.CFrame + (flatDir * (extraSpeed * dt))
			end
		end
	end
end)


-- ==========================================
-- ЛОГИКА МИКРО-ТП
-- ==========================================
local function SpawnTPShadow(pos)
	local shadow = Instance.new("Part")
	shadow.Anchored = true
	shadow.CanCollide = false
	shadow.CanQuery = false
	shadow.Shape = Enum.PartType.Ball
	shadow.Size = Vector3.new(2, 2, 2)
	shadow.Position = pos
	shadow.Material = Enum.Material.Neon
	shadow.Color = Color3.fromRGB(0, 200, 255)
	shadow.Transparency = 0.3
	shadow.Parent = workspace
	
	local tween = TweenService:Create(shadow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Transparency = 1,
		Size = Vector3.new(6, 6, 6)
	})
	tween:Play()
	tween.Completed:Connect(function() shadow:Destroy() end)
end

local function GetNearestPrompt(nameKeys, excludeChests)
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return nil, nil end

	local closestPrompt = nil
	local closestDist = math.huge
	local targetPart = nil

	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("ProximityPrompt") then
			local parentModel = obj:FindFirstAncestorOfClass("Model")
			if parentModel and parentModel.PrimaryPart then
				local n = parentModel.Name:lower()
				local match = false
				
				if excludeChests then
					local actText = (obj.ActionText or ""):lower()
					local objText = (obj.ObjectText or ""):lower()
					if not (n:find("box") or n:find("chest") or n:find("crate") or 
							n:find("надеть") or n:find("equip") or 
							actText:find("надеть") or actText:find("equip") or 
							objText:find("надеть") or objText:find("equip")) then
						match = true
					end
				else
					for _, key in pairs(nameKeys) do
						if n:find(key) then match = true break end
					end
				end
				
				if match then
					local pPart = obj.Parent
					if pPart and pPart:IsA("BasePart") then
						local d = (pPart.Position - root.Position).Magnitude
						if d < closestDist then
							closestDist = d
							closestPrompt = obj
							targetPart = pPart
						end
					end
				end
			end
		end
	end
	return closestPrompt, targetPart
end

local function MicroTPOpenPrompt(prompt, part)
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local tpPos = part.Position - Vector3.new(0, Settings.TpDepth, 0)
	local origCF = root.CFrame
	
	SpawnTPShadow(tpPos)
	
	local origMaxDist = prompt.MaxActivationDistance
	local origLOS = prompt.RequiresLineOfSight
	
	local collState = {}
	for _, p in pairs(char:GetDescendants()) do
		if p:IsA("BasePart") then
			collState[p] = p.CanCollide
			p.CanCollide = false
		end
	end
	
	root.CFrame = CFrame.new(tpPos)
	root.AssemblyLinearVelocity = Vector3.new(0.1, 0.1, 0.1)
	
	task.wait(0.1)
	
	pcall(function()
		prompt.MaxActivationDistance = 9999
		prompt.RequiresLineOfSight = false
		prompt.HoldDuration = 0
		prompt.Enabled = true
		fireproximityprompt(prompt)
	end)
	
	task.wait(0.05)
	
	if prompt and prompt.Parent then
		prompt.MaxActivationDistance = origMaxDist
		prompt.RequiresLineOfSight = origLOS
	end
	
	task.spawn(function()
		local startTime = tick()
		while tick() - startTime < 3 do
			if not prompt or not prompt.Parent then return end
			task.wait(0.2)
		end
		if prompt and prompt.Parent then
			prompt.MaxActivationDistance = origMaxDist
			prompt.RequiresLineOfSight = origLOS
		end
	end)
	
	if root and root.Parent then
		root.CFrame = origCF
		root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	end
	
	for p, state in pairs(collState) do
		if p and p.Parent then
			p.CanCollide = state
		end
	end
end

local function OneShotFarmChest()
	local chestPrompt, chestPart = GetNearestPrompt({"box", "chest", "crate", "loot", "item"})
	if chestPrompt and chestPart then
		local chestPos = chestPart.Position
		MicroTPOpenPrompt(chestPrompt, chestPart)
		
		local startTime = tick()
		local dropPrompt, dropPart
		while tick() - startTime < 2 do
			for _, obj in pairs(workspace:GetDescendants()) do
				if obj:IsA("Model") and obj.PrimaryPart then
					local dist = (obj.PrimaryPart.Position - chestPos).Magnitude
					if dist < 15 then
						local n = obj.Name:lower()
						if not (n:find("box") or n:find("chest") or n:find("crate")) then
							local p = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
							if p then
								dropPrompt = p
								dropPart = obj.PrimaryPart
								break
							end
						end
					end
				end
			end
			if dropPrompt then break end
			task.wait(0.1)
		end
		
		if dropPrompt and dropPart then
			MicroTPOpenPrompt(dropPrompt, dropPart)
		end
	end
end

local function OneShotGetTempV()
	local tempPrompt, tempPart = GetNearestPrompt({"temp-v", "temp v", "тэмп в", "темп в"})
	if tempPrompt and tempPart then
		MicroTPOpenPrompt(tempPrompt, tempPart)
		return
	end
	
	local chestPrompt, chestPart = GetNearestPrompt({"box", "chest", "crate", "loot", "item"})
	if chestPrompt and chestPart then
		local chestPos = chestPart.Position
		MicroTPOpenPrompt(chestPrompt, chestPart)
		
		local startTime = tick()
		while tick() - startTime < 1.5 do
			for _, obj in pairs(workspace:GetDescendants()) do
				if obj:IsA("Model") and obj.PrimaryPart then
					local dist = (obj.PrimaryPart.Position - chestPos).Magnitude
					if dist < 15 then
						local n = obj.Name:lower()
						if n:find("temp") or n:find("тэмп") or n:find("темп") then
							local p = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
							if p then
								MicroTPOpenPrompt(p, obj.PrimaryPart)
								return
							end
						end
					end
				end
			end
			task.wait(0.1)
		end
	end
end

local function OneShotPickupItem()
	local itemPrompt, itemPart = GetNearestPrompt(nil, true)
	if itemPrompt and itemPart then
		MicroTPOpenPrompt(itemPrompt, itemPart)
	end
end


-- ==========================================
-- ЛОГИКА ESP
-- ==========================================
local Visuals = {}

local function ClearVisualsByCat(cat)
	for obj, data in pairs(Visuals) do
		if data.Cat == cat then
			pcall(function() data.HL:Destroy(); data.BB:Destroy() end)
			Visuals[obj] = nil
		end
	end
end

task.spawn(function()
	while task.wait(3) do
		for obj, data in pairs(Visuals) do
			if not obj or not obj.Parent or not obj.PrimaryPart then
				pcall(function() data.HL:Destroy(); data.BB:Destroy() end)
				Visuals[obj] = nil
			end
		end

		if not Settings.ChestESPActive and not Settings.VillainESPActive then continue end

		for _, obj in pairs(workspace:GetDescendants()) do
			if obj:IsA("Model") and obj.PrimaryPart and not Visuals[obj] then
				local n = obj.Name:lower()
				local cat = nil
				
				if Settings.ChestESPActive and (n:find("box") or n:find("chest") or n:find("crate") or n:find("loot") or n:find("item")) then
					cat = "Chest"
				elseif Settings.VillainESPActive and IsVillain(obj) then
					cat = "Villain"
				end
				
				if cat then
					local hl = Instance.new("Highlight")
					local bb = Instance.new("BillboardGui")
					local tl = Instance.new("TextLabel")
					
					if cat == "Chest" then
						hl.FillColor = Color3.fromRGB(255, 200, 0)
						tl.TextColor3 = Color3.fromRGB(255,200,0)
					else
						hl.FillColor = Color3.fromRGB(220, 20, 60)
						tl.TextColor3 = Color3.fromRGB(220, 20, 60)
					end
					
					hl.FillTransparency = 0.5
					hl.OutlineColor = Color3.new(1,1,1)
					hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.Parent = obj
					
					bb.Size = UDim2.new(0,200,0,50); bb.AlwaysOnTop = true; bb.Parent = obj.PrimaryPart
					tl.Size = UDim2.new(1,0,1,0); tl.BackgroundTransparency=1; tl.TextStrokeTransparency=0; tl.Font=Enum.Font.GothamBold; tl.TextSize=14; tl.Parent=bb
					
					Visuals[obj] = {HL=hl, BB=bb, TL=tl, Part=obj.PrimaryPart, Cat=cat}
				end
			end
		end
	end
end)

local oldChestState = Settings.ChestESPActive
local oldVillainState = Settings.VillainESPActive
task.spawn(function()
	while task.wait(0.5) do
		if oldChestState and not Settings.ChestESPActive then
			ClearVisualsByCat("Chest")
			oldChestState = false
		elseif not oldChestState and Settings.ChestESPActive then
			oldChestState = true
		end
		
		if oldVillainState and not Settings.VillainESPActive then
			ClearVisualsByCat("Villain")
			oldVillainState = false
		elseif not oldVillainState and Settings.VillainESPActive then
			oldVillainState = true
		end
	end
end)

RunService.RenderStepped:Connect(function()
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	
	-- Логика ESP и ХП
	local closestVillain = nil
	local closestDistV = math.huge
	
	for obj, data in pairs(Visuals) do
		if data.Part and data.Part.Parent then
			local dist = math.floor((data.Part.Position - root.Position).Magnitude)
			local prefix = data.Cat == "Chest" and "📦 CHEST" or "🔪 VILLAIN"
			local hpStr = ""
			
			if data.Cat == "Villain" then
				local hum = obj:FindFirstChildOfClass("Humanoid")
				if hum then
					hpStr = string.format(" [%d/%d HP]", math.floor(hum.Health), math.floor(hum.MaxHealth))
					if hum.Health > 0 and dist < closestDistV then
						closestDistV = dist
						closestVillain = obj
					end
				end
			end
			
			data.TL.Text = prefix .. " [" .. dist .. "m]" .. hpStr
		end
	end
	
	-- Обновление экранного HUD злодея
	if Settings.VillainESPActive and closestVillain then
		local hum = closestVillain:FindFirstChildOfClass("Humanoid")
		if hum then
			VillainHUD.Visible = true
			local hpRatio = hum.Health / hum.MaxHealth
			HudFillBar.Size = UDim2.new(math.clamp(hpRatio, 0, 1), 0, 1, 0)
			HudHpTxt.Text = string.format("%d / %d", math.floor(hum.Health), math.floor(hum.MaxHealth))
			
			local plr = Players:GetPlayerFromCharacter(closestVillain)
			if plr then
				HudTitle.Text = "VILLAIN: " .. plr.Name
			else
				HudTitle.Text = "VILLAIN DETECTED"
			end
		else
			VillainHUD.Visible = false
		end
	else
		VillainHUD.Visible = false
	end
end)


-- ==========================================
-- ЛОГИКА AIMLOCK
-- ==========================================
local AimLockHolding = false

local function GetClosestVillainForAim()
	local char = Player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return nil end

	local closestVillain = nil
	local closestDist = math.huge

	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("Model") and obj.PrimaryPart then
			if IsVillain(obj) then
				local hum = obj:FindFirstChildOfClass("Humanoid")
				if hum and hum.Health > 0 then
					local dist = (obj.PrimaryPart.Position - root.Position).Magnitude
					if dist < closestDist then
						closestDist = dist
						closestVillain = obj
					end
				end
			end
		end
	end
	return closestVillain
end

RunService.RenderStepped:Connect(function()
	if not AimLockHolding then return end

	local target = GetClosestVillainForAim()
	if target then
		local targetPart = target:FindFirstChild("Head") or target:FindFirstChild("HumanoidRootPart")
		local cam = workspace.CurrentCamera
		local char = Player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")

		if targetPart and cam and root then
			if (targetPart.Position - root.Position).Magnitude < 5000 then
				cam.CFrame = CFrame.new(cam.CFrame.Position, targetPart.Position)
			end
		end
	end
end)


-- ==========================================
-- ОБРАБОТКА БИНДОВ И МЕНЮ
-- ==========================================
UserInputService.InputBegan:Connect(function(input, gpe)
	-- Блокируем срабатывание биндов ЛКМ и ПКМ если кликаем по интерфейсу (чтобы меню не ломалось)
	if gpe and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2) then return end
	
	local keyName = GetInputName(input)
	if not keyName then return end

	if keyName == Settings.MenuKey then
		MainFrame.Visible = not MainFrame.Visible
		if MainFrame.Visible and isMinimized then
			isMinimized = false
			TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = normalSize}):Play()
		end
	end
	
	if keyName == Settings.ChestBind then
		task.spawn(OneShotFarmChest)
	elseif keyName == Settings.TempVBind then
		task.spawn(OneShotGetTempV)
	elseif keyName == Settings.ItemPickupBind then
		task.spawn(OneShotPickupItem)
	elseif keyName == Settings.AimLockBind then
		AimLockHolding = true
	end
end)

UserInputService.InputEnded:Connect(function(input, gpe)
	local keyName = GetInputName(input)
	if not keyName then return end

	if keyName == Settings.AimLockBind then
		AimLockHolding = false
	end
end)

-- ПЕРЕТАСКИВАНИЕ ОКНА
local draggingWin = false
local winStart, inpStart

TopBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local mousePos = UserInputService:GetMouseLocation()
		local relPos = mousePos - WinBtns.AbsolutePosition
		if relPos.X >= 0 and relPos.X <= WinBtns.AbsoluteSize.X and relPos.Y >= 0 and relPos.Y <= WinBtns.AbsoluteSize.Y then
			return
		end
		
		draggingWin = true
		winStart = MainFrame.Position
		inpStart = input.Position
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then draggingWin = false end end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if draggingWin and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - inpStart
		MainFrame.Position = UDim2.new(winStart.X.Scale, winStart.X.Offset + delta.X, winStart.Y.Scale, winStart.Y.Offset + delta.Y)
	end
end)

print("Nova Hub загружена. Фикс системы биндов: ЛКМ, ПКМ, СКМ и боковые кнопки теперь работают.")
