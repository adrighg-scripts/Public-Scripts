-- ============================================================
--  ADRIGHG HUB • PUBLIC SCRIPT LOADER v3.0
--  Toggle UI: RightControl / RightShift | Drag anywhere on header
-- ============================================================
if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local MarketplaceService = game:GetService("MarketplaceService")

local Player = Players.LocalPlayer
local getgenvSafe = (type(getgenv) == "function" and getgenv()) or _G

if type(getgenvSafe._AdrighgLoaderCleanup) == "function" then
	pcall(getgenvSafe._AdrighgLoaderCleanup)
end

local IS_PRIVATE_REPO = false
local MEIN_TOKEN = "" -- Optional: GitHub Personal Access Token here OR paste via the 🔑 Token button in UI
local TOKEN_FILE = "adrighg_private_token.txt"

local function loadSavedToken()
	if MEIN_TOKEN ~= "" then return MEIN_TOKEN end
	if type(isfile) == "function" and type(readfile) == "function" then
		local ok, exists = pcall(isfile, TOKEN_FILE)
		if ok and exists then
			local ok2, val = pcall(readfile, TOKEN_FILE)
			if ok2 and type(val) == "string" then
				return (val:gsub("%s+", ""))
			end
		end
	end
	return ""
end

local function saveToken(tok)
	tok = tostring(tok or ""):gsub("%s+", "")
	MEIN_TOKEN = tok
	if type(writefile) == "function" then
		pcall(writefile, TOKEN_FILE, tok)
	end
	return tok
end

MEIN_TOKEN = loadSavedToken()

local SCRIPTS = {
	{
		name = "Snipe For Animals",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Snipe%20For%20Animals.lua",
		description = "Autonomous Smart AI, Auto-Tutorial, Free Mouse, Ultra-AFK White Screen & Auto Farm",
		category = "Featured",
		tag = "SNIPE ANIMALS",
		featured = true,
		isPrivate = false,
		gameIds = {10776692342},
		placeIds = {134649509355224},
	},
	{
		name = "KILLSTREAK & DEAGLE DUELS",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Killstreak%20-%20Deagle%20Duels.lua",
		description = "OP Combat, Aimbot, ESP & Auto-Play for KILLSTREAK and DEAGLE DUELS",
		category = "Featured",
		tag = "FPS DUELS",
		featured = true,
		isPrivate = false,
		gameIds = {10112019404,10514330086},
		placeIds = {90184287580174,93377485784638,118419815459168},
	},
	{
		name = "SNIPER BHOP",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Sniper%20Bhop.lua",
		description = "OP Aimbot, ESP, Slide/BHop Movement & Combat Hub for SNIPER BHOP",
		category = "Featured",
		tag = "BHOP",
		featured = true,
		isPrivate = false,
		gameIds = {6828750170},
		placeIds = {132574656992851,129514141646746},
	},
	{
		name = "RUSH",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Rush.lua",
		description = "Dedicated RUSH OP Hub with Auto Features, Movement & Combat Mods",
		category = "Featured",
		tag = "RUSH",
		featured = true,
		isPrivate = false,
		gameIds = {9938400315},
		placeIds = {89677538378128},
	},
	{
		name = "Sniper Arena",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Sniper%20Arena.lua",
		description = "OP Aimbot, Trigger/Auto-Snipe & ESP for Sniper Arena",
		category = "Featured",
		tag = "SNIPER",
		featured = true,
		isPrivate = false,
		gameIds = {9534705677},
		placeIds = {122446657157717,126042865144779},
	},
	{
		name = "Case Simulator RNG",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Case%20Simulator%20RNG.lua",
		description = "OP Auto Case, Upgrade & Gambling Hub for Case Simulator RNG",
		category = "Featured",
		tag = "CASE RNG",
		featured = true,
		isPrivate = false,
		gameIds = {8829204428},
		placeIds = {125906853713277},
	},
	{
		name = "Flying Tesla Roadster",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Flying%20Tesla%20Roadster.lua",
		description = "Infinite Gas, Flight, Hover & Speed Multiplier Hub for Flying Tesla Roadster [RShift]",
		category = "Featured",
		tag = "ROADSTER",
		featured = true,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Pet Simulator 99 (Zab Hub)",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/zabhub.xyz/Exec",
		description = "Zab Hub PS99 Script",
		category = "Games",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Murder Duels",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Murder%20Duells.lua",
		description = "Obfuscated Murder Duels Script",
		category = "Games",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Knockout (Patched)",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Knockout.lua",
		description = "Knockout Auto Win Script",
		category = "Games",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Slap Battles",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Slap%20Battles.lua",
		description = "Slap Battles Helper Script",
		category = "Games",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Teleport Manager",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Teleport%20%20Manager.lua",
		description = "Teleport to players & coordinates utility",
		category = "Universal",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Coordinate Tool",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Coordinate.lua",
		description = "Display & copy current coordinates",
		category = "Universal",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Delete Parts",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Delete%20Parts.lua",
		description = "Click to delete & restore parts",
		category = "Universal",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	},
	{
		name = "Game ID Teller",
		url = "https://raw.githubusercontent.com/adrighg-scripts/Public-Scripts/refs/heads/main/Game%20Id%20Teller.lua",
		description = "Display current Game & Place IDs",
		category = "Universal",
		tag = "PUBLIC",
		featured = false,
		isPrivate = false,
		gameIds = {},
		placeIds = {},
	}
}

-- ============================================================
--  GAME DETECTION
-- ============================================================
local currentGameId = game.GameId
local currentPlaceId = game.PlaceId
local currentGameName = "Place " .. tostring(currentPlaceId)
task.spawn(function()
	local ok, info = pcall(function()
		return MarketplaceService:GetProductInfo(currentPlaceId)
	end)
	if ok and info and info.Name then
		currentGameName = info.Name
	end
end)

local function matchesCurrentGame(entry)
	if entry.gameIds then
		for _, id in ipairs(entry.gameIds) do
			if id == currentGameId then return true end
		end
	end
	if entry.placeIds then
		for _, id in ipairs(entry.placeIds) do
			if id == currentPlaceId then return true end
		end
	end
	return false
end

-- Sort: Matching current game first, then Featured, preserving original order
for idx, s in ipairs(SCRIPTS) do
	s._idx = idx
	s._isMatch = matchesCurrentGame(s)
end
table.sort(SCRIPTS, function(a, b)
	if a._isMatch ~= b._isMatch then return a._isMatch end
	if (a.featured == true) ~= (b.featured == true) then return a.featured == true end
	return a._idx < b._idx
end)

-- ============================================================
--  THEME PALETTE (Obsidian Glass + Electric Indigo/Cyan)
-- ============================================================
local THEME = {
	Bg = Color3.fromRGB(13, 15, 23),
	Surface = Color3.fromRGB(20, 23, 35),
	Card = Color3.fromRGB(24, 28, 42),
	CardHover = Color3.fromRGB(32, 37, 56),
	CardMatch = Color3.fromRGB(20, 38, 36),
	Accent = IS_PRIVATE_REPO and Color3.fromRGB(168, 85, 247) or Color3.fromRGB(56, 189, 248),
	Accent2 = IS_PRIVATE_REPO and Color3.fromRGB(236, 72, 153) or Color3.fromRGB(99, 102, 241),
	Success = Color3.fromRGB(34, 197, 94),
	Danger = Color3.fromRGB(239, 68, 68),
	Text = Color3.fromRGB(244, 246, 255),
	Muted = Color3.fromRGB(148, 156, 184),
	Border = Color3.fromRGB(48, 54, 82),
}

local function addCorner(inst, px)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, px or 10)
	c.Parent = inst
	return c
end

local function addStroke(inst, col, thick, trans)
	local s = Instance.new("UIStroke")
	s.Color = col or THEME.Border
	s.Thickness = thick or 1.2
	s.Transparency = trans or 0
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = inst
	return s
end

local function tween(inst, t, props, style, dir)
	local tw = TweenService:Create(inst, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

-- ============================================================
--  ROOT GUI SETUP
-- ============================================================
local connections = {}
local function track(conn)
	table.insert(connections, conn)
	return conn
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdrighgHubLoader"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder = 999

local parented = false
pcall(function()
	if type(gethui) == "function" then
		screenGui.Parent = gethui()
		parented = (screenGui.Parent ~= nil)
	end
end)
if not parented then
	pcall(function()
		screenGui.Parent = game:GetService("CoreGui")
		parented = (screenGui.Parent ~= nil)
	end)
end
if not parented then
	screenGui.Parent = Player:WaitForChild("PlayerGui")
end

local MAIN_W, MAIN_H = 580, 460
local PILL_W, PILL_H = 246, 42

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Position = UDim2.fromScale(0.5, 0.5)
mainFrame.Size = UDim2.fromOffset(MAIN_W, MAIN_H)
mainFrame.BackgroundColor3 = THEME.Bg
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui
addCorner(mainFrame, 16)

local mainStroke = addStroke(mainFrame, Color3.new(1, 1, 1), 1.8, 0.15)
local borderGrad = Instance.new("UIGradient")
borderGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, THEME.Accent),
	ColorSequenceKeypoint.new(0.5, THEME.Accent2),
	ColorSequenceKeypoint.new(1, THEME.Accent),
})
borderGrad.Parent = mainStroke

local uiScale = Instance.new("UIScale")
uiScale.Scale = 0.84
uiScale.Parent = mainFrame

local function updateResponsiveScale()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	local fit = math.min((vp.X - 32) / MAIN_W, (vp.Y - 32) / MAIN_H, 1)
	if mainFrame.Visible then
		uiScale.Scale = math.clamp(fit, 0.62, 1)
	end
end

-- Subtle animated border rotation
local gradSpinConn = track(RunService.RenderStepped:Connect(function(dt)
	if borderGrad.Parent then
		borderGrad.Rotation = (borderGrad.Rotation + dt * 36) % 360
	end
end))

-- Soft radial top glow
local topGlow = Instance.new("Frame")
topGlow.Size = UDim2.new(1, 0, 0, 140)
topGlow.BackgroundColor3 = Color3.new(1, 1, 1)
topGlow.BackgroundTransparency = 0.90
topGlow.BorderSizePixel = 0
topGlow.ZIndex = 1
topGlow.Parent = mainFrame
local glowGrad = Instance.new("UIGradient")
glowGrad.Rotation = 90
glowGrad.Color = ColorSequence.new(THEME.Accent, THEME.Bg)
glowGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.35),
	NumberSequenceKeypoint.new(1, 1),
})
glowGrad.Parent = topGlow

-- ============================================================
--  HEADER BAR
-- ============================================================
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 56)
header.BackgroundColor3 = THEME.Surface
header.BackgroundTransparency = 0.25
header.BorderSizePixel = 0
header.ZIndex = 3
header.Parent = mainFrame

local headerLine = Instance.new("Frame")
headerLine.Size = UDim2.new(1, 0, 0, 1)
headerLine.Position = UDim2.new(0, 0, 1, -1)
headerLine.BackgroundColor3 = THEME.Border
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 4
headerLine.Parent = header

local logoBox = Instance.new("Frame")
logoBox.Size = UDim2.fromOffset(34, 34)
logoBox.Position = UDim2.new(0, 14, 0.5, -17)
logoBox.BackgroundColor3 = Color3.new(1, 1, 1)
logoBox.BorderSizePixel = 0
logoBox.ZIndex = 4
logoBox.Parent = header
addCorner(logoBox, 10)
local logoGrad = Instance.new("UIGradient")
logoGrad.Rotation = 135
logoGrad.Color = ColorSequence.new(THEME.Accent, THEME.Accent2)
logoGrad.Parent = logoBox
local logoLbl = Instance.new("TextLabel")
logoLbl.Size = UDim2.fromScale(1, 1)
logoLbl.BackgroundTransparency = 1
logoLbl.Text = "A"
logoLbl.Font = Enum.Font.GothamBlack
logoLbl.TextSize = 18
logoLbl.TextColor3 = Color3.new(1, 1, 1)
logoLbl.ZIndex = 5
logoLbl.Parent = logoBox

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(0, 145, 0, 22)
titleLbl.Position = UDim2.new(0, 58, 0, 8)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "ADRIGHG HUB"
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.TextSize = 16
titleLbl.TextColor3 = THEME.Text
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex = 4
titleLbl.Parent = header

local editionBadge = Instance.new("TextLabel")
editionBadge.Size = UDim2.new(0, 108, 0, 16)
editionBadge.Position = UDim2.new(0, 58, 0, 31)
editionBadge.BackgroundColor3 = THEME.Accent
editionBadge.BackgroundTransparency = 0.82
editionBadge.Text = IS_PRIVATE_REPO and "PRIVATE VAULT v3" or "PUBLIC HUB v3"
editionBadge.Font = Enum.Font.GothamBold
editionBadge.TextSize = 10
editionBadge.TextColor3 = THEME.Accent
editionBadge.ZIndex = 4
editionBadge.Parent = header
addCorner(editionBadge, 5)
addStroke(editionBadge, THEME.Accent, 1, 0.45)

local gamePill = Instance.new("TextButton")
gamePill.Name = "GamePill"
gamePill.Size = UDim2.new(0, 185, 0, 28)
gamePill.Position = UDim2.new(0, 182, 0.5, -14)
gamePill.BackgroundColor3 = THEME.Card
gamePill.Text = "🎮 GameId: " .. tostring(currentGameId)
gamePill.Font = Enum.Font.GothamSemibold
gamePill.TextSize = 11
gamePill.TextColor3 = THEME.Muted
gamePill.AutoButtonColor = false
gamePill.ZIndex = 4
gamePill.Parent = header
addCorner(gamePill, 8)
addStroke(gamePill, THEME.Border, 1, 0.2)

local rightControls = Instance.new("Frame")
rightControls.Size = UDim2.new(0, IS_PRIVATE_REPO and 158 or 78, 0, 32)
rightControls.Position = UDim2.new(1, IS_PRIVATE_REPO and -170 or -90, 0.5, -16)
rightControls.BackgroundTransparency = 1
rightControls.ZIndex = 4
rightControls.Parent = header

local function makeHeaderBtn(text, pos, size, bgCol, textCol)
	local b = Instance.new("TextButton")
	b.Size = size
	b.Position = pos
	b.BackgroundColor3 = bgCol
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	b.TextColor3 = textCol or THEME.Text
	b.AutoButtonColor = false
	b.ZIndex = 5
	b.Parent = rightControls
	addCorner(b, 8)
	addStroke(b, THEME.Border, 1, 0.3)
	b.MouseEnter:Connect(function()
		tween(b, 0.16, { BackgroundTransparency = 0, Size = size + UDim2.fromOffset(2, 2), Position = pos - UDim2.fromOffset(1, 1) })
	end)
	b.MouseLeave:Connect(function()
		tween(b, 0.16, { Size = size, Position = pos })
	end)
	return b
end

local tokenBtn
if IS_PRIVATE_REPO then
	tokenBtn = makeHeaderBtn(MEIN_TOKEN ~= "" and "🔑 Token ✓" or "🔑 Token", UDim2.fromOffset(0, 2), UDim2.fromOffset(74, 28), Color3.fromRGB(36, 30, 56), THEME.Accent)
end

local minBtn = makeHeaderBtn("−", UDim2.fromOffset(IS_PRIVATE_REPO and 82 or 0, 2), UDim2.fromOffset(32, 28), THEME.Card)
local closeBtn = makeHeaderBtn("✕", UDim2.fromOffset(IS_PRIVATE_REPO and 120 or 38, 2), UDim2.fromOffset(32, 28), Color3.fromRGB(165, 38, 52), Color3.new(1, 1, 1))

-- ============================================================
--  BODY: SEARCH + CATEGORY TABS + SCRIPT LIST
-- ============================================================
local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, 0, 1, -56)
body.Position = UDim2.fromOffset(0, 56)
body.BackgroundTransparency = 1
body.ZIndex = 2
body.Parent = mainFrame

local searchWrap = Instance.new("Frame")
searchWrap.Size = UDim2.new(1, -28, 0, 38)
searchWrap.Position = UDim2.fromOffset(14, 12)
searchWrap.BackgroundColor3 = THEME.Surface
searchWrap.BorderSizePixel = 0
searchWrap.ZIndex = 3
searchWrap.Parent = body
addCorner(searchWrap, 10)
local searchStroke = addStroke(searchWrap, THEME.Border, 1.2, 0.25)

local searchIcon = Instance.new("TextLabel")
searchIcon.Size = UDim2.new(0, 36, 1, 0)
searchIcon.BackgroundTransparency = 1
searchIcon.Text = "🔍"
searchIcon.TextSize = 14
searchIcon.Font = Enum.Font.GothamBold
searchIcon.TextColor3 = THEME.Muted
searchIcon.ZIndex = 4
searchIcon.Parent = searchWrap

local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -96, 1, 0)
searchBox.Position = UDim2.fromOffset(34, 0)
searchBox.BackgroundTransparency = 1
searchBox.PlaceholderText = "Search scripts, games, or features..."
searchBox.PlaceholderColor3 = THEME.Muted
searchBox.Text = ""
searchBox.Font = Enum.Font.GothamSemibold
searchBox.TextSize = 13
searchBox.TextColor3 = THEME.Text
searchBox.TextXAlignment = Enum.TextXAlignment.Left
searchBox.ClearTextOnFocus = false
searchBox.ZIndex = 4
searchBox.Parent = searchWrap

local countLbl = Instance.new("TextLabel")
countLbl.Size = UDim2.new(0, 62, 1, 0)
countLbl.Position = UDim2.new(1, -68, 0, 0)
countLbl.BackgroundTransparency = 1
countLbl.Text = #SCRIPTS .. " total"
countLbl.Font = Enum.Font.GothamBold
countLbl.TextSize = 11
countLbl.TextColor3 = THEME.Muted
countLbl.TextXAlignment = Enum.TextXAlignment.Right
countLbl.ZIndex = 4
countLbl.Parent = searchWrap

searchBox.Focused:Connect(function()
	tween(searchStroke, 0.2, { Color = THEME.Accent, Transparency = 0 })
end)
searchBox.FocusLost:Connect(function()
	tween(searchStroke, 0.2, { Color = THEME.Border, Transparency = 0.25 })
end)

-- Category Tabs
local tabsBar = Instance.new("Frame")
tabsBar.Size = UDim2.new(1, -28, 0, 30)
tabsBar.Position = UDim2.fromOffset(14, 58)
tabsBar.BackgroundTransparency = 1
tabsBar.ZIndex = 3
tabsBar.Parent = body
local tabsLayout = Instance.new("UIListLayout")
tabsLayout.FillDirection = Enum.FillDirection.Horizontal
tabsLayout.Padding = UDim.new(0, 8)
tabsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
tabsLayout.Parent = tabsBar

local activeCategory = "All"
local tabDefs = { "All", "This Game", "Featured", "Games", "Universal" }
local tabButtons = {}

-- Scrolling Script List
local listFrame = Instance.new("ScrollingFrame")
listFrame.Name = "ScriptList"
listFrame.Size = UDim2.new(1, -24, 1, -104)
listFrame.Position = UDim2.fromOffset(12, 94)
listFrame.BackgroundTransparency = 1
listFrame.BorderSizePixel = 0
listFrame.ScrollBarThickness = 4
listFrame.ScrollBarImageColor3 = THEME.Accent
listFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
listFrame.CanvasSize = UDim2.fromOffset(0, 0)
listFrame.ZIndex = 3
listFrame.Parent = body

local listPadding = Instance.new("UIPadding")
listPadding.PaddingLeft = UDim.new(0, 4)
listPadding.PaddingRight = UDim.new(0, 8)
listPadding.PaddingTop = UDim.new(0, 4)
listPadding.PaddingBottom = UDim.new(0, 12)
listPadding.Parent = listFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = listFrame

-- ============================================================
--  MINIMIZED FLOATING PILL
-- ============================================================
local pillBtn = Instance.new("TextButton")
pillBtn.Name = "MinimizedPill"
pillBtn.AnchorPoint = Vector2.new(0.5, 0)
pillBtn.Position = UDim2.new(0.5, 0, 0, 18)
pillBtn.Size = UDim2.fromOffset(PILL_W, PILL_H)
pillBtn.BackgroundColor3 = THEME.Bg
pillBtn.Text = ""
pillBtn.AutoButtonColor = false
pillBtn.Visible = false
pillBtn.ZIndex = 20
pillBtn.Parent = screenGui
addCorner(pillBtn, 999)
local pillStroke = addStroke(pillBtn, THEME.Accent, 1.6, 0.1)

local pillDot = Instance.new("Frame")
pillDot.Size = UDim2.fromOffset(10, 10)
pillDot.Position = UDim2.new(0, 16, 0.5, -5)
pillDot.BackgroundColor3 = THEME.Success
pillDot.BorderSizePixel = 0
pillDot.ZIndex = 21
pillDot.Parent = pillBtn
addCorner(pillDot, 999)

local pillText = Instance.new("TextLabel")
pillText.Size = UDim2.new(1, -40, 1, 0)
pillText.Position = UDim2.fromOffset(34, 0)
pillText.BackgroundTransparency = 1
pillText.Text = "ADRIGHG HUB  •  Click to Open"
pillText.Font = Enum.Font.GothamBold
pillText.TextSize = 12
pillText.TextColor3 = THEME.Text
pillText.TextXAlignment = Enum.TextXAlignment.Left
pillText.ZIndex = 21
pillText.Parent = pillBtn

-- ============================================================
--  TOAST NOTIFICATION SYSTEM (Non-Blocking Stack)
-- ============================================================
local toastHost = Instance.new("Frame")
toastHost.Size = UDim2.new(0, 290, 0, 220)
toastHost.Position = UDim2.new(1, -308, 1, -238)
toastHost.BackgroundTransparency = 1
toastHost.ZIndex = 50
toastHost.Parent = screenGui
local toastLayout = Instance.new("UIListLayout")
toastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
toastLayout.Padding = UDim.new(0, 8)
toastLayout.Parent = toastHost

local function showToast(msg, kind)
	task.spawn(function()
		local accent = (kind == "error" and THEME.Danger) or (kind == "success" and THEME.Success) or THEME.Accent
		local card = Instance.new("Frame")
		card.Size = UDim2.new(1, 0, 0, 48)
		card.BackgroundColor3 = THEME.Surface
		card.BackgroundTransparency = 1
		card.BorderSizePixel = 0
		card.ClipsDescendants = true
		card.ZIndex = 51
		card.Parent = toastHost
		addCorner(card, 10)
		local st = addStroke(card, accent, 1.3, 1)

		local bar = Instance.new("Frame")
		bar.Size = UDim2.new(0, 4, 1, -12)
		bar.Position = UDim2.fromOffset(6, 6)
		bar.BackgroundColor3 = accent
		bar.BorderSizePixel = 0
		bar.ZIndex = 52
		bar.Parent = card
		addCorner(bar, 99)

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, -24, 1, -8)
		lbl.Position = UDim2.fromOffset(18, 4)
		lbl.BackgroundTransparency = 1
		lbl.Text = tostring(msg)
		lbl.Font = Enum.Font.GothamSemibold
		lbl.TextSize = 12
		lbl.TextColor3 = THEME.Text
		lbl.TextWrapped = true
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextTransparency = 1
		lbl.ZIndex = 52
		lbl.Parent = card

		tween(card, 0.22, { BackgroundTransparency = 0.06 })
		tween(st, 0.22, { Transparency = 0.2 })
		tween(lbl, 0.22, { TextTransparency = 0 })

		task.wait(2.4)
		if card.Parent then
			tween(card, 0.24, { BackgroundTransparency = 1 })
			tween(st, 0.24, { Transparency = 1 })
			tween(lbl, 0.24, { TextTransparency = 1 })
			task.wait(0.25)
			if card.Parent then card:Destroy() end
		end
	end)
end

-- ============================================================
--  PRIVATE TOKEN MODAL (for Private-Scripts)
-- ============================================================
local openTokenModal
if IS_PRIVATE_REPO then
	local modalBg = Instance.new("Frame")
	modalBg.Size = UDim2.fromScale(1, 1)
	modalBg.BackgroundColor3 = Color3.new(0, 0, 0)
	modalBg.BackgroundTransparency = 0.45
	modalBg.Visible = false
	modalBg.ZIndex = 30
	modalBg.Parent = mainFrame

	local box = Instance.new("Frame")
	box.AnchorPoint = Vector2.new(0.5, 0.5)
	box.Position = UDim2.fromScale(0.5, 0.5)
	box.Size = UDim2.fromOffset(380, 175)
	box.BackgroundColor3 = THEME.Surface
	box.ZIndex = 31
	box.Parent = modalBg
	addCorner(box, 14)
	addStroke(box, THEME.Accent, 1.5, 0.1)

	local mTitle = Instance.new("TextLabel")
	mTitle.Size = UDim2.new(1, -28, 0, 26)
	mTitle.Position = UDim2.fromOffset(14, 12)
	mTitle.BackgroundTransparency = 1
	mTitle.Text = "🔑 GitHub Private Token"
	mTitle.Font = Enum.Font.GothamBold
	mTitle.TextSize = 15
	mTitle.TextColor3 = THEME.Text
	mTitle.TextXAlignment = Enum.TextXAlignment.Left
	mTitle.ZIndex = 32
	mTitle.Parent = box

	local mSub = Instance.new("TextLabel")
	mSub.Size = UDim2.new(1, -28, 0, 20)
	mSub.Position = UDim2.fromOffset(14, 36)
	mSub.BackgroundTransparency = 1
	mSub.Text = "Saved locally in workspace (" .. TOKEN_FILE .. ") for private raw fetch."
	mSub.Font = Enum.Font.Gotham
	mSub.TextSize = 11
	mSub.TextColor3 = THEME.Muted
	mSub.TextXAlignment = Enum.TextXAlignment.Left
	mSub.ZIndex = 32
	mSub.Parent = box

	local tInput = Instance.new("TextBox")
	tInput.Size = UDim2.new(1, -28, 0, 36)
	tInput.Position = UDim2.fromOffset(14, 66)
	tInput.BackgroundColor3 = THEME.Bg
	tInput.PlaceholderText = "ghp_... / github_pat_..."
	tInput.PlaceholderColor3 = THEME.Muted
	tInput.Text = MEIN_TOKEN
	tInput.Font = Enum.Font.Code
	tInput.TextSize = 12
	tInput.TextColor3 = THEME.Text
	tInput.ClearTextOnFocus = false
	tInput.ZIndex = 32
	tInput.Parent = box
	addCorner(tInput, 8)
	addStroke(tInput, THEME.Border, 1.2, 0.2)

	local saveBtn = Instance.new("TextButton")
	saveBtn.Size = UDim2.fromOffset(120, 32)
	saveBtn.Position = UDim2.new(1, -134, 1, -46)
	saveBtn.BackgroundColor3 = THEME.Accent
	saveBtn.Text = "Save Token"
	saveBtn.Font = Enum.Font.GothamBold
	saveBtn.TextSize = 12
	saveBtn.TextColor3 = Color3.new(1, 1, 1)
	saveBtn.ZIndex = 32
	saveBtn.Parent = box
	addCorner(saveBtn, 8)

	local cancelBtn = Instance.new("TextButton")
	cancelBtn.Size = UDim2.fromOffset(90, 32)
	cancelBtn.Position = UDim2.new(1, -234, 1, -46)
	cancelBtn.BackgroundColor3 = THEME.Card
	cancelBtn.Text = "Cancel"
	cancelBtn.Font = Enum.Font.GothamBold
	cancelBtn.TextSize = 12
	cancelBtn.TextColor3 = THEME.Muted
	cancelBtn.ZIndex = 32
	cancelBtn.Parent = box
	addCorner(cancelBtn, 8)

	openTokenModal = function()
		tInput.Text = MEIN_TOKEN
		modalBg.Visible = true
	end
	tokenBtn.MouseButton1Click:Connect(openTokenModal)
	cancelBtn.MouseButton1Click:Connect(function() modalBg.Visible = false end)
	saveBtn.MouseButton1Click:Connect(function()
		local saved = saveToken(tInput.Text)
		tokenBtn.Text = saved ~= "" and "🔑 Token ✓" or "🔑 Token"
		modalBg.Visible = false
		showToast(saved ~= "" and "Token saved for Private-Scripts!" or "Token cleared.", saved ~= "" and "success" or "info")
	end)
end

-- ============================================================
--  HTTP + EXECUTION + CLIPBOARD HELPERS
-- ============================================================
local function copyToClipboard(text)
	local fn = setclipboard or toclipboard or (syn and syn.write_clipboard) or clipboard
	if type(fn) == "function" then
		local ok = pcall(fn, text)
		if ok then
			showToast("Loadstring copied to clipboard!", "success")
			return true
		end
	end
	showToast("Clipboard API unavailable in this executor.", "error")
	return false
end

local function fetchUrl(entry)
	local url = entry.url
	if not url or url == "" then
		return false, "No URL configured"
	end

	if entry.isPrivate then
		local tok = (MEIN_TOKEN ~= "" and MEIN_TOKEN) or loadSavedToken()
		if tok == "" then
			if openTokenModal then openTokenModal() end
			return false, "Private GitHub token missing (click 🔑 Token)"
		end
		local reqFn = request or http_request or (syn and syn.request) or (http and http.request)
		if type(reqFn) == "function" then
			local ok, res = pcall(reqFn, {
				Url = url,
				Method = "GET",
				Headers = {
					["Authorization"] = "Bearer " .. tok,
					["Accept"] = "application/vnd.github.raw",
				},
			})
			if ok and type(res) == "table" and tonumber(res.StatusCode) == 200 and type(res.Body) == "string" and #res.Body > 0 then
				return true, res.Body
			end
		end
		-- Fallback URL auth for executors without request() headers
		local authUrl = url:gsub("^https://", "https://" .. tok .. "@")
		local ok2, body2 = pcall(function() return game:HttpGet(authUrl) end)
		if ok2 and type(body2) == "string" and #body2 > 0 then
			return true, body2
		end
		return false, "Private fetch failed (check token/repo access)"
	end

	local ok, body = pcall(function() return game:HttpGet(url) end)
	if ok and type(body) == "string" and #body > 0 then
		return true, body
	end
	return false, "HTTP download failed: " .. tostring(body)
end

local function buildCopyLoadstring(entry)
	return string.format('loadstring(game:HttpGet("%s"))()', entry.url)
end

-- ============================================================
--  CARD BUILDER & FILTER ENGINE
-- ============================================================
local cardRefs = {}

local function applyFilters()
	local q = searchBox.Text:lower()
	local shown = 0
	for _, item in ipairs(cardRefs) do
		local e = item.entry
		local catOk = (activeCategory == "All")
			or (activeCategory == "This Game" and e._isMatch)
			or (activeCategory == "Featured" and e.featured == true)
			or (activeCategory == e.category)
		local textOk = (q == "")
			or e.name:lower():find(q, 1, true)
			or e.description:lower():find(q, 1, true)
			or (e.tag and e.tag:lower():find(q, 1, true))
		local vis = catOk and textOk
		item.frame.Visible = vis
		if vis then shown += 1 end
	end
	countLbl.Text = string.format("%d / %d", shown, #cardRefs)
end

for _, tabName in ipairs(tabDefs) do
	local tb = Instance.new("TextButton")
	tb.Size = UDim2.new(0, 88, 0, 26)
	tb.BackgroundColor3 = (tabName == activeCategory) and THEME.Accent or THEME.Surface
	tb.Text = tabName
	tb.Font = Enum.Font.GothamBold
	tb.TextSize = 11
	tb.TextColor3 = (tabName == activeCategory) and Color3.new(1, 1, 1) or THEME.Muted
	tb.AutoButtonColor = false
	tb.ZIndex = 4
	tb.Parent = tabsBar
	addCorner(tb, 7)
	local st = addStroke(tb, THEME.Border, 1, (tabName == activeCategory) and 1 or 0.3)
	tabButtons[tabName] = { btn = tb, stroke = st }

	tb.MouseButton1Click:Connect(function()
		activeCategory = tabName
		for name, obj in pairs(tabButtons) do
			local active = (name == activeCategory)
			tween(obj.btn, 0.18, {
				BackgroundColor3 = active and THEME.Accent or THEME.Surface,
				TextColor3 = active and Color3.new(1, 1, 1) or THEME.Muted,
			})
			tween(obj.stroke, 0.18, { Transparency = active and 1 or 0.3 })
		end
		applyFilters()
	end)
end

local function createScriptCard(i, entry)
	local card = Instance.new("Frame")
	card.Name = "Card_" .. i
	card.LayoutOrder = i
	card.Size = UDim2.new(1, 0, 0, 68)
	card.BackgroundColor3 = entry._isMatch and THEME.CardMatch or THEME.Card
	card.BackgroundTransparency = 1
	card.BorderSizePixel = 0
	card.ZIndex = 4
	card.Parent = listFrame
	addCorner(card, 12)
	local cStroke = addStroke(card, entry._isMatch and THEME.Success or THEME.Border, 1.2, entry._isMatch and 0.25 or 0.35)

	-- Accent Icon Tile
	local iconTile = Instance.new("Frame")
	iconTile.Size = UDim2.fromOffset(42, 42)
	iconTile.Position = UDim2.new(0, 12, 0.5, -21)
	iconTile.BackgroundColor3 = entry._isMatch and THEME.Success or (entry.featured and THEME.Accent or THEME.Surface)
	iconTile.BackgroundTransparency = entry.featured and 0.15 or 0.1
	iconTile.BorderSizePixel = 0
	iconTile.ZIndex = 5
	iconTile.Parent = card
	addCorner(iconTile, 10)

	local iconGlyph = Instance.new("TextLabel")
	iconGlyph.Size = UDim2.fromScale(1, 1)
	iconGlyph.BackgroundTransparency = 1
	iconGlyph.Text = entry._isMatch and "★" or (entry.featured and "⚡" or "📜")
	iconGlyph.Font = Enum.Font.GothamBlack
	iconGlyph.TextSize = 18
	iconGlyph.TextColor3 = Color3.new(1, 1, 1)
	iconGlyph.ZIndex = 6
	iconGlyph.Parent = iconTile

	-- Title & Tag Row
	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(1, -220, 0, 22)
	nameLbl.Position = UDim2.fromOffset(64, 11)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = entry.name .. (entry._isMatch and "  •  THIS GAME" or "")
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.TextSize = 14
	nameLbl.TextColor3 = entry._isMatch and Color3.fromRGB(134, 239, 172) or THEME.Text
	nameLbl.TextXAlignment = Enum.TextXAlignment.Left
	nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
	nameLbl.ZIndex = 5
	nameLbl.Parent = card

	local descLbl = Instance.new("TextLabel")
	descLbl.Size = UDim2.new(1, -206, 0, 20)
	descLbl.Position = UDim2.fromOffset(64, 35)
	descLbl.BackgroundTransparency = 1
	descLbl.Text = entry.description or ""
	descLbl.Font = Enum.Font.Gotham
	descLbl.TextSize = 11
	descLbl.TextColor3 = THEME.Muted
	descLbl.TextXAlignment = Enum.TextXAlignment.Left
	descLbl.TextTruncate = Enum.TextTruncate.AtEnd
	descLbl.ZIndex = 5
	descLbl.Parent = card

	-- Action Buttons (RUN + COPY)
	local runBtn = Instance.new("TextButton")
	runBtn.Size = UDim2.fromOffset(68, 32)
	runBtn.Position = UDim2.new(1, -138, 0.5, -16)
	runBtn.BackgroundColor3 = entry._isMatch and THEME.Success or THEME.Accent
	runBtn.Text = "▶ RUN"
	runBtn.Font = Enum.Font.GothamBold
	runBtn.TextSize = 12
	runBtn.TextColor3 = Color3.new(1, 1, 1)
	runBtn.AutoButtonColor = false
	runBtn.ZIndex = 5
	runBtn.Parent = card
	addCorner(runBtn, 8)
	local runScale = Instance.new("UIScale", runBtn)

	local copyBtn = Instance.new("TextButton")
	copyBtn.Size = UDim2.fromOffset(56, 32)
	copyBtn.Position = UDim2.new(1, -64, 0.5, -16)
	copyBtn.BackgroundColor3 = THEME.Surface
	copyBtn.Text = "COPY"
	copyBtn.Font = Enum.Font.GothamBold
	copyBtn.TextSize = 11
	copyBtn.TextColor3 = THEME.Muted
	copyBtn.AutoButtonColor = false
	copyBtn.ZIndex = 5
	copyBtn.Parent = card
	addCorner(copyBtn, 8)
	addStroke(copyBtn, THEME.Border, 1, 0.25)
	local copyScale = Instance.new("UIScale", copyBtn)

	card.MouseEnter:Connect(function()
		tween(card, 0.16, { BackgroundColor3 = entry._isMatch and Color3.fromRGB(26, 48, 44) or THEME.CardHover })
		tween(cStroke, 0.16, { Color = entry._isMatch and THEME.Success or THEME.Accent, Transparency = 0.05 })
	end)
	card.MouseLeave:Connect(function()
		tween(card, 0.18, { BackgroundColor3 = entry._isMatch and THEME.CardMatch or THEME.Card })
		tween(cStroke, 0.18, { Color = entry._isMatch and THEME.Success or THEME.Border, Transparency = entry._isMatch and 0.25 or 0.35 })
	end)

	runBtn.MouseEnter:Connect(function() tween(runScale, 0.14, { Scale = 1.06 }, Enum.EasingStyle.Back) end)
	runBtn.MouseLeave:Connect(function() tween(runScale, 0.14, { Scale = 1.0 }) end)
	copyBtn.MouseEnter:Connect(function()
		tween(copyScale, 0.14, { Scale = 1.06 }, Enum.EasingStyle.Back)
		tween(copyBtn, 0.14, { TextColor3 = THEME.Text })
	end)
	copyBtn.MouseLeave:Connect(function()
		tween(copyScale, 0.14, { Scale = 1.0 })
		tween(copyBtn, 0.14, { TextColor3 = THEME.Muted })
	end)

	local busy = false
	runBtn.MouseButton1Click:Connect(function()
		if busy then return end
		busy = true
		tween(runScale, 0.08, { Scale = 0.94 })
		runBtn.Text = "..."
		showToast("Loading " .. entry.name .. "...", "info")
		task.spawn(function()
			local okFetch, codeOrErr = fetchUrl(entry)
			if not okFetch then
				runBtn.Text = "! ERR"
				tween(runBtn, 0.15, { BackgroundColor3 = THEME.Danger })
				showToast(entry.name .. ": " .. tostring(codeOrErr), "error")
				task.wait(1.4)
				tween(runBtn, 0.2, { BackgroundColor3 = entry._isMatch and THEME.Success or THEME.Accent })
				runBtn.Text = "▶ RUN"
				tween(runScale, 0.14, { Scale = 1.0 })
				busy = false
				return
			end
			local fn, compErr = loadstring(codeOrErr)
			if not fn then
				runBtn.Text = "! ERR"
				tween(runBtn, 0.15, { BackgroundColor3 = THEME.Danger })
				showToast("Syntax error in " .. entry.name .. ": " .. tostring(compErr):sub(1, 60), "error")
				task.wait(1.4)
				tween(runBtn, 0.2, { BackgroundColor3 = entry._isMatch and THEME.Success or THEME.Accent })
				runBtn.Text = "▶ RUN"
				tween(runScale, 0.14, { Scale = 1.0 })
				busy = false
				return
			end
			local okExec, runErr = pcall(fn)
			if okExec then
				runBtn.Text = "✓ RAN"
				tween(runBtn, 0.15, { BackgroundColor3 = THEME.Success })
				showToast(entry.name .. " executed!", "success")
			else
				runBtn.Text = "! ERR"
				tween(runBtn, 0.15, { BackgroundColor3 = THEME.Danger })
				showToast("Runtime error: " .. tostring(runErr):sub(1, 65), "error")
			end
			task.wait(1.4)
			if runBtn.Parent then
				tween(runBtn, 0.2, { BackgroundColor3 = entry._isMatch and THEME.Success or THEME.Accent })
				runBtn.Text = "▶ RUN"
				tween(runScale, 0.14, { Scale = 1.0 })
			end
			busy = false
		end)
	end)

	copyBtn.MouseButton1Click:Connect(function()
		copyToClipboard(buildCopyLoadstring(entry))
		task.spawn(function()
			copyBtn.Text = "✓ OK"
			tween(copyBtn, 0.15, { TextColor3 = THEME.Success })
			task.wait(1.1)
			if copyBtn.Parent then
				copyBtn.Text = "COPY"
				tween(copyBtn, 0.15, { TextColor3 = THEME.Muted })
			end
		end)
	end)

	-- Staggered fade-in
	task.delay(math.min(i * 0.022, 0.45), function()
		if card.Parent then
			tween(card, 0.25, { BackgroundTransparency = 0 })
		end
	end)

	table.insert(cardRefs, { frame = card, entry = entry })
end

-- ============================================================
--  SMOOTH DRAG, MINIMIZE PILL & CLOSE
-- ============================================================
local function enableDrag(handle, target)
	local dragging, dragStart, startPos = false, nil, nil
	track(handle.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = inp.Position
			startPos = target.Position
		end
	end))
	track(UserInputService.InputChanged:Connect(function(inp)
		if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			local d = inp.Position - dragStart
			target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end))
	track(UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
end
enableDrag(header, mainFrame)
enableDrag(pillBtn, pillBtn)

local isMinimized = false
local function setMinimized(state)
	isMinimized = state
	if state then
		tween(uiScale, 0.22, { Scale = 0.78 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		task.delay(0.18, function()
			if isMinimized and mainFrame.Parent then
				mainFrame.Visible = false
				pillBtn.Visible = true
				pillBtn.Size = UDim2.fromOffset(180, PILL_H)
				tween(pillBtn, 0.28, { Size = UDim2.fromOffset(PILL_W, PILL_H) }, Enum.EasingStyle.Back)
			end
		end)
	else
		pillBtn.Visible = false
		mainFrame.Visible = true
		uiScale.Scale = 0.82
		updateResponsiveScale()
		local targetS = uiScale.Scale
		uiScale.Scale = 0.82
		tween(uiScale, 0.30, { Scale = targetS }, Enum.EasingStyle.Back)
	end
end

minBtn.MouseButton1Click:Connect(function() setMinimized(true) end)
pillBtn.MouseButton1Click:Connect(function() setMinimized(false) end)

local function cleanupAll()
	for _, c in ipairs(connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(connections)
	if screenGui and screenGui.Parent then
		screenGui:Destroy()
	end
end
getgenvSafe._AdrighgLoaderCleanup = cleanupAll

closeBtn.MouseButton1Click:Connect(function()
	tween(uiScale, 0.2, { Scale = 0.80 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	task.wait(0.2)
	cleanupAll()
end)

track(UserInputService.InputBegan:Connect(function(inp, gp)
	if gp or UserInputService:GetFocusedTextBox() then return end
	if inp.KeyCode == Enum.KeyCode.RightControl or inp.KeyCode == Enum.KeyCode.RightShift then
		setMinimized(not isMinimized)
	end
end))

gamePill.MouseButton1Click:Connect(function()
	copyToClipboard(string.format("GameId: %s | PlaceId: %s (%s)", tostring(currentGameId), tostring(currentPlaceId), currentGameName))
end)

-- ============================================================
--  CINEMATIC INTRO ANIMATION -> POPULATE CARDS
-- ============================================================
local intro = Instance.new("Frame")
intro.Size = UDim2.fromScale(1, 1)
intro.BackgroundColor3 = THEME.Bg
intro.BorderSizePixel = 0
intro.ZIndex = 40
intro.Parent = mainFrame

local iTitle = Instance.new("TextLabel")
iTitle.Size = UDim2.new(1, 0, 0, 44)
iTitle.Position = UDim2.new(0, 0, 0.5, -36)
iTitle.BackgroundTransparency = 1
iTitle.Text = "ADRIGHG HUB"
iTitle.Font = Enum.Font.GothamBlack
iTitle.TextSize = 32
iTitle.TextColor3 = Color3.new(1, 1, 1)
iTitle.TextTransparency = 1
iTitle.ZIndex = 41
iTitle.Parent = intro

local iSub = Instance.new("TextLabel")
iSub.Size = UDim2.new(1, 0, 0, 22)
iSub.Position = UDim2.new(0, 0, 0.5, 6)
iSub.BackgroundTransparency = 1
iSub.Text = IS_PRIVATE_REPO and "Private Vault  •  Premium Loader v3.0" or "Public Scripts  •  Premium Loader v3.0"
iSub.Font = Enum.Font.GothamSemibold
iSub.TextSize = 13
iSub.TextColor3 = THEME.Accent
iSub.TextTransparency = 1
iSub.ZIndex = 41
iSub.Parent = intro

local barTrack = Instance.new("Frame")
barTrack.AnchorPoint = Vector2.new(0.5, 0)
barTrack.Position = UDim2.new(0.5, 0, 0.5, 42)
barTrack.Size = UDim2.fromOffset(260, 5)
barTrack.BackgroundColor3 = THEME.Surface
barTrack.BorderSizePixel = 0
barTrack.BackgroundTransparency = 1
barTrack.ZIndex = 41
barTrack.Parent = intro
addCorner(barTrack, 99)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.fromScale(0, 1)
barFill.BackgroundColor3 = Color3.new(1, 1, 1)
barFill.BorderSizePixel = 0
barFill.ZIndex = 42
barFill.Parent = barTrack
addCorner(barFill, 99)
local barGrad = Instance.new("UIGradient")
barGrad.Color = ColorSequence.new(THEME.Accent, THEME.Accent2)
barGrad.Parent = barFill

task.spawn(function()
	local cam = workspace.CurrentCamera
	local targetS = 1
	if cam then
		local vp = cam.ViewportSize
		targetS = math.clamp(math.min((vp.X - 32) / MAIN_W, (vp.Y - 32) / MAIN_H, 1), 0.62, 1)
	end
	tween(uiScale, 0.42, { Scale = targetS }, Enum.EasingStyle.Back)
	tween(iTitle, 0.35, { TextTransparency = 0, Position = UDim2.new(0, 0, 0.5, -44) })
	task.wait(0.12)
	tween(iSub, 0.35, { TextTransparency = 0 })
	tween(barTrack, 0.25, { BackgroundTransparency = 0 })
	tween(barFill, 0.65, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Quart)
	task.wait(0.72)

	tween(iTitle, 0.26, { TextTransparency = 1 })
	tween(iSub, 0.26, { TextTransparency = 1 })
	tween(barTrack, 0.26, { BackgroundTransparency = 1 })
	tween(barFill, 0.26, { BackgroundTransparency = 1 })
	tween(intro, 0.30, { BackgroundTransparency = 1 })
	task.wait(0.32)
	intro:Destroy()

	for idx, entry in ipairs(SCRIPTS) do
		createScriptCard(idx, entry)
	end
	applyFilters()

	searchBox:GetPropertyChangedSignal("Text"):Connect(applyFilters)

	local matchCount = 0
	for _, e in ipairs(SCRIPTS) do
		if e._isMatch then matchCount += 1 end
	end
	if matchCount > 0 then
		showToast(string.format("Detected %d script(s) for this game!", matchCount), "success")
	else
		showToast("Loaded " .. #SCRIPTS .. " scripts • Press RCtrl/RShift to toggle", "info")
	end
end)
