--70
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local ContentProvider = game:GetService("ContentProvider")

local LocalPlayer = Players.LocalPlayer
if not LPH_OBFUSCATED then
	LPH_JIT = function(...) return ... end
	LPH_JIT_MAX = function(...) return ... end
	LPH_NO_VIRTUALIZE = function(...) return ... end
	LPH_NO_UPVALUES = function(f) return f end
end

while not LocalPlayer do
	task.wait()
	LocalPlayer = Players.LocalPlayer
end

local GuiInset = 0
pcall(function()
	GuiInset = GuiService:GetGuiInset().Y
end)

if type(getgenv) == "function" then
	local env = getgenv()
	if env and env.ColumbaLibrary and env.ColumbaLibrary.Unload then
		pcall(env.ColumbaLibrary.Unload, env.ColumbaLibrary)
	end
end

local Library = {
	Version = "2.3.0",
	Name = "columba.cc",
	Folder = "columba.cc",
	ConfigFolder = "columba.cc/TheWildWest",
	UseLinoriaSaveFormat = true,
	GitHubThemeRepo = "https://raw.githubusercontent.com/lelo0002/allnightsssssssssss/main/themes.json",
	CloudApiUrl = "https://columba-panel.site",
	Flags = {},
	Options = {},
	Toggles = {},
	FlagObjects = {},
	IgnoreFlags = {},
	Friendlies = {},
	Priorities = {},
	Keybinds = {},
	Connections = {},
	ThemeRegistry = {},
	GradientRegistry = {},
	AccentLines = {},
	SectionCovers = {},
	FontTargets = {},
	AnimatedTitles = {},
	Windows = {},
	ActiveDropdowns = {},
	Notifications = {},
	CloudConfigs = {},
	_CloudAvatarCache = {},
	_CloudLoadedOnce = false,
	_Dependencies = {},
	_MutexGroups = {},
	_ActiveSliderLerps = {},
	_ActiveDrag = nil,
	_PendingDragShell = nil,
	_NotifFades = {},
	OnUnloadCallbacks = {},
	Registry = {},
	RegistryMap = {},
	Moderators = {},
	PlayerRelations = {},
	OnPlayerAction = nil,
	Unloaded = false,
	MenuOpen = true,
	Toggled = true,
	ShowCustomCursor = false,
	UIBlur = false,
	UIBlurIntensity = 12,
	GlowAmount = 0.32,
	NotifySide = "bottom",
	WatermarkText = "",
	AccentColor = Color3.fromHex("FF384C"),
	AccentColorDark = Color3.fromHex("A81C2B"),
	FontColor = Color3.fromHex("F7FBFF"),
	MainColor = Color3.fromHex("13202E"),
	OutlineColor = Color3.fromHex("2E4A66"),
	BackgroundColor = Color3.fromHex("080E16"),
	DisabledAccentColor = Color3.fromHex("3B5875"),
	DisabledOutlineColor = Color3.fromHex("2E4A66"),
	Font = Enum.Font.Code,
}

if type(getgenv) == "function" then
	local env = getgenv()
	if env then
		env.ColumbaLibrary = Library
	end
end

Library.ColorKeys = {
	"accent",
	"active text",
	"body text",
	"hover text",
	"separator",
	"outer border",
	"inner border",
	"container top",
	"container bottom",
	"child top",
	"child bottom",
	"tab top",
	"tab bottom",
	"active tab top",
	"active tab bottom",
	"shine",
}

Library.Presets = {
	["christmas"] = {
		["accent"] = Color3.fromHex("FF384C"),
		["active text"] = Color3.fromHex("F7FBFF"),
		["body text"] = Color3.fromHex("8EA9C4"),
		["hover text"] = Color3.fromHex("D8EBFC"),
		["separator"] = Color3.fromHex("3B5875"),
		["outer border"] = Color3.fromHex("05090F"),
		["inner border"] = Color3.fromHex("2E4A66"),
		["container top"] = Color3.fromHex("13202E"),
		["container bottom"] = Color3.fromHex("0B131D"),
		["child top"] = Color3.fromHex("0F1A26"),
		["child bottom"] = Color3.fromHex("080E16"),
		["tab top"] = Color3.fromHex("111C29"),
		["tab bottom"] = Color3.fromHex("091019"),
		["active tab top"] = Color3.fromHex("1E3248"),
		["active tab bottom"] = Color3.fromHex("121E2C"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["columba (default)"] = {
		["accent"] = Color3.fromHex("8b93a4"),
		["active text"] = Color3.fromHex("F2F2F2"),
		["body text"] = Color3.fromHex("8E8E8E"),
		["hover text"] = Color3.fromHex("CFCFCF"),
		["separator"] = Color3.fromHex("5E5E5E"),
		["outer border"] = Color3.fromHex("000000"),
		["inner border"] = Color3.fromHex("2B2B2B"),
		["container top"] = Color3.fromHex("202020"),
		["container bottom"] = Color3.fromHex("181818"),
		["child top"] = Color3.fromHex("181818"),
		["child bottom"] = Color3.fromHex("101010"),
		["tab top"] = Color3.fromHex("181818"),
		["tab bottom"] = Color3.fromHex("0E0E0E"),
		["active tab top"] = Color3.fromHex("2F2F2F"),
		["active tab bottom"] = Color3.fromHex("1E1E1E"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["alpine"] = {
		["accent"] = Color3.fromHex("EEA428"),
		["active text"] = Color3.fromHex("F2F2F2"),
		["body text"] = Color3.fromHex("8E8E8E"),
		["hover text"] = Color3.fromHex("CFCFCF"),
		["separator"] = Color3.fromHex("5E5E5E"),
		["outer border"] = Color3.fromHex("000000"),
		["inner border"] = Color3.fromHex("2B2B2B"),
		["container top"] = Color3.fromHex("202020"),
		["container bottom"] = Color3.fromHex("181818"),
		["child top"] = Color3.fromHex("181818"),
		["child bottom"] = Color3.fromHex("101010"),
		["tab top"] = Color3.fromHex("181818"),
		["tab bottom"] = Color3.fromHex("0E0E0E"),
		["active tab top"] = Color3.fromHex("2F2F2F"),
		["active tab bottom"] = Color3.fromHex("1E1E1E"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["dracula"] = {
		["accent"] = Color3.fromHex("9E86E0"),
		["active text"] = Color3.fromHex("F8F8F2"),
		["body text"] = Color3.fromHex("9497AD"),
		["hover text"] = Color3.fromHex("D2D4E8"),
		["separator"] = Color3.fromHex("6272A4"),
		["outer border"] = Color3.fromHex("000000"),
		["inner border"] = Color3.fromHex("3B394D"),
		["container top"] = Color3.fromHex("232230"),
		["container bottom"] = Color3.fromHex("1A1924"),
		["child top"] = Color3.fromHex("1E1D29"),
		["child bottom"] = Color3.fromHex("14131C"),
		["tab top"] = Color3.fromHex("22212E"),
		["tab bottom"] = Color3.fromHex("191823"),
		["active tab top"] = Color3.fromHex("2F2D40"),
		["active tab bottom"] = Color3.fromHex("181722"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["nord"] = {
		["accent"] = Color3.fromHex("88C0D0"),
		["active text"] = Color3.fromHex("ECEFF4"),
		["body text"] = Color3.fromHex("9BA6BA"),
		["hover text"] = Color3.fromHex("D8DEE9"),
		["separator"] = Color3.fromHex("63708A"),
		["outer border"] = Color3.fromHex("0B0E14"),
		["inner border"] = Color3.fromHex("3B4559"),
		["container top"] = Color3.fromHex("242A36"),
		["container bottom"] = Color3.fromHex("1B2029"),
		["child top"] = Color3.fromHex("1F242E"),
		["child bottom"] = Color3.fromHex("151921"),
		["tab top"] = Color3.fromHex("232934"),
		["tab bottom"] = Color3.fromHex("1A1F28"),
		["active tab top"] = Color3.fromHex("2E3645"),
		["active tab bottom"] = Color3.fromHex("1B202A"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["gruvbox"] = {
		["accent"] = Color3.fromHex("D79921"),
		["active text"] = Color3.fromHex("EBDBB2"),
		["body text"] = Color3.fromHex("A89984"),
		["hover text"] = Color3.fromHex("D5C4A1"),
		["separator"] = Color3.fromHex("665C54"),
		["outer border"] = Color3.fromHex("090909"),
		["inner border"] = Color3.fromHex("3C3836"),
		["container top"] = Color3.fromHex("262423"),
		["container bottom"] = Color3.fromHex("1C1B1A"),
		["child top"] = Color3.fromHex("211F1E"),
		["child bottom"] = Color3.fromHex("171615"),
		["tab top"] = Color3.fromHex("252322"),
		["tab bottom"] = Color3.fromHex("1B1A19"),
		["active tab top"] = Color3.fromHex("34302E"),
		["active tab bottom"] = Color3.fromHex("1D1C1B"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["tokyo night"] = {
		["accent"] = Color3.fromHex("7AA2F7"),
		["active text"] = Color3.fromHex("C0CAF5"),
		["body text"] = Color3.fromHex("828BB8"),
		["hover text"] = Color3.fromHex("A9B1D6"),
		["separator"] = Color3.fromHex("565F89"),
		["outer border"] = Color3.fromHex("08090D"),
		["inner border"] = Color3.fromHex("363B54"),
		["container top"] = Color3.fromHex("1E202E"),
		["container bottom"] = Color3.fromHex("161722"),
		["child top"] = Color3.fromHex("1A1B27"),
		["child bottom"] = Color3.fromHex("12131C"),
		["tab top"] = Color3.fromHex("1D1F2C"),
		["tab bottom"] = Color3.fromHex("151621"),
		["active tab top"] = Color3.fromHex("272A3C"),
		["active tab bottom"] = Color3.fromHex("161722"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["catppuccin mocha"] = {
		["accent"] = Color3.fromHex("CBA6F7"),
		["active text"] = Color3.fromHex("CDD6F4"),
		["body text"] = Color3.fromHex("9399B2"),
		["hover text"] = Color3.fromHex("BAC2DE"),
		["separator"] = Color3.fromHex("585B70"),
		["outer border"] = Color3.fromHex("0B0B11"),
		["inner border"] = Color3.fromHex("3B3C52"),
		["container top"] = Color3.fromHex("212133"),
		["container bottom"] = Color3.fromHex("181825"),
		["child top"] = Color3.fromHex("1D1D2C"),
		["child bottom"] = Color3.fromHex("14141F"),
		["tab top"] = Color3.fromHex("202030"),
		["tab bottom"] = Color3.fromHex("171724"),
		["active tab top"] = Color3.fromHex("2D2D44"),
		["active tab bottom"] = Color3.fromHex("181825"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
	["one dark"] = {
		["accent"] = Color3.fromHex("61AFEF"),
		["active text"] = Color3.fromHex("DCE0E8"),
		["body text"] = Color3.fromHex("8C94A2"),
		["hover text"] = Color3.fromHex("B9C0CE"),
		["separator"] = Color3.fromHex("545A66"),
		["outer border"] = Color3.fromHex("090B0E"),
		["inner border"] = Color3.fromHex("383E4A"),
		["container top"] = Color3.fromHex("21252C"),
		["container bottom"] = Color3.fromHex("181B20"),
		["child top"] = Color3.fromHex("1C2027"),
		["child bottom"] = Color3.fromHex("14161B"),
		["tab top"] = Color3.fromHex("20242B"),
		["tab bottom"] = Color3.fromHex("171A1F"),
		["active tab top"] = Color3.fromHex("2D323C"),
		["active tab bottom"] = Color3.fromHex("181B20"),
		["shine"] = Color3.fromHex("FFFFFF"),
	},
}

Library.PresetOrder = {
	"christmas",
	"columba (default)",
	"alpine",
	"dracula",
	"nord",
	"gruvbox",
	"tokyo night",
	"catppuccin mocha",
	"one dark",
}

do
	local white = Color3.new(1, 1, 1)
	local function Scale(c, k)
		return Color3.new(math.clamp(c.R * k, 0, 1), math.clamp(c.G * k, 0, 1), math.clamp(c.B * k, 0, 1))
	end
	local function BuildPreset(accentHex, baseHex)
		local a = Color3.fromHex(accentHex)
		local b = Color3.fromHex(baseHex)
		local function tint(w)
			return white:Lerp(a, w)
		end
		return {
			["accent"] = a,
			["active text"] = white:Lerp(a, 0.07),
			["body text"] = b:Lerp(tint(0.12), 0.55),
			["hover text"] = b:Lerp(tint(0.10), 0.80),
			["separator"] = b:Lerp(tint(0.20), 0.36),
			["outer border"] = Scale(b, 0.12),
			["inner border"] = Scale(b, 1.75):Lerp(a, 0.06),
			["container top"] = Scale(b, 1.25),
			["container bottom"] = b,
			["child top"] = b,
			["child bottom"] = Scale(b, 0.68),
			["tab top"] = b,
			["tab bottom"] = Scale(b, 0.60),
			["active tab top"] = Scale(b, 1.95):Lerp(a, 0.05),
			["active tab bottom"] = Scale(b, 1.30),
			["shine"] = white,
		}
	end
	local newThemes = {
	{ "midnight orchid", "a855f7", "15101f" },
	{ "crimson ember", "ef4444", "1c1112" },
	{ "deep ocean", "22d3ee", "0c1822" },
	{ "emerald night", "34d399", "0e1b16" },
	{ "rose quartz", "f472b6", "1f1419" },
	{ "solar flare", "fb923c", "1d1510" },
	{ "arctic glass", "a5d8ff", "131b22" },
	{ "amethyst haze", "c084fc", "1c1628" },
	{ "neon bloom", "ff2e97", "150d1c" },
	{ "cyber lime", "a3e635", "12170d" },
	{ "violet storm", "7c3aed", "16122a" },
	{ "sakura dusk", "ffb3c7", "221820" },
	{ "copper forge", "d9804a", "1e1712" },
	{ "mint frost", "7ee8c7", "111c1b" },
	{ "blood moon", "b91c1c", "160b0c" },
	{ "cobalt drift", "3b82f6", "0e1626" },
	{ "golden hour", "facc15", "1c180c" },
	{ "lavender fog", "b4a7f5", "1b1b27" },
	{ "toxic waste", "84ff3f", "0c150b" },
	{ "obsidian teal", "14b8a6", "0b1515" },
	{ "peach fizz", "ff9a76", "221613" },
	{ "royal navy", "5b8def", "0a1130" },
	{ "wine cellar", "c2185b", "1a0d15" },
	{ "moss garden", "8fbf5a", "151b10" },
	{ "twilight pulse", "6366f1", "14142e" },
	{ "graphite steel", "9aa5b1", "16181b" },
	{ "stone sand", "c9b79c", "1c1916" },
	{ "ghost white", "e5e7eb", "111111" },
	{ "void black", "ffffff", "080808" },
	{ "tangerine soda", "ff7a1a", "1a1208" },
	{ "glacier blue", "60c5ff", "0f1a24" },
	{ "ultraviolet", "9d4dff", "0f0a1f" },
	}
	for _, t in ipairs(newThemes) do
		Library.Presets[t[1]] = BuildPreset(t[2], t[3])
		table.insert(Library.PresetOrder, t[1])
	end
end

Library.Theme = {}
for k, v in pairs(Library.Presets["christmas"]) do
	Library.Theme[k] = v
end

Library.ThemeSettings = {
	CurrentPreset = "christmas",
	FontMode = "ProggyClean",
	Font = Enum.Font.RobotoMono,
	TextSize = 12,
	AccentShine = true,
	ShineSpeed = 0.9,
	ShineRate = 6, -- sweeps per minute
	FadeSpeed = 1.0,
	GlowEnabled = true,
	GlowAmount = 0.32,
	KeybindListVisible = true,
	ShowUntoggledKeybinds = true,
	ModListVisible = false,
	WavyWatermark = true,
	WaveSpeed = 3.2,
	WaveAmplitude = 3.5,
	SnowEffect = true,
	SantaHat = true,
	TitleGradient = true,
	TitleGradStyle = "flow",
	TitleGradSpeed = 1.2,
	TitleGradSpread = 1,
	TitleGradStrength = 1,
	TitleGradColorA = Color3.fromHex("FFFFFF"),
	TitleGradColorB = Color3.fromHex("FF384C"),
	RainbowAccent = false,
	RainbowSpeed = 0.2,
	MenuBlur = false,
	BlurSize = 12,
	BackdropDim = false,
	DimOpacity = 0.35,
	OpeningLogo = true,
	DeckVisible = true,
	NotifySide = "bottom",
	NotifyDuration = 4,
	MenuKey = Enum.KeyCode.RightShift,
	DeckKey = nil,
	CustomCursor = false,
	Tooltips = true,
	BgEnabled = true,
	BgSource = "",
	BgOpacity = 1,
	BgFit = "cover",
	BgZoom = 1,
	BgOffX = 0,
	BgOffY = 0,
	BgRotation = 0,
	BgTint = Color3.new(1, 1, 1),
	BgDarken = 0.1,
	BgPanelOpacity = 0.3,
	BgControlOpacity = 0.65,
	DpiScale = 1,
}

local MemoryFiles = {}

local function FsExists(path)
	if type(isfile) == "function" then
		local ok, res = pcall(isfile, path)
		if ok then
			return res
		end
	end
	return MemoryFiles[path] ~= nil
end

local function FsDirExists(path)
	if type(isfolder) == "function" then
		local ok, res = pcall(isfolder, path)
		if ok then
			return res
		end
	end
	return true
end

local function FsMakeDir(path)
	if type(makefolder) == "function" and not FsDirExists(path) then
		pcall(makefolder, path)
	end
end

local function FsRead(path)
	if type(readfile) == "function" then
		local ok, res = pcall(readfile, path)
		if ok and res ~= nil then
			return res
		end
	end
	return MemoryFiles[path]
end

local function FsWrite(path, content)
	MemoryFiles[path] = content
	if type(writefile) == "function" then
		pcall(writefile, path, content)
	end
end

local function FsDelete(path)
	MemoryFiles[path] = nil
	if type(delfile) == "function" then
		pcall(delfile, path)
	end
end

local function FsList(dir)
	local out = {}
	local seen = {}
	if type(listfiles) == "function" and FsDirExists(dir) then
		local ok, files = pcall(listfiles, dir)
		if ok and type(files) == "table" then
			for _, f in ipairs(files) do
				local normalized = tostring(f):gsub("\\", "/")
				local name = normalized:match("([^/]+)$") or normalized
				if not seen[name] then
					seen[name] = true
					table.insert(out, name)
				end
			end
		end
	end
	local prefix = dir:gsub("\\", "/") .. "/"
	for path in pairs(MemoryFiles) do
		local norm = path:gsub("\\", "/")
		if norm:sub(1, #prefix) == prefix then
			local name = norm:sub(#prefix + 1)
			if not name:find("/") and not seen[name] then
				seen[name] = true
				table.insert(out, name)
			end
		end
	end
	table.sort(out)
	return out
end

FsMakeDir(Library.Folder)
FsMakeDir(Library.Folder .. "/configs")
FsMakeDir(Library.Folder .. "/avatars")
FsMakeDir(Library.Folder .. "/themes")
FsMakeDir(Library.Folder .. "/fonts")
FsMakeDir(Library.ConfigFolder)
FsMakeDir(Library.ConfigFolder .. "/settings")

local ProggyCleanFont = nil
do
	local ttfPath = Library.Folder .. "/fonts/ProggyClean.ttf"
	local descPath = Library.Folder .. "/fonts/ProggyClean.font"
	local fontUrl = "https://github.com/networph-private874612748471/curly-octo-memory/raw/refs/heads/main/fs-tahoma-8px.ttf"
	local okAsset = false
	if type(getcustomasset) == "function" and type(writefile) == "function" then
		pcall(function()
			if not FsExists(ttfPath) then
				local raw = game:HttpGet(fontUrl)
				if type(raw) == "string" and #raw > 1000 then
					writefile(ttfPath, raw)
				end
			end
			if FsExists(ttfPath) then
				if FsExists(descPath) and type(delfile) == "function" then
					pcall(delfile, descPath)
				end
				writefile(descPath, HttpService:JSONEncode({
					name = "ProggyClean",
					faces = {
						{
							name = "Regular",
							weight = 400,
							style = "normal",
							assetId = getcustomasset(ttfPath),
						},
					},
				}))
				local loaded = Font.new(getcustomasset(descPath), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
				if loaded then
					ProggyCleanFont = loaded
					okAsset = true
				end
			end
		end)
	end
	if not okAsset then
		ProggyCleanFont = nil
	end
end

local function ParentGuiSafe(gui)
	if type(protect_gui) == "function" then
		pcall(protect_gui, gui)
	elseif type(syn) == "table" and type(syn.protect_gui) == "function" then
		pcall(syn.protect_gui, gui)
	end
	local parentOk = false
	if type(gethui) == "function" then
		local ok, target = pcall(gethui)
		if ok and typeof(target) == "Instance" then
			gui.Parent = target
			parentOk = true
		end
	end
	if not parentOk then
		local ok = pcall(function()
			gui.Parent = CoreGui
		end)
		parentOk = ok
	end
	if not parentOk then
		gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end
end

function Library:ApplyFont(inst)
	if not inst then
		return
	end
	if self.ThemeSettings.FontMode == "ProggyClean" and ProggyCleanFont then
		inst.FontFace = ProggyCleanFont
	else
		inst.Font = self.ThemeSettings.Font
	end
end

function Library:GetProggyCleanFont()
	return ProggyCleanFont
end

-- drop entries whose instances were destroyed (otherwise they pile up until a theme change)
local _sweepRegistry = LPH_NO_VIRTUALIZE(function(list, field)
	local count, kept = #list, 0
	for i = 1, count do
		local entry = list[i]
		local obj = entry
		if field then
			obj = entry[field]
		end
		if obj and obj.Parent then
			kept += 1
			list[kept] = entry
		end
	end
	for i = count, kept + 1, -1 do
		list[i] = nil
	end
end)

Library.PruneRegistries = LPH_NO_VIRTUALIZE(function(self)
	_sweepRegistry(self.ThemeRegistry, "Object")
	_sweepRegistry(self.GradientRegistry, "Gradient")
	_sweepRegistry(self.FontTargets)
end)

function Library:RegisterFontTarget(inst)
	table.insert(self.FontTargets, inst)
	self:ApplyFont(inst)
	return inst
end

function Library:MeasureText(text, textSize, maxWidth)
	text = tostring(text or "")
	textSize = textSize or self.ThemeSettings.TextSize
	maxWidth = maxWidth or 2000
	local fontEnum = self.ThemeSettings.Font
	if type(fontEnum) ~= "userdata" then
		fontEnum = Enum.Font.Code
	end
	return TextService:GetTextSize(text, textSize, fontEnum, Vector2.new(maxWidth, 1000))
end

function Library:AddConnection(signal, fn)
	local conn = signal:Connect(fn)
	table.insert(self.Connections, conn)
	return conn
end

function Library:Tween(obj, info, props)
	local t = TweenService:Create(obj, info, props)
	t:Play()
	return t
end

Library._Features = {}
Library._Borrowed = {}

function Library:Ease(duration)
	return TweenInfo.new(duration / math.max(0.2, self.ThemeSettings.FadeSpeed), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

function Library:CreateFadeRow(parent, height, order)
	local group = self:Create("CanvasGroup", {
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = 1,
		LayoutOrder = order,
		Visible = false,
	}, parent)
	return { Root = group, Height = height, Shown = false }
end

function Library:SetRowShown(row, shown)
	if row.Shown == shown then
		if row.Dead and not row.Root.Visible then
			row.Root:Destroy()
		end
		return
	end
	row.Shown = shown
	if shown then
		row.Root.Visible = true
	end
	local tween = self:Tween(row.Root, self:Ease(0.24), {
		Size = UDim2.new(1, 0, 0, shown and row.Height or 0),
		GroupTransparency = shown and 0 or 1,
	})
	if not shown then
		tween.Completed:Connect(function(state)
			if state == Enum.PlaybackState.Completed and not row.Shown then
				row.Root.Visible = false
				if row.Dead then
					row.Root:Destroy()
				end
			end
		end)
	end
end

function Library:Create(className, props, parent)
	local inst = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			if k ~= "Parent" then
				inst[k] = v
			end
		end
	end
	if parent then
		inst.Parent = parent
	elseif props and props.Parent then
		inst.Parent = props.Parent
	end
	return inst
end

function Library:RegisterTheme(obj, prop, keyOrFn)
	local entry = {
		Object = obj,
		Property = prop,
		Key = keyOrFn,
	}
	table.insert(self.ThemeRegistry, entry)
	if type(keyOrFn) == "function" then
		obj[prop] = keyOrFn(self.Theme)
	elseif self.Theme[keyOrFn] ~= nil then
		obj[prop] = self.Theme[keyOrFn]
	elseif self.ThemeSettings[keyOrFn] ~= nil then
		obj[prop] = self.ThemeSettings[keyOrFn]
	end
	return entry
end

function Library:AddToRegistry(obj, propMap)
	if not obj or type(propMap) ~= "table" then
		return
	end
	local keyMap = {
		AccentColor = "accent",
		FontColor = "active text",
		MainColor = "container top",
		BackgroundColor = "child bottom",
		OutlineColor = "inner border",
	}
	for prop, target in pairs(propMap) do
		if prop == "Font" and target == "Font" then
			self:RegisterFontTarget(obj)
		elseif type(target) == "function" then
			self:RegisterTheme(obj, prop, target)
		elseif keyMap[target] then
			self:RegisterTheme(obj, prop, keyMap[target])
		elseif self.Theme[target] ~= nil then
			self:RegisterTheme(obj, prop, target)
		end
	end
end

function Library:RegisterGradient(gradient, topKey, bottomKey)
	local entry = {
		Gradient = gradient,
		TopKey = topKey,
		BottomKey = bottomKey,
	}
	table.insert(self.GradientRegistry, entry)
	local c1 = (type(topKey) == "function" and topKey(self.Theme) or self.Theme[topKey]) or self.Theme["child top"] or Color3.fromRGB(24, 24, 24)
	local c2 = (type(bottomKey) == "function" and bottomKey(self.Theme) or self.Theme[bottomKey]) or self.Theme["child bottom"] or Color3.fromRGB(16, 16, 16)
	gradient.Color = ColorSequence.new(c1, c2)
	return entry
end

-- transparency sequence that is fully opaque except for a hard-edged gap [x1, x2] (pixels) on a frame W pixels wide
function Library:GapSequence(W, x1, x2)
	if not W or W <= 4 then
		return NumberSequence.new(0)
	end
	local e = 0.0001
	local a = math.clamp(x1 / W, e, 0.97)
	local b = math.clamp(x2 / W, a + 3 * e, 1 - 2 * e)
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(a, 0),
		NumberSequenceKeypoint.new(a + e, 1),
		NumberSequenceKeypoint.new(b, 1),
		NumberSequenceKeypoint.new(b + e, 0),
		NumberSequenceKeypoint.new(1, 0),
	})
end

Library.RegisterFade = LPH_NO_VIRTUALIZE(function(self, panel, obj, role)
	if not panel or not obj then
		return
	end
	local map = panel._FadeMap
	if not map then
		map = {}
		panel._FadeMap = map
	end
	if map[obj] then
		return
	end
	local props = {}
	local ap, ab, al = {}, {}, {}
	local an = 0
	if obj:IsA("GuiObject") then
		local v = obj.BackgroundTransparency
		props.BackgroundTransparency = v
		if v < 0.999 then
			an += 1; ap[an] = "BackgroundTransparency"; ab[an] = v
		end
	end
	if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
		local v1 = obj.TextTransparency
		props.TextTransparency = v1
		if v1 < 0.999 then
			an += 1; ap[an] = "TextTransparency"; ab[an] = v1
		end
		local v2 = obj.TextStrokeTransparency
		props.TextStrokeTransparency = v2
		if v2 < 0.999 then
			an += 1; ap[an] = "TextStrokeTransparency"; ab[an] = v2
		end
	end
	if obj:IsA("ImageLabel") or obj:IsA("ImageButton") or obj:IsA("ViewportFrame") then
		local v = obj.ImageTransparency
		props.ImageTransparency = v
		if v < 0.999 then
			an += 1; ap[an] = "ImageTransparency"; ab[an] = v
		end
	end
	if obj:IsA("ScrollingFrame") then
		local v = obj.ScrollBarImageTransparency
		props.ScrollBarImageTransparency = v
		if v < 0.999 then
			an += 1; ap[an] = "ScrollBarImageTransparency"; ab[an] = v
		end
	end
	if obj:IsA("UIStroke") then
		local v = obj.Transparency
		props.Transparency = v
		if v < 0.999 then
			an += 1; ap[an] = "Transparency"; ab[an] = v
		end
	end
	if not next(props) then
		return
	end
	local rName = role or "content"
	local rc = (rName == "bg") and 1 or ((rName == "well") and 2 or ((rName == "logo") and 3 or 4))
	local record = {
		Object = obj,
		Role = rName,
		Props = props,
		_RC = rc,
		_AP = ap,
		_AB = ab,
		_AL = al,
		_AN = an,
		_ListIdx = nil,
	}
	map[obj] = record
	if an > 0 then
		local list = panel._FadeList
		local idx = #list + 1
		list[idx] = record
		record._ListIdx = idx
		local alpha = (rc == 1) and panel._BgAlpha or ((rc == 2) and (panel._WellAlpha or panel._BgAlpha) or ((rc == 3) and panel._LogoAlpha or panel._ContentAlpha))
		for j = 1, an do
			local base = ab[j]
			if alpha >= 0.999 then
				al[j] = base
			else
				local val = (alpha <= 0.001) and 1 or math.clamp(1 - (1 - base) * alpha, 0, 1)
				al[j] = val
				obj[ap[j]] = val
			end
		end
	end
end)

Library.SetFadeBase = LPH_NO_VIRTUALIZE(function(self, panel, obj, prop, newBase)
	if not obj then
		return
	end
	panel = self._Borrowed[obj] or panel
	if not panel or not panel._FadeMap then
		obj[prop] = newBase
		return
	end
	local rec = panel._FadeMap[obj]
	if not rec then
		obj[prop] = newBase
		return
	end
	rec.Props[prop] = newBase
	local ap, ab, al = rec._AP, rec._AB, rec._AL
	local an = rec._AN
	local found = nil
	for j = 1, an do
		if ap[j] == prop then
			found = j
			break
		end
	end
	local rc = rec._RC
	local alpha = (rc == 1) and panel._BgAlpha or ((rc == 2) and (panel._WellAlpha or panel._BgAlpha) or ((rc == 3) and panel._LogoAlpha or panel._ContentAlpha))
	if found then
		if newBase >= 0.999 then
			if found ~= an then
				ap[found] = ap[an]
				ab[found] = ab[an]
				al[found] = al[an]
			end
			ap[an] = nil; ab[an] = nil; al[an] = nil
			an -= 1
			rec._AN = an
			obj[prop] = 1
			if an == 0 and rec._ListIdx then
				local list = panel._FadeList
				local idx = rec._ListIdx
				local last = #list
				local tail = list[last]
				list[idx] = tail
				if tail and idx ~= last then
					tail._ListIdx = idx
				end
				list[last] = nil
				rec._ListIdx = nil
			end
		else
			ab[found] = newBase
			local val = (alpha >= 0.999) and newBase or ((alpha <= 0.001) and 1 or math.clamp(1 - (1 - newBase) * alpha, 0, 1))
			al[found] = val
			obj[prop] = val
		end
	elseif newBase < 0.999 then
		an += 1
		rec._AN = an
		ap[an] = prop
		ab[an] = newBase
		local val = (alpha >= 0.999) and newBase or ((alpha <= 0.001) and 1 or math.clamp(1 - (1 - newBase) * alpha, 0, 1))
		al[an] = val
		obj[prop] = val
		if not rec._ListIdx then
			local list = panel._FadeList
			local idx = #list + 1
			list[idx] = rec
			rec._ListIdx = idx
		end
	else
		obj[prop] = newBase
	end
end)

-- records that are actually on screen, so hidden tabs aren't rewritten every frame
Library.CollectVisibleFades = LPH_NO_VIRTUALIZE(function(self, panel)
	local seen = { [panel.Frame] = true }
	local function visible(inst)
		if not inst then
			return false
		end
		local known = seen[inst]
		if known == nil then
			known = (not inst:IsA("GuiObject") or inst.Visible) and visible(inst.Parent)
			seen[inst] = known
		end
		return known
	end
	local out = {}
	local n = 0
	for _, rec in ipairs(panel._FadeList) do
		if rec._AN > 0 and visible(rec.Object) then
			n += 1
			out[n] = rec
		end
	end
	return out
end)

Library.SyncContainerFades = LPH_NO_VIRTUALIZE(function(self, panel, container)
	if not panel or not container or not panel._FadeMap then
		return
	end
	local map = panel._FadeMap
	local bgAlpha = panel._BgAlpha or 1
	local wellAlpha = panel._WellAlpha or bgAlpha
	local contentAlpha = panel._ContentAlpha or 1
	local logoAlpha = panel._LogoAlpha or 0
	local descs = container:GetDescendants()
	for i = 1, #descs do
		local rec = map[descs[i]]
		if rec and rec._AN > 0 then
			local rc = rec._RC
			local a = (rc == 1) and bgAlpha or ((rc == 2) and wellAlpha or ((rc == 3) and logoAlpha or contentAlpha))
			local ap, ab, al = rec._AP, rec._AB, rec._AL
			local obj = rec.Object
			for j = 1, rec._AN do
				local base = ab[j]
				local val = (a >= 0.999) and base or ((a <= 0.001) and 1 or math.clamp(1 - (1 - base) * a, 0, 1))
				if al[j] == nil or math.abs(al[j] - val) > 0.0005 then
					al[j] = val
					obj[ap[j]] = val
				end
			end
		end
	end
end)

Library.ApplyPanelAlpha = LPH_NO_VIRTUALIZE(function(self, panel, bgAlpha, contentAlpha, logoAlpha, wellAlpha, subset)
	local wAlpha = wellAlpha ~= nil and wellAlpha or bgAlpha
	local lAlpha = logoAlpha or 0
	panel._BgAlpha = bgAlpha
	panel._WellAlpha = wAlpha
	panel._ContentAlpha = contentAlpha
	panel._LogoAlpha = lAlpha
	local list = subset or panel._FadeList
	local map = panel._FadeMap
	for i = #list, 1, -1 do
		local rec = list[i]
		local obj = rec.Object
		if not obj or not obj.Parent then
			if obj and not subset and map then
				map[obj] = nil
			end
			local last = #list
			local tail = list[last]
			list[i] = tail
			if not subset then
				if tail and i ~= last then
					tail._ListIdx = i
				end
				rec._ListIdx = nil
			end
			list[last] = nil
		else
			local rc = rec._RC
			local a = (rc == 1) and bgAlpha or ((rc == 2) and wAlpha or ((rc == 3) and lAlpha or contentAlpha))
			local ap, ab, al = rec._AP, rec._AB, rec._AL
			for j = 1, rec._AN do
				local base = ab[j]
				local val = (a >= 0.999) and base or ((a <= 0.001) and 1 or math.clamp(1 - (1 - base) * a, 0, 1))
				local prev = al[j]
				if prev == nil or math.abs(prev - val) > 0.0005 then
					al[j] = val
					obj[ap[j]] = val
				end
			end
		end
	end
end)

function Library:CreateLogoGlyph(parent, opts)
	opts = opts or {}
	local slotW = opts.Width or opts.Size or 20
	local slotH = opts.Height or opts.Size or 20
	local textSize = opts.TextSize or 18
	local z = opts.ZIndex or 4
	local glyphFont = opts.Font or Enum.Font.GothamBlack

	local holder = self:Create("Frame", {
		Name = opts.Name or "LogoGlyph",
		AnchorPoint = opts.AnchorPoint or Vector2.new(0, 0),
		Position = opts.Position or UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(slotW, slotH),
		BackgroundTransparency = 1,
		LayoutOrder = opts.LayoutOrder or 0,
		ZIndex = z,
	}, parent)

	local shadow = self:Create("TextLabel", {
		Name = "GlyphShadow",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = opts.Letter or "C",
		Font = glyphFont,
		TextSize = textSize,
		TextColor3 = Color3.new(0, 0, 0),
		TextTransparency = opts.InitialTransparency or 0.45,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		ZIndex = z,
	}, holder)

	local main = self:Create("TextLabel", {
		Name = "GlyphMain",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = opts.Letter or "C",
		Font = glyphFont,
		TextSize = textSize,
		TextColor3 = Color3.new(1, 1, 1),
		TextTransparency = opts.InitialTransparency or 0,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		ZIndex = z + 1,
	}, holder)

	local grad = self:Create("UIGradient", {
		Rotation = 55,
	}, main)
	self:RegisterGradient(grad, function(t)
		return t["accent"]:Lerp(t["inner border"], 0.12)
	end, function(t)
		return t["accent"]:Lerp(t["outer border"], 0.48)
	end)

	return holder, main, shadow, grad
end

function Library:CreateBox(parent, opts)
	opts = opts or {}
	local topKey = opts.TopKey or "container top"
	local bottomKey = opts.BottomKey or "container bottom"
	local innerBorderKey = opts.InnerBorderKey or "inner border"
	local outerBorderKey = opts.OuterBorderKey or "outer border"
	local outer = self:Create("Frame", {
		Name = opts.Name or "Box",
		Size = opts.Size or UDim2.fromScale(1, 1),
		Position = opts.Position or UDim2.fromOffset(0, 0),
		AnchorPoint = opts.AnchorPoint or Vector2.new(0, 0),
		BorderSizePixel = 0,
		ZIndex = opts.ZIndex or 1,
		ClipsDescendants = opts.ClipsDescendants == true,
		LayoutOrder = opts.LayoutOrder or 0,
	}, parent)
	self:RegisterTheme(outer, "BackgroundColor3", outerBorderKey)

	local inner = self:Create("Frame", {
		Name = "InnerBorder",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		ZIndex = opts.ZIndex or 1,
	}, outer)
	self:RegisterTheme(inner, "BackgroundColor3", innerBorderKey)

	local fill = self:Create("Frame", {
		Name = "Fill",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = opts.ZIndex or 1,
		BackgroundTransparency = opts.BackgroundTransparency or 0,
	}, inner)

	local grad = self:Create("UIGradient", {
		Rotation = 90,
	}, fill)
	self:RegisterGradient(grad, topKey, bottomKey)

	if opts.Control then
		self._ControlFills = self._ControlFills or {}
		table.insert(self._ControlFills, fill)
	end

	return outer, inner, fill, grad
end

function Library:CreateAccentLine(parent, position, size, zIndex, includeBorder)
	local barParent = parent
	local outer
	if includeBorder ~= false then
		outer = self:Create("Frame", {
			Name = "AccentLineOuter",
			Position = position,
			Size = size,
			BorderSizePixel = 0,
			ZIndex = zIndex or 2,
		}, parent)
		self:RegisterTheme(outer, "BackgroundColor3", "outer border")
		barParent = outer
	end

	local bar = self:Create("Frame", {
		Name = "AccentLineBar",
		Position = includeBorder ~= false and UDim2.fromOffset(1, 1) or position,
		Size = includeBorder ~= false and UDim2.new(1, -2, 1, -2) or size,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = zIndex or 2,
	}, barParent)

	local grad = self:Create("UIGradient", {
		Rotation = 0,
		Offset = Vector2.new(-1.5, 0),
	}, bar)

	local function updateGrad()
		local acc = self.Theme["accent"]
		local shn = self.Theme["shine"]
		local mid = acc:Lerp(shn, 0.72)
		if self.ThemeSettings.AccentShine then
			local w = (bar and bar.Parent) and bar.AbsoluteSize.X or 240
			local halfW = math.clamp(42 / math.max(60, w), 0.04, 0.22)
			local innerW = halfW * 0.22
			grad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, acc),
				ColorSequenceKeypoint.new(0.5 - halfW, acc),
				ColorSequenceKeypoint.new(0.5 - innerW, mid),
				ColorSequenceKeypoint.new(0.5, shn),
				ColorSequenceKeypoint.new(0.5 + innerW, mid),
				ColorSequenceKeypoint.new(0.5 + halfW, acc),
				ColorSequenceKeypoint.new(1, acc),
			})
		else
			grad.Color = ColorSequence.new(acc, acc)
		end
	end

	updateGrad()
	bar:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGrad)
	table.insert(self.AccentLines, {
		Bar = bar,
		Gradient = grad,
		Update = updateGrad,
	})
	return outer or bar, bar, grad
end

function Library:RefreshTheme()
	self.AccentColor = self.Theme["accent"] or self.AccentColor
	self.AccentColorDark = self.AccentColor:Lerp(Color3.new(0, 0, 0), 0.35)
	self.FontColor = self.Theme["active text"] or self.FontColor
	self.MainColor = self.Theme["container top"] or self.MainColor
	self.OutlineColor = self.Theme["inner border"] or self.OutlineColor
	self.BackgroundColor = self.Theme["child bottom"] or self.BackgroundColor
	self.DisabledAccentColor = self.Theme["separator"] or self.DisabledAccentColor
	self.DisabledOutlineColor = self.Theme["inner border"] or self.DisabledOutlineColor
	self.Font = (self.ThemeSettings.FontMode == "Enum" and self.ThemeSettings.Font) or Enum.Font.Code
	for i = #self.ThemeRegistry, 1, -1 do
		local entry = self.ThemeRegistry[i]
		if not entry.Object or not entry.Object.Parent then
			table.remove(self.ThemeRegistry, i)
		else
			if type(entry.Key) == "function" then
				entry.Object[entry.Property] = entry.Key(self.Theme)
			elseif self.Theme[entry.Key] ~= nil then
				entry.Object[entry.Property] = self.Theme[entry.Key]
			elseif self.ThemeSettings[entry.Key] ~= nil then
				entry.Object[entry.Property] = self.ThemeSettings[entry.Key]
			end
		end
	end
	for i = #self.GradientRegistry, 1, -1 do
		local entry = self.GradientRegistry[i]
		if not entry.Gradient or not entry.Gradient.Parent then
			table.remove(self.GradientRegistry, i)
		else
			local c1 = (type(entry.TopKey) == "function" and entry.TopKey(self.Theme) or self.Theme[entry.TopKey]) or self.Theme["child top"] or Color3.fromRGB(24, 24, 24)
			local c2 = (type(entry.BottomKey) == "function" and entry.BottomKey(self.Theme) or self.Theme[entry.BottomKey]) or self.Theme["child bottom"] or Color3.fromRGB(16, 16, 16)
			entry.Gradient.Color = ColorSequence.new(c1, c2)
		end
	end
	for i = #self.AccentLines, 1, -1 do
		local entry = self.AccentLines[i]
		if not entry.Bar or not entry.Bar.Parent then
			table.remove(self.AccentLines, i)
		else
			entry.Update()
		end
	end
	for i = #self.SectionCovers, 1, -1 do
		local fn = self.SectionCovers[i]
		if fn then
			fn()
		end
	end
	for i = #self.FontTargets, 1, -1 do
		local obj = self.FontTargets[i]
		if not obj or not obj.Parent then
			table.remove(self.FontTargets, i)
		else
			self:ApplyFont(obj)
		end
	end
	for i = #self.AnimatedTitles, 1, -1 do
		local entry = self.AnimatedTitles[i]
		if entry and entry.Relayout then
			entry.Relayout()
		end
	end
	if self.OnThemeRefresh then
		self.OnThemeRefresh()
	end
end

function Library:CreateWavyTitle(parent, opts)
	opts = opts or {}
	local text = tostring(opts.Text or self.Name or "columba.cc")
	local textSize = opts.TextSize or self.ThemeSettings.TextSize
	local zIdx = opts.ZIndex or 4
	local box = self:Create("Frame", {
		Name = opts.Name or "AnimatedTitle",
		Position = opts.Position or UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(80, 18),
		BackgroundTransparency = 1,
		LayoutOrder = opts.LayoutOrder or 0,
		ZIndex = zIdx,
	}, parent)

	local chars = {}
	for i = 1, #text do
		local ch = text:sub(i, i)
		local chLbl = self:Create("TextLabel", {
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.fromOffset(10, 18),
			BackgroundTransparency = 1,
			Text = ch,
			TextSize = textSize,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = zIdx,
		}, box)
		self:RegisterFontTarget(chLbl)
		if opts.Shell then
			self:RegisterFade(opts.Shell, chLbl, "content")
		end
		table.insert(chars, { Label = chLbl, BaseX = 0, Index = i, Char = ch })
	end

	local function layoutChars()
		if not box or not box.Parent then
			return
		end
		local cx = 0
		for _, item in ipairs(chars) do
			local bx = item.Label.TextBounds.X
			if bx <= 0 then
				bx = self:MeasureText(item.Char, textSize).X
			end
			local adv
			if item.Char == " " then
				adv = math.max(4, math.ceil(textSize * 0.32))
			elseif item.Char == "." or item.Char == "," or item.Char == ":" or item.Char == "i" or item.Char == "l" then
				adv = math.max(4, math.ceil(bx) + 1.5)
			else
				adv = math.max(6, math.ceil(bx) + 1.5)
			end
			local slotW = math.max(8, math.ceil(adv) + 4)
			item.Label.Size = UDim2.fromOffset(slotW, 18)
			item.BaseX = cx + (adv - slotW) * 0.5
			item.Label.Position = UDim2.new(0, item.BaseX, 0, item.Label.Position.Y.Offset)
			cx += adv
		end
		box.Size = UDim2.fromOffset(math.max(20, math.ceil(cx)), 18)
	end

	local layoutQueued = false
	local function queueLayout()
		if layoutQueued then
			return
		end
		layoutQueued = true
		task.defer(function()
			layoutQueued = false
			layoutChars()
		end)
	end

	for _, item in ipairs(chars) do
		item.Label:GetPropertyChangedSignal("TextBounds"):Connect(queueLayout)
	end

	layoutChars()
	queueLayout()

	local entry = {
		Box = box,
		Chars = chars,
		Shell = opts.Shell,
		IsVisible = opts.IsVisible,
		Relayout = queueLayout,
	}
	table.insert(self.AnimatedTitles, entry)
	return box, entry
end

function Library:GetConfigDir()
	local base = tostring(self.ConfigFolder or self.Folder or "columba.cc")
	local norm = base:gsub("\\", "/")
	local dir = norm .. "/settings"
	FsMakeDir(norm)
	FsMakeDir(dir)
	return dir
end

function Library:GetAutoloadPath()
	return self:GetConfigDir() .. "/autoload.txt"
end

function Library:SetFolder(folder)
	local prev = self.Folder
	folder = tostring(folder or "columba.cc"):gsub("\\", "/"):gsub("/+$", "")
	if folder ~= "" then
		self.Folder = folder
		FsMakeDir(folder)
		FsMakeDir(folder .. "/themes")
		FsMakeDir(folder .. "/avatars")
		FsMakeDir(folder .. "/fonts")
		FsMakeDir(folder .. "/configs")
		if folder ~= prev and self.MainWindow then
			self:LoadDefaultTheme()
			if self.RefreshThemePresetList then
				self.RefreshThemePresetList()
			end
			if self.SyncThemeSettingsUI then
				self.SyncThemeSettingsUI()
			end
		end
	end
end

function Library:GetFontName()
	if self.ThemeSettings.FontMode == "ProggyClean" then
		return "ProggyClean"
	end
	local f = self.ThemeSettings.Font
	if typeof(f) == "EnumItem" then
		return f.Name
	end
	return "RobotoMono"
end

function Library:ApplyFontName(val)
	if type(val) ~= "string" or val == "" then
		return false
	end
	if string.lower(val) == "proggyclean" then
		self.ThemeSettings.FontMode = "ProggyClean"
		return true
	end
	local map = {
		code = Enum.Font.Code,
		robotomono = Enum.Font.RobotoMono,
		gotham = Enum.Font.Gotham,
		sourcesans = Enum.Font.SourceSans,
		ubuntu = Enum.Font.Ubuntu,
	}
	local enumFont = map[string.lower(val)]
	if not enumFont then
		for _, f in ipairs(Enum.Font:GetEnumItems()) do
			if string.lower(f.Name) == string.lower(val) then
				enumFont = f
				break
			end
		end
	end
	if enumFont then
		self.ThemeSettings.FontMode = "Enum"
		self.ThemeSettings.Font = enumFont
		return true
	end
	return false
end

function Library:SetConfigFolder(folder)
	folder = tostring(folder or "columba.cc/TheWildWest"):gsub("\\", "/"):gsub("/+$", "")
	if folder ~= "" then
		self.ConfigFolder = folder
		FsMakeDir(folder)
		FsMakeDir(folder .. "/settings")
	end
end

function Library:SetFont(font)
	if typeof(font) == "EnumItem" and font.EnumType == Enum.Font then
		self.ThemeSettings.FontMode = "Enum"
		self.ThemeSettings.Font = font
		self.Font = font
	elseif type(font) == "string" then
		if string.lower(font) == "proggyclean" then
			self.ThemeSettings.FontMode = "ProggyClean"
		else
			for _, f in ipairs(Enum.Font:GetEnumItems()) do
				if string.lower(f.Name) == string.lower(font) then
					self.ThemeSettings.FontMode = "Enum"
					self.ThemeSettings.Font = f
					self.Font = f
					break
				end
			end
		end
	end
	self:RefreshTheme()
end

function Library:SetGlowAmount(val)
	local n = tonumber(val) or 0
	if n > 1 then
		n = math.clamp(n / 4, 0, 1)
	else
		n = math.clamp(n, 0, 1)
	end
	self.GlowAmount = n
	self.ThemeSettings.GlowAmount = n
	self.ThemeSettings.GlowEnabled = (n > 0.001)
	local glowActive = self.ThemeSettings.GlowEnabled and (n > 0.001)
	for _, win in ipairs(self.Windows) do
		if win.GlowImage then
			win.GlowImage.Visible = glowActive
			self:SetFadeBase(win, win.GlowImage, "ImageTransparency", glowActive and (1 - n) or 1)
		end
	end
end

function Library:UpdateBlur()
	self.ThemeSettings.MenuBlur = self.UIBlur == true
	if tonumber(self.UIBlurIntensity) then
		self.ThemeSettings.BlurSize = tonumber(self.UIBlurIntensity)
	end
end

function Library:SetShowUntoggledKeybinds(v)
	self.ThemeSettings.ShowUntoggledKeybinds = not not v
	if self.RefreshKeybindList then
		self.RefreshKeybindList()
	end
end

function Library:SetWatermark(txt)
	self.WatermarkText = tostring(txt or "")
	if self.DeckTelemetryLabel and self.DeckTelemetryLabel.Parent then
		local statsPart = self.WatermarkText:match("(%d+%s*fps.*)$") or self.WatermarkText
		self.DeckTelemetryLabel.Text = statsPart
	end
end

function Library:SetWatermarkVisibility(state)
	self:SetDeckVisible(state)
end

function Library:OnUnload(fn)
	if type(fn) == "function" then
		table.insert(self.OnUnloadCallbacks, fn)
	end
end

function Library:RefreshDepRails()
	for _, dep in ipairs(self._Dependencies) do
		if dep and dep._RefreshRail and dep.Outer and dep.Outer.Visible then
			pcall(dep._RefreshRail)
		end
	end
end

function Library:QueueDepRailRefresh()
	if self._RailRefreshQueued then
		return
	end
	self._RailRefreshQueued = true
	task.defer(function()
		self._RailRefreshQueued = false
		self:RefreshDepRails()
	end)
end

function Library:RefreshAllDependencies()
	for _, dep in ipairs(self._Dependencies) do
		if dep and dep.Update then
			pcall(dep.Update, dep)
		end
	end
end

Library.KeybindFrame = setmetatable({}, {
	__index = function(_, k)
		if k == "Visible" then
			return Library.ThemeSettings.KeybindListVisible
		elseif k == "ShowUntoggled" then
			return Library.ThemeSettings.ShowUntoggledKeybinds
		end
		return Library.KeybindListWindow and Library.KeybindListWindow[k]
	end,
	__newindex = function(_, k, v)
		if k == "Visible" then
			Library:SetKeybindListVisible(v)
		elseif k == "ShowUntoggled" then
			Library:SetShowUntoggledKeybinds(v)
		end
	end,
})

Library.PlayerList = {
	PlayersData = {},
	RefreshColors = function()
		if Library.RefreshPlayersWindow then
			Library.RefreshPlayersWindow()
		end
	end,
	Build = function()
		if Library.CreatePlayersWindow then
			Library:CreatePlayersWindow()
		end
	end,
}

function Library:SetColor(key, color3)
	if self.Theme[key] ~= nil then
		self.Theme[key] = color3
		self:RefreshTheme()
	end
end

-- title gradient per preset: white -> accent. Presets with a white-like accent
-- get a grey end color so the gradient stays visible.
Library.PresetGradients = {}
Library.PresetExtras = {}
local GradientEndOverrides = {
	["void black"] = "6B7280",
	["ghost white"] = "9CA3AF",
	["christmas"] = "FF384C",
}

function Library:GetPresetGradient(presetName)
	local saved = self.PresetGradients[presetName]
	if saved then
		return saved[1], saved[2]
	end
	local override = GradientEndOverrides[presetName]
	local finish = override and Color3.fromHex(override) or self.Presets[presetName]["accent"]
	return Color3.new(1, 1, 1), finish
end

-- reads the gradient stored in a saved theme file, if it has one
function Library:ReadThemeGradient(name, decoded)
	local ok, a, b = pcall(function()
		return Color3.fromHex(decoded["title start"]), Color3.fromHex(decoded["title end"])
	end)
	self.PresetGradients[name] = ok and { a, b } or nil
end

function Library:ReadThemeExtras(name, decoded)
	if type(decoded) ~= "table" then
		self.PresetExtras[name] = nil
		return
	end
	local ex = {}
	if type(decoded.font) == "string" and decoded.font ~= "" then
		ex.font = decoded.font
	end
	if decoded.snow ~= nil then
		ex.snow = decoded.snow == true
	end
	if decoded.santaHat ~= nil then
		ex.santaHat = decoded.santaHat == true
	end
	if type(decoded.titleGradient) == "table" then
		ex.titleGradient = {
			enabled = decoded.titleGradient.enabled,
			style = decoded.titleGradient.style,
			speed = tonumber(decoded.titleGradient.speed),
			spread = tonumber(decoded.titleGradient.spread),
			strength = tonumber(decoded.titleGradient.strength),
		}
	end
	if type(decoded.background) == "table" then
		local bg = decoded.background
		local tintCol = nil
		if typeof(bg.tint) == "Color3" then
			tintCol = bg.tint
		elseif type(bg.tint) == "string" and bg.tint ~= "" then
			local okT, col = pcall(Color3.fromHex, bg.tint:gsub("#", ""))
			if okT and col then
				tintCol = col
			end
		end
		ex.background = {
			enabled = bg.enabled,
			source = bg.source ~= nil and tostring(bg.source) or nil,
			opacity = tonumber(bg.opacity),
			fit = type(bg.fit) == "string" and bg.fit or nil,
			zoom = tonumber(bg.zoom),
			offx = tonumber(bg.offx),
			offy = tonumber(bg.offy),
			rot = tonumber(bg.rot),
			tint = tintCol,
			darken = tonumber(bg.darken),
			panel = tonumber(bg.panel),
			control = tonumber(bg.control),
		}
	end
	if next(ex) then
		self.PresetExtras[name] = ex
	else
		self.PresetExtras[name] = nil
	end
end

function Library:RefreshSantaHatVisual(hatImg, shell)
	if not hatImg or not hatImg.Parent then
		return
	end
	if self.ThemeSettings.SantaHat ~= true or hatImg.Image == "" then
		hatImg.Visible = false
		return
	end
	hatImg.Visible = true
	if hatImg.IsLoaded then
		if shell and shell.IsOpen and not shell._Animating and (shell._BgAlpha or 0) >= 0.99 then
			if hatImg.ImageTransparency > 0.01 then
				hatImg.ImageTransparency = 0
				local rec = shell._FadeMap and shell._FadeMap[hatImg]
				if rec and rec._AL then
					rec._AL[1] = 0
				end
			end
			if not hatImg:GetAttribute("_HatComposited") then
				hatImg:SetAttribute("_HatComposited", true)
				hatImg.Visible = false
				hatImg.Visible = true
			end
		end
		return
	end
	if hatImg:GetAttribute("_HatLoadWait") then
		return
	end
	hatImg:SetAttribute("_HatLoadWait", true)
	task.spawn(function()
		pcall(ContentProvider.PreloadAsync, ContentProvider, { hatImg })
		local deadline = os.clock() + 3
		while hatImg.Parent and not self.Unloaded and not hatImg.IsLoaded and os.clock() < deadline do
			task.wait(0.05)
		end
		if hatImg.Parent then
			hatImg:SetAttribute("_HatLoadWait", nil)
		end
		if not hatImg.Parent or self.Unloaded or self.ThemeSettings.SantaHat ~= true or hatImg.Image == "" then
			return
		end
		if hatImg.IsLoaded then
			hatImg:SetAttribute("_HatComposited", true)
			hatImg.Visible = false
			hatImg.Visible = true
			if shell and shell.IsOpen and not shell._Animating and (shell._BgAlpha or 0) >= 0.99 then
				hatImg.ImageTransparency = 0
				local rec = shell._FadeMap and shell._FadeMap[hatImg]
				if rec and rec._AL then
					rec._AL[1] = 0
				end
			end
		end
	end)
end

function Library:SyncHolidayDecor()
	local s = self.ThemeSettings
	local snowOn = s.SnowEffect == true
	local hatOn = s.SantaHat == true
	local hatAsset = hatOn and self:ResolveSantaHatAsset() or nil
	for _, w in ipairs(self.Windows) do
		if w._SnowLayer then
			w._SnowLayer.Visible = snowOn
		end
		if w._FrostRim then
			w._FrostRim.Visible = snowOn
		end
		if w._SantaHat then
			if hatAsset and w._SantaHat.Image ~= hatAsset then
				w._SantaHat.Image = hatAsset
				w._SantaHat:SetAttribute("_HatComposited", nil)
			end
			local hasImg = hatOn and (w._SantaHat.Image ~= "")
			if w._SantaHat.Visible ~= hasImg then
				w._SantaHat.Visible = hasImg
				w._FadeDirty = true
			end
			if hasImg then
				if w.IsOpen and not w._Animating and (w._BgAlpha or 0) >= 0.99 then
					w._SantaHat.ImageTransparency = 0
					local rec = w._FadeMap and w._FadeMap[w._SantaHat]
					if rec and rec._AL then
						rec._AL[1] = 0
					end
				end
				self:RefreshSantaHatVisual(w._SantaHat, w)
			end
		end
		if w._HatTitleX and w.TitleLabel then
			local targetX = (hatOn and w._SantaHat and w._SantaHat.Image ~= "") and w._HatTitleX or (w._DefaultTitleX or 8)
			local curY = w.TitleLabel.Position.Y.Offset
			w.TitleLabel.Position = UDim2.fromOffset(targetX, curY)
		end
	end
	if self._DeckSantaHat then
		if hatAsset and self._DeckSantaHat.Image ~= hatAsset then
			self._DeckSantaHat.Image = hatAsset
			self._DeckSantaHat:SetAttribute("_HatComposited", nil)
		end
		local hasImg = hatOn and (self._DeckSantaHat.Image ~= "")
		self._DeckSantaHat.Visible = hasImg
		if hasImg then
			self:RefreshSantaHatVisual(self._DeckSantaHat, nil)
		end
	end
end

function Library:SetPreset(presetName)
	local p = self.Presets[presetName]
	if not p then
		return
	end
	self.ThemeSettings.CurrentPreset = presetName
	for k, v in pairs(p) do
		self.Theme[k] = v
	end
	local settings = self.ThemeSettings
	settings.TitleGradColorA, settings.TitleGradColorB = self:GetPresetGradient(presetName)
	local isXmas = (presetName == "christmas")
	settings.SnowEffect = isXmas
	settings.SantaHat = isXmas
	local extra = self.PresetExtras and self.PresetExtras[presetName]
	local appliedBg = false
	if extra then
		if extra.snow ~= nil then
			settings.SnowEffect = extra.snow == true
		end
		if extra.santaHat ~= nil then
			settings.SantaHat = extra.santaHat == true
		end
		if extra.font then
			self:ApplyFontName(extra.font)
		end
		if type(extra.titleGradient) == "table" then
			local tg = extra.titleGradient
			if tg.enabled ~= nil then
				settings.TitleGradient = tg.enabled == true
			end
			if type(tg.style) == "string" and tg.style ~= "" then
				settings.TitleGradStyle = tg.style
			end
			if tg.speed then
				settings.TitleGradSpeed = tg.speed
			end
			if tg.spread then
				settings.TitleGradSpread = tg.spread
			end
			if tg.strength then
				settings.TitleGradStrength = tg.strength
			end
		end
		if type(extra.background) == "table" then
			local bg = extra.background
			if bg.enabled ~= nil then
				settings.BgEnabled = bg.enabled ~= false
			end
			if bg.source ~= nil then
				settings.BgSource = bg.source
			end
			if bg.opacity ~= nil then
				settings.BgOpacity = bg.opacity
			end
			if bg.fit ~= nil then
				settings.BgFit = bg.fit
			end
			if bg.zoom ~= nil then
				settings.BgZoom = bg.zoom
			end
			if bg.offx ~= nil then
				settings.BgOffX = bg.offx
			end
			if bg.offy ~= nil then
				settings.BgOffY = bg.offy
			end
			if bg.rot ~= nil then
				settings.BgRotation = bg.rot
			end
			if bg.tint ~= nil then
				settings.BgTint = bg.tint
			end
			if bg.darken ~= nil then
				settings.BgDarken = bg.darken
			end
			if bg.panel ~= nil then
				settings.BgPanelOpacity = bg.panel
			end
			if bg.control ~= nil then
				settings.BgControlOpacity = bg.control
			end
			appliedBg = true
		end
	end
	if self.SyncTitleGradientPickers then
		self.SyncTitleGradientPickers()
	end
	if self.SyncHolidayDecor then
		self:SyncHolidayDecor()
	end
	self:RefreshTheme()
	if appliedBg then
		self:ApplyBackground(true, true)
	end
	if self.SyncThemeColorPickers then
		self.SyncThemeColorPickers()
	end
	if self.SyncThemeSettingsUI then
		self.SyncThemeSettingsUI()
	end
end

function Library:SetTheme(presetName)
	return self:SetPreset(presetName)
end

function Library:SetDpiScale(percent)
	local scale = math.clamp((tonumber(percent) or 100) / 100, 0.5, 2)
	self.ThemeSettings.DpiScale = scale
	if self.ScaleObj then
		self.ScaleObj.Scale = scale
	end
	if self.PopupScaleObj then
		self.PopupScaleObj.Scale = scale
	end
end

function Library:SetNotifySide(side)
	local s = string.lower(tostring(side or "bottom"))
	if s ~= "bottom" and s ~= "right" and s ~= "left" then
		s = "bottom"
	end
	self.ThemeSettings.NotifySide = s
	self.NotifySide = s
	if self.Options["_NotifySide"] and self.Options["_NotifySide"].Get and self.Options["_NotifySide"]:Get() ~= s then
		self.Options["_NotifySide"]:Set(s, true)
	end
	self:RepositionNotifications()
end

function Library:BeginDrag(onMove, onEnd)
	if self._ActiveDrag and self._ActiveDrag.OnEnd then
		local prevEnd = self._ActiveDrag.OnEnd
		self._ActiveDrag = nil
		pcall(prevEnd)
	end
	self._ActiveDrag = { OnMove = onMove, OnEnd = onEnd }
end

function Library:InitRoot()
	if self.ScreenGui and self.ScreenGui.Parent then
		return self.ScreenGui
	end
	if self.ThemeSettings.SantaHat == true then
		self:ResolveSantaHatAsset()
	end
	local gui = self:Create("ScreenGui", {
		Name = "ColumbaUI",
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 9990,
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
	})
	ParentGuiSafe(gui)
	self.ScreenGui = gui

	self.BackdropDimFrame = self:Create("Frame", {
		Name = "BackdropDim",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 1,
		Visible = false,
	}, gui)

	self.HudLayer = self:Create("Frame", {
		Name = "HudLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 5,
	}, gui)

	self.WindowLayer = self:Create("Frame", {
		Name = "WindowLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 10,
	}, gui)

	local popupGui = self:Create("ScreenGui", {
		Name = "ColumbaPopupGui",
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 10050,
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
	})
	ParentGuiSafe(popupGui)
	self.PopupGui = popupGui

	self.PopupScaleObj = self:Create("UIScale", {
		Scale = self.ThemeSettings.DpiScale,
	}, popupGui)

	self.PopupLayer = self:Create("Frame", {
		Name = "PopupLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 1,
	}, popupGui)

	self.PopupClickCatcher = self:Create("TextButton", {
		Name = "PopupClickCatcher",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Visible = false,
		Active = true,
		ZIndex = 1,
	}, self.PopupLayer)

	self.PopupClickCatcher.MouseButton1Down:Connect(function()
		self:HandleGlobalClick()
	end)
	self.PopupClickCatcher.MouseButton2Down:Connect(function()
		self:HandleGlobalClick()
	end)

	local tipOuter, tipInner, tipFill, _ = self:CreateBox(self.PopupLayer, {
		Name = "TooltipBox",
		Size = UDim2.fromOffset(90, 16),
		TopKey = "container top",
		BottomKey = "container bottom",
		InnerBorderKey = "inner border",
		OuterBorderKey = "outer border",
		ZIndex = 85,
		ClipsDescendants = false,
	})
	tipOuter.Visible = false

	local tipGlow = self:Create("ImageLabel", {
		Name = "TooltipGlow",
		Image = "rbxassetid://18245826428",
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 60, 60),
		ImageTransparency = 0.9,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 10, 1, 10),
		Position = UDim2.new(0, -5, 0, -5),
		ZIndex = 84,
	}, tipOuter)
	self:RegisterTheme(tipGlow, "ImageColor3", "accent")

	local tipTopLine = self:Create("Frame", {
		Name = "TooltipTopAccent",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 87,
	}, tipFill)
	local tipTopGrad = self:Create("UIGradient", { Rotation = 0 }, tipTopLine)
	self:RegisterGradient(tipTopGrad, "accent", function(t)
		return t["inner border"]:Lerp(t["accent"], 0.45)
	end)

	local tipLbl = self:Create("TextLabel", {
		Name = "TooltipText",
		Position = UDim2.fromOffset(6, 2),
		Size = UDim2.new(1, -12, 1, -4),
		BackgroundTransparency = 1,
		Text = "",
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
		ZIndex = 87,
	}, tipFill)
	self:RegisterTheme(tipLbl, "TextColor3", "active text")
	self:RegisterFontTarget(tipLbl)

	self.TooltipFrame = tipOuter
	self._TooltipParts = {
		Outer = tipOuter,
		Inner = tipInner,
		Fill = tipFill,
		Glow = tipGlow,
		TopLine = tipTopLine,
		Label = tipLbl,
	}
	self._TooltipAlpha = 0
	self._TooltipOwner = nil
	self._TooltipText = ""
	self._TooltipEnterTime = 0
	self._TooltipSize = Vector2.new(100, 22)

	self.NotifyLayer = self:Create("Frame", {
		Name = "NotifyLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 70,
	}, gui)

	self.CursorLayer = self:Create("Frame", {
		Name = "CursorLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 90,
	}, gui)

	self.ScaleObj = self:Create("UIScale", {
		Scale = self.ThemeSettings.DpiScale,
	}, gui)

	local cursorBox = self:Create("Frame", {
		Name = "CustomCursor",
		Size = UDim2.fromOffset(10, 10),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		ZIndex = 95,
		Visible = false,
	}, self.CursorLayer)
	local ch1 = self:Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(10, 2),
		BorderSizePixel = 0,
		ZIndex = 96,
	}, cursorBox)
	local ch2 = self:Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(2, 10),
		BorderSizePixel = 0,
		ZIndex = 96,
	}, cursorBox)
	self:RegisterTheme(ch1, "BackgroundColor3", "accent")
	self:RegisterTheme(ch2, "BackgroundColor3", "accent")
	self.CustomCursorFrame = cursorBox

	self:AddConnection(UserInputService.InputBegan, function(input, gp)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
			self:HandleGlobalClick()
		end
		local menuKey = (self.ToggleKeybind and self.ToggleKeybind.Value) or self.ThemeSettings.MenuKey
		if not gp and not self._BindingKey and menuKey and self.MainWindow then
			local keyMatch = (input.KeyCode == menuKey and input.KeyCode ~= Enum.KeyCode.Unknown) or input.UserInputType == menuKey
			if keyMatch then
				self.MainWindow:Toggle()
			end
		end
		local deckKey = (self.DeckToggleKeybind and self.DeckToggleKeybind.Value) or self.ThemeSettings.DeckKey
		if not gp and not self._BindingKey and deckKey then
			local deckMatch = (input.KeyCode == deckKey and input.KeyCode ~= Enum.KeyCode.Unknown) or input.UserInputType == deckKey
			if deckMatch then
				self:SetDeckVisible(not self.ThemeSettings.DeckVisible)
			end
		end
	end)

	self:AddConnection(UserInputService.InputChanged, LPH_NO_VIRTUALIZE(function(input)
		local drag = self._ActiveDrag
		if drag and input.UserInputType == Enum.UserInputType.MouseMovement and drag.OnMove then
			drag.OnMove(input)
		end
	end))

	self:AddConnection(UserInputService.InputEnded, LPH_NO_VIRTUALIZE(function(input)
		local drag = self._ActiveDrag
		if drag and input.UserInputType == Enum.UserInputType.MouseButton1 then
			self._ActiveDrag = nil
			if drag.OnEnd then
				drag.OnEnd(input)
			end
		end
	end))

	return gui
end

Library.GetViewportSize = LPH_NO_VIRTUALIZE(function(self)
	local cam = workspace.CurrentCamera
	local size = cam and cam.ViewportSize or Vector2.new(1920, 1080)
	local scale = (self.ScaleObj and self.ScaleObj.Scale) or 1
	return size / scale
end)

Library.GetMouseLocation = LPH_NO_VIRTUALIZE(function(self)
	local loc = UserInputService:GetMouseLocation()
	local scale = (self.ScaleObj and self.ScaleObj.Scale) or 1
	return loc / scale
end)

Library.GetScreenPos = LPH_NO_VIRTUALIZE(function(self, guiObj)
	local scale = (self.ScaleObj and self.ScaleObj.Scale) or 1
	if self.PopupLayer and self.PopupLayer.Parent then
		return (guiObj.AbsolutePosition - self.PopupLayer.AbsolutePosition) / scale
	end
	return (guiObj.AbsolutePosition + GuiService:GetGuiInset()) / scale
end)

function Library:SyncPopupCatcher()
	if self.PopupClickCatcher then
		self.PopupClickCatcher.Visible = (#self.ActiveDropdowns > 0)
	end
end

function Library:RegisterPopup(popup)
	table.insert(self.ActiveDropdowns, popup)
	self:SyncPopupCatcher()
end

function Library:UnregisterPopup(popup)
	local idx = table.find(self.ActiveDropdowns, popup)
	if idx then
		table.remove(self.ActiveDropdowns, idx)
	end
	self:SyncPopupCatcher()
end

function Library:HandleGlobalClick()
	local checkPos = self:GetMouseLocation()
	for i = #self.ActiveDropdowns, 1, -1 do
		local entry = self.ActiveDropdowns[i]
		if entry and entry.IsOpen and entry.IsPointInside then
			if not entry:IsPointInside(checkPos) then
				entry:Close()
			end
		end
	end
	self:SyncPopupCatcher()
end

function Library:ShowTooltip(owner, text)
	if self.ThemeSettings.Tooltips == false then
		return
	end
	if type(text) ~= "string" or text == "" then
		if self._TooltipOwner == owner then
			self._TooltipOwner = nil
		end
		return
	end
	if not self.TooltipFrame or not self.TooltipFrame.Parent then
		self:InitRoot()
	end
	local sameOwner = (self._TooltipOwner == owner)
	self._TooltipOwner = owner
	if not sameOwner then
		if (self._TooltipAlpha or 0) < 0.15 then
			self._TooltipEnterTime = os.clock()
		else
			self._TooltipEnterTime = os.clock() - 0.10
		end
	end
	local tipSize = math.max(10, (self.ThemeSettings.TextSize or 12) - 1)
	local fontSig = tostring(tipSize) .. "|" .. tostring(self.ThemeSettings.FontMode) .. "|" .. tostring(self.ThemeSettings.Font)
	if self._TooltipText ~= text or self._TooltipFontSig ~= fontSig then
		self._TooltipText = text
		self._TooltipFontSig = fontSig
		local parts = self._TooltipParts
		if parts and parts.Label then
			self:ApplyFont(parts.Label)
			parts.Label.Text = text
			parts.Label.TextSize = tipSize
			local maxW = 280
			local ok, bounds = pcall(function()
				local params = Instance.new("GetTextBoundsParams")
				params.Text = text
				params.Font = parts.Label.FontFace
				params.Size = tipSize
				params.Width = maxW
				return TextService:GetTextBoundsAsync(params)
			end)
			if not ok then
				bounds = self:MeasureText(text, tipSize, maxW)
			end
			if self._TooltipText ~= text or self._TooltipFontSig ~= fontSig then
				return
			end
			local w = math.max(24, math.ceil(bounds.X) + 20)
			local h = math.max(20, math.ceil(bounds.Y) + 12)
			self._TooltipSize = Vector2.new(w, h)
			parts.Outer.Size = UDim2.fromOffset(w, h)
			task.delay(0.09, function()
				if self._TooltipText == text and self._TooltipFontSig == fontSig and parts.Label and parts.Outer and parts.Outer.Visible and parts.Label.AbsoluteSize.X > 0 then
					local tb = parts.Label.TextBounds
					if tb.Y > 0 then
						local nw = math.max(w, math.ceil(tb.X) + 20)
						local nh = math.max(h, math.ceil(tb.Y) + 12)
						if not parts.Label.TextFits and nw == w and nh == h then
							nh += tipSize + 4
						end
						if nw > w or nh > h then
							self._TooltipSize = Vector2.new(nw, nh)
							parts.Outer.Size = UDim2.fromOffset(nw, nh)
						end
					end
				end
			end)
		end
	end
end

function Library:HideTooltip(owner)
	if owner == nil or self._TooltipOwner == owner then
		self._TooltipOwner = nil
	end
end

function Library:BindTooltip(guiObj, initialText, objRef)
	if not guiObj then
		return
	end
	local curText = (type(initialText) == "string" and initialText ~= "") and initialText or nil
	local isWired = false
	local wired = nil
	local function wireTarget(target)
		if not target or not target:IsA("GuiObject") or wired[target] then
			return
		end
		wired[target] = true
		target.MouseEnter:Connect(function()
			if curText and #Library.ActiveDropdowns == 0 and not Library._BindingKey then
				Library:ShowTooltip(guiObj, curText)
			end
		end)
		target.MouseLeave:Connect(function()
			if Library._TooltipOwner ~= guiObj then
				return
			end
			local m = Library:GetMouseLocation()
			local op = Library:GetScreenPos(guiObj)
			local sc = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
			local osz = guiObj.AbsoluteSize / sc
			if m.X < op.X - 2 or m.X > op.X + osz.X + 2 or m.Y < op.Y - 2 or m.Y > op.Y + osz.Y + 2 then
				Library:HideTooltip(guiObj)
			end
		end)
	end
	local function wireAll()
		if isWired then
			return
		end
		isWired = true
		wired = setmetatable({}, { __mode = "k" })
		wireTarget(guiObj)
		for _, desc in ipairs(guiObj:GetDescendants()) do
			if desc:IsA("GuiButton") or desc:IsA("TextBox") or desc:IsA("TextLabel") then
				wireTarget(desc)
			end
		end
		guiObj.DescendantAdded:Connect(function(desc)
			if desc:IsA("GuiButton") or desc:IsA("TextBox") or desc:IsA("TextLabel") then
				wireTarget(desc)
			end
		end)
	end
	if objRef then
		objRef._TooltipText = curText
		function objRef:SetTooltip(newText)
			curText = (type(newText) == "string" and newText ~= "") and newText or nil
			self._TooltipText = curText
			if curText then
				wireAll()
			end
			if Library._TooltipOwner == guiObj then
				if curText then
					Library:ShowTooltip(guiObj, curText)
				else
					Library:HideTooltip(guiObj)
				end
			end
		end
	end
	if curText then
		wireAll()
	end
end

function Library:CloseAllPopups(except)
	self:HideTooltip(nil)
	for i = #self.ActiveDropdowns, 1, -1 do
		local entry = self.ActiveDropdowns[i]
		if entry and entry ~= except and entry.IsOpen then
			entry:Close()
		end
	end
	self:SyncPopupCatcher()
end

local StepWindowAnimation = LPH_NO_VIRTUALIZE(function(self, dt)
	if not self._Animating then
		return
	end
	-- the first dt includes the time spent building the window, so don't animate with it
	if self._SkipFrame then
		self._SkipFrame = false
		return
	end
	dt = math.min(dt, 1 / 30)
	local speed = math.max(0.2, Library.ThemeSettings.FadeSpeed)
	local duration = (self.UseOpeningLogo and 0.38 or 0.20) / speed
	local dir = self.IsOpen and 1 or -1
	self._Progress = math.clamp(self._Progress + (dt / duration) * dir, 0, 1)

	local p = self._Progress
	local bgA, contentA, logoA
	if self.UseOpeningLogo and Library.ThemeSettings.OpeningLogo then
		bgA = math.clamp(p / 0.42, 0, 1)
		contentA = math.clamp((p - 0.52) / 0.48, 0, 1)
		logoA = 0
		if p > 0.04 and p < 0.96 then
			if p < 0.42 then
				logoA = math.clamp((p - 0.04) / 0.34, 0, 1)
			elseif p <= 0.58 then
				logoA = 1
			else
				logoA = math.clamp(1 - (p - 0.58) / 0.36, 0, 1)
			end
		end
	else
		local eased = 1 - (1 - p) * (1 - p)
		bgA = eased
		contentA = eased
		logoA = 0
	end

	if self.LogoMain and self.LogoShadow then
		local baseSz = self._BaseLogoTextSize or 68
		local sz = math.floor(baseSz * (0.86 + 0.16 * p))
		self.LogoMain.TextSize = sz
		self.LogoShadow.TextSize = sz
	end

	local finished = (self.IsOpen and p >= 1) or (not self.IsOpen and p <= 0)
	if finished then
		local finalList = self._AnimList
		if self._FadeDirty then
			self._FadeDirty = nil
			local full = Library:CollectVisibleFades(self)
			finalList = (not self.IsOpen) and finalList or full
		end
		if self.IsOpen and p >= 1 then
			finalList = finalList or Library:CollectVisibleFades(self)
		end
		if finalList then
			Library:ApplyPanelAlpha(self, bgA, contentA, logoA, nil, finalList)
		else
			self._BgAlpha = bgA
			self._WellAlpha = bgA
			self._ContentAlpha = contentA
			self._LogoAlpha = logoA
		end
		self._AnimList = nil
		self._FadeEpoch = (self._FadeEpoch or 0) + 1
		if self._TabView and self._TabView.ActiveTab then
			self._TabView.ActiveTab._SyncedAlpha = contentA
			self._TabView.ActiveTab._SyncedEpoch = self._FadeEpoch
		end
	else
		self._AnimList = self._AnimList or Library:CollectVisibleFades(self)
		Library:ApplyPanelAlpha(self, bgA, contentA, logoA, nil, self._AnimList)
	end

	if self.SlideOffset ~= 0 then
		local slideP = 1 - (1 - p) * (1 - p)
		local offsetX = math.floor((1 - slideP) * self.SlideOffset)
		self.Frame.Position = UDim2.fromOffset(self._BasePos.X + offsetX, self._BasePos.Y)
	end

	if finished then
		self._Animating = false
		if self.IsOpen and self._SantaHat and Library.ThemeSettings.SantaHat == true then
			local hat = self._SantaHat
			if hat.Image == "" then
				local hatAsset = Library:ResolveSantaHatAsset()
				if hatAsset then
					hat.Image = hatAsset
				end
			end
			if hat.Image ~= "" then
				hat.Visible = true
				hat.ImageTransparency = 0
				local rec = self._FadeMap and self._FadeMap[hat]
				if rec and rec._AL then
					rec._AL[1] = 0
				end
				if hat.IsLoaded then
					if not hat:GetAttribute("_HatComposited") then
						hat:SetAttribute("_HatComposited", true)
						hat.Visible = false
						hat.Visible = true
					end
				else
					Library:RefreshSantaHatVisual(hat, self)
				end
			end
		end
		if not self.IsOpen then
			self.Frame.Visible = false
			if self.OnHidden then
				self.OnHidden()
			end
		end
	end
end)

function Library:CreateWindowShell(opts)
	self:InitRoot()
	opts = opts or {}
	local size = opts.Size or Vector2.new(638, 632)
	local startPos = opts.Position
	if not startPos then
		local vp = self:GetViewportSize()
		local minY = math.max(56, GuiInset + 48)
		startPos = Vector2.new(
			math.floor((vp.X - size.X) * 0.5),
			math.max(minY, math.floor((vp.Y - size.Y) * 0.5) + 16)
		)
	end

	local outer, inner, fill, grad = self:CreateBox(self.WindowLayer, {
		Name = opts.Name or "Window",
		Size = UDim2.fromOffset(size.X, size.Y),
		Position = UDim2.fromOffset(startPos.X, startPos.Y),
		TopKey = "container top",
		BottomKey = "container bottom",
		ZIndex = opts.ZIndex or 12,
		ClipsDescendants = false,
	})

	local glowActive = self.ThemeSettings.GlowEnabled and (self.ThemeSettings.GlowAmount or 0) > 0.001
	local glowImg = self:Create("ImageLabel", {
		Name = "GlowEffect",
		Image = "rbxassetid://18245826428",
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 60, 60),
		ImageTransparency = glowActive and (1 - self.ThemeSettings.GlowAmount) or 1,
		BackgroundTransparency = 1,
		Visible = glowActive,
		Size = UDim2.new(1, 36, 1, 36),
		Position = UDim2.new(0, -18, 0, -18),
		ZIndex = (opts.ZIndex or 12) - 1,
	}, outer)
	self:RegisterTheme(glowImg, "ImageColor3", "accent")

	local shell = {
		Frame = outer,
		Inner = inner,
		Fill = fill,
		Gradient = grad,
		GlowImage = glowImg,
		Size = size,
		FitContent = opts.FitContent == true,
		_DesignHeight = size.Y,
		IsOpen = opts.DefaultOpen ~= false,
		_Progress = (opts.DefaultOpen ~= false) and 1 or 0,
		_BgAlpha = (opts.DefaultOpen ~= false) and 1 or 0,
		_WellAlpha = (opts.DefaultOpen ~= false) and 1 or 0,
		_ContentAlpha = (opts.DefaultOpen ~= false) and 1 or 0,
		_LogoAlpha = 0,
		_Dragging = false,
		_FadeMap = {},
		_FadeList = {},
		_FadeEpoch = 0,
		UseOpeningLogo = opts.UseOpeningLogo == true,
		OnStateChanged = opts.OnStateChanged,
		OnMoved = opts.OnMoved,
		OnResized = opts.OnResized,
		OnDragStart = opts.OnDragStart,
		OnDragStep = opts.OnDragStep,
		OnDragEnd = opts.OnDragEnd,
		SlideOffset = opts.SlideOffset or 0,
		Title = opts.Title,
		_BasePos = startPos,
		_Animating = false,
	}

	outer.Visible = shell.IsOpen

	self:RegisterFade(shell, outer, "bg")
	self:RegisterFade(shell, inner, "bg")
	self:RegisterFade(shell, fill, "bg")
	self:RegisterFade(shell, glowImg, "bg")

	local header = self:Create("Frame", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 26),
		BackgroundTransparency = 1,
		ZIndex = (opts.ZIndex or 12) + 2,
	}, fill)

	local closeBtn, closeDiagA, closeDiagB, syncCloseTint, closeHovered, closePressed
	local closeBaseGrey = Color3.fromRGB(138, 138, 138)
	local closeActiveWhite = Color3.fromRGB(255, 255, 255)
	if opts.OnClose then
		closeBtn = self:Create("TextButton", {
			Name = "CloseButton",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, opts.OnSearch and -26 or -8, 0.5, 0),
			Size = UDim2.fromOffset(12, 12),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = (opts.ZIndex or 12) + 3,
		}, header)
		closeDiagA = self:Create("Frame", {
			Name = "CloseDiagA",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(9, 1.5),
			Rotation = 45,
			BackgroundColor3 = closeBaseGrey,
			BorderSizePixel = 0,
			ZIndex = (opts.ZIndex or 12) + 3,
		}, closeBtn)
		closeDiagB = self:Create("Frame", {
			Name = "CloseDiagB",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(9, 1.5),
			Rotation = -45,
			BackgroundColor3 = closeBaseGrey,
			BorderSizePixel = 0,
			ZIndex = (opts.ZIndex or 12) + 3,
		}, closeBtn)
		for _, obj in ipairs({ closeBtn, closeDiagA, closeDiagB }) do
			self:RegisterFade(shell, obj, "content")
		end
		closeHovered = false
		closePressed = false
		syncCloseTint = function(fast)
			local target = (closeHovered or closePressed) and closeActiveWhite or closeBaseGrey
			local info = TweenInfo.new(fast and 0.08 or 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			self:Tween(closeDiagA, info, { BackgroundColor3 = target })
			self:Tween(closeDiagB, info, { BackgroundColor3 = target })
		end
		closeBtn.MouseEnter:Connect(function()
			closeHovered = true
			syncCloseTint(false)
		end)
		closeBtn.MouseLeave:Connect(function()
			closeHovered = false
			closePressed = false
			syncCloseTint(false)
		end)
		closeBtn.MouseButton1Down:Connect(function()
			closePressed = true
			syncCloseTint(true)
		end)
		closeBtn.MouseButton1Up:Connect(function()
			closePressed = false
			syncCloseTint(false)
		end)
		closeBtn.MouseButton1Click:Connect(function()
			closePressed = true
			syncCloseTint(true)
			opts.OnClose()
		end)
		shell._ResetCloseTint = function()
			closeHovered = false
			closePressed = false
			if closeDiagA then
				closeDiagA.BackgroundColor3 = closeBaseGrey
			end
			if closeDiagB then
				closeDiagB.BackgroundColor3 = closeBaseGrey
			end
		end
	end

	local titleX = (opts.Name == "MainWindow" and self.ThemeSettings.SantaHat == true) and 28 or 8
	local titleStr = opts.Title or "columba.cc"
	local titleLabel
	if opts.AnimatedTitle then
		titleLabel = self:CreateWavyTitle(header, {
			Name = "AnimatedTitle",
			Position = UDim2.fromOffset(titleX, 4),
			Text = titleStr,
			TextSize = self.ThemeSettings.TextSize,
			ZIndex = (opts.ZIndex or 12) + 2,
			Shell = shell,
		})
	else
		titleLabel = self:Create("TextLabel", {
			Name = "Title",
			Position = UDim2.fromOffset(titleX, 0),
			Size = UDim2.new(0.65, -titleX, 1, 0),
			BackgroundTransparency = 1,
			Text = titleStr,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = self.ThemeSettings.TextSize,
			ZIndex = (opts.ZIndex or 12) + 2,
		}, header)
		self:RegisterTheme(titleLabel, "TextColor3", "active text")
		self:RegisterFontTarget(titleLabel)
		self:RegisterFade(shell, titleLabel, "content")
	end

	local rightLabel
	if opts.RightText and opts.RightText ~= "" then
		rightLabel = self:Create("TextLabel", {
			Name = "RightTitle",
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -8, 0, 0),
			Size = UDim2.new(0.35, -8, 1, 0),
			BackgroundTransparency = 1,
			Text = opts.RightText,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = self.ThemeSettings.TextSize,
			ZIndex = (opts.ZIndex or 12) + 2,
		}, header)
		self:RegisterTheme(rightLabel, "TextColor3", "active text")
		self:RegisterFontTarget(rightLabel)
		self:RegisterFade(shell, rightLabel, "content")
	end

	if rightLabel and opts.OnClose and not opts.OnSearch then
		rightLabel.Position = UDim2.new(1, -26, 0, 0)
	end

	if opts.OnSearch then
		if rightLabel then
			rightLabel.Position = UDim2.new(1, opts.OnClose and -44 or -28, 0, 0)
		end
		local searchBtn = self:Create("TextButton", {
			Name = "SearchButton",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = (opts.ZIndex or 12) + 3,
		}, header)
		local lens = self:Create("Frame", {
			Position = UDim2.fromOffset(2, 2),
			Size = UDim2.fromOffset(7, 7),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, searchBtn)
		self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, lens)
		local ring = self:Create("UIStroke", { Thickness = 1.3 }, lens)
		local handle = self:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(10.5, 10.5),
			Size = UDim2.fromOffset(5, 2),
			Rotation = 45,
			BorderSizePixel = 0,
		}, searchBtn)
		self:RegisterTheme(ring, "Color", "active text")
		self:RegisterTheme(handle, "BackgroundColor3", "active text")
		for _, obj in ipairs({ searchBtn, lens, ring, handle }) do
			self:RegisterFade(shell, obj, "content")
		end
		local function tint(key)
			local info = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			self:Tween(ring, info, { Color = self.Theme[key] })
			self:Tween(handle, info, { BackgroundColor3 = self.Theme[key] })
		end
		searchBtn.MouseEnter:Connect(function()
			tint("accent")
		end)
		searchBtn.MouseLeave:Connect(function()
			tint("active text")
		end)
		searchBtn.MouseButton1Click:Connect(opts.OnSearch)
	end

	local accentOuter, accentBar = self:CreateAccentLine(
		fill,
		UDim2.fromOffset(6, 25),
		UDim2.new(1, -12, 0, 4),
		(opts.ZIndex or 12) + 2,
		true
	)
	self:RegisterFade(shell, accentOuter, "content")
	self:RegisterFade(shell, accentBar, "content")

	local wellOuter, wellInner, wellFill, contentHolder
	if opts.Tabbed then
		contentHolder = self:Create("Frame", {
			Name = "Body",
			Position = UDim2.fromOffset(6, 33),
			Size = UDim2.new(1, -12, 1, -39),
			BackgroundTransparency = 1,
			ZIndex = (opts.ZIndex or 12) + 1,
		}, fill)
	else
		wellOuter, wellInner, wellFill = self:CreateBox(fill, {
			Name = "ContentWell",
			Position = UDim2.fromOffset(6, 33),
			Size = UDim2.new(1, -12, 1, -39),
			TopKey = function(t)
				return t["child bottom"]:Lerp(t["container top"], 0.35)
			end,
			BottomKey = "child bottom",
			ZIndex = (opts.ZIndex or 12) + 1,
		})
		self:RegisterFade(shell, wellOuter, "bg")
		self:RegisterFade(shell, wellInner, "bg")
		self:RegisterFade(shell, wellFill, "bg")

		contentHolder = self:Create("Frame", {
			Name = "Content",
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = (opts.ZIndex or 12) + 2,
		}, wellFill)
	end

	local logoHolder, logoMain, logoShadow
	if opts.UseOpeningLogo then
		local logoSize = math.clamp(math.floor(math.min(size.X, size.Y) * 0.22), 54, 96)
		local logoTextSize = math.floor(logoSize * 0.82)
		logoHolder, logoMain, logoShadow = self:CreateLogoGlyph(fill, {
			Name = "CenterLogo",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Width = logoSize,
			Height = logoSize,
			TextSize = logoTextSize,
			Letter = "C",
			ZIndex = (opts.ZIndex or 12) + 6,
		})
		logoHolder:SetAttribute("NoAutoFade", true)
		logoMain:SetAttribute("NoAutoFade", true)
		logoShadow:SetAttribute("NoAutoFade", true)
		self:RegisterFade(shell, logoMain, "logo")
		self:RegisterFade(shell, logoShadow, "logo")
		shell.LogoGlyph = logoHolder
		shell.LogoMain = logoMain
		shell.LogoShadow = logoShadow
		shell._BaseLogoTextSize = logoTextSize
	end

	shell.Header = header
	shell.TitleLabel = titleLabel
	shell.RightLabel = rightLabel
	shell.Content = contentHolder
	shell.WellFill = wellFill
	shell._HeaderControls = {}

	if opts.Name == "MainWindow" or opts.Name == "ThemeManagerWindow" or opts.Name == "EspPreviewWindow" then
		local snowZ = (opts.ZIndex or 12) + 5
		local snowLayer = self:Create("Frame", {
			Name = "ChristmasSnowLayer",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Active = false,
			Visible = self.ThemeSettings.SnowEffect == true,
			ZIndex = snowZ,
		}, fill)
		snowLayer:SetAttribute("NoAutoFade", true)
		local flakes = {}
		local flakeCount = (opts.Name == "MainWindow") and 30 or 12
		local rng = Random.new(opts.Name == "MainWindow" and 1225 or (opts.Name == "ThemeManagerWindow" and 1226 or 1227))
		for fi = 1, flakeCount do
			local tier = (fi <= math.floor(flakeCount * 0.38)) and 1 or ((fi <= math.floor(flakeCount * 0.80)) and 2 or 3)
			local sz = (tier == 1) and 2 or ((tier == 2) and 3 or 4)
			local startX = rng:NextNumber(0.01, 0.99)
			local startY = rng:NextNumber(-0.04, 0.99)
			local baseAlpha = (tier == 1) and rng:NextNumber(0.20, 0.34)
				or ((tier == 2) and rng:NextNumber(0.34, 0.52) or rng:NextNumber(0.46, 0.66))
			local col = (tier == 1) and Color3.fromRGB(196, 226, 255)
				or ((tier == 2) and Color3.fromRGB(240, 248, 255) or Color3.fromRGB(255, 255, 255))
			local dot = self:Create("Frame", {
				Name = "Flake" .. fi,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(startX, startY),
				Size = UDim2.fromOffset(sz, sz),
				BackgroundColor3 = col,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Active = false,
				ZIndex = snowZ,
			}, snowLayer)
			dot:SetAttribute("NoAutoFade", true)
			self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
			local halo = nil
			if tier == 3 then
				halo = self:Create("Frame", {
					Name = "Halo",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(sz + 5, sz + 5),
					BackgroundColor3 = Color3.fromRGB(215, 238, 255),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Active = false,
					ZIndex = snowZ,
				}, dot)
				halo:SetAttribute("NoAutoFade", true)
				self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, halo)
			end
			flakes[fi] = {
				Obj = dot,
				Halo = halo,
				X = startX,
				Y = startY,
				SpeedY = (tier == 1) and rng:NextNumber(0.032, 0.058)
					or ((tier == 2) and rng:NextNumber(0.062, 0.102) or rng:NextNumber(0.105, 0.155)),
				WindX = (tier == 1) and rng:NextNumber(0.004, 0.010)
					or ((tier == 2) and rng:NextNumber(0.010, 0.020) or rng:NextNumber(0.016, 0.030)),
				SwayAmp = (tier == 1) and rng:NextNumber(0.008, 0.018) or rng:NextNumber(0.014, 0.032),
				SwayFreq = rng:NextNumber(0.8, 1.9),
				Phase = rng:NextNumber(0, math.pi * 2),
				BaseAlpha = baseAlpha,
			}
		end
		shell._SnowLayer = snowLayer
		shell._SnowFlakes = flakes
	end

	if opts.Name == "MainWindow" then
		local frostRim = self:Create("Frame", {
			Name = "ChristmasFrostRim",
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Color3.fromHex("DCF2FF"),
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
			Active = false,
			Visible = self.ThemeSettings.SnowEffect == true,
			ZIndex = (opts.ZIndex or 12) + 4,
		}, fill)
		frostRim:SetAttribute("NoAutoFade", true)
		self:Create("UIGradient", {
			Rotation = 0,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.92),
				NumberSequenceKeypoint.new(0.18, 0.35),
				NumberSequenceKeypoint.new(0.5, 0.18),
				NumberSequenceKeypoint.new(0.82, 0.35),
				NumberSequenceKeypoint.new(1, 0.92),
			}),
		}, frostRim)
		shell._FrostRim = frostRim

		local hatAsset = self:ResolveSantaHatAsset()
		local hatImg = self:Create("ImageLabel", {
			Name = "SantaHat",
			Position = UDim2.fromOffset(-22, -25),
			Size = UDim2.fromOffset(54, 40),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = hatAsset or "",
			ImageColor3 = Color3.new(1, 1, 1),
			ImageTransparency = 0,
			ScaleType = Enum.ScaleType.Fit,
			Active = false,
			Visible = (self.ThemeSettings.SantaHat == true) and (hatAsset ~= nil),
			ZIndex = (opts.ZIndex or 12) + 12,
		}, outer)
		hatImg:SetAttribute("NoAutoFade", true)
		self:RegisterFade(shell, hatImg, "bg")
		shell._SantaHat = hatImg
		shell._DefaultTitleX = 8
		shell._HatTitleX = 28
		if not hatAsset and titleLabel then
			titleLabel.Position = UDim2.fromOffset(8, titleLabel.Position.Y.Offset)
		elseif self.ThemeSettings.SantaHat == true then
			self:RefreshSantaHatVisual(hatImg, shell)
		end
	end

	self:AddConnection(fill.DescendantAdded, function(desc)
		if desc == logoHolder or desc == logoMain or desc == logoShadow or desc == outer or desc == inner or desc == fill or desc == glowImg or desc == wellOuter or desc == wellInner or desc == wellFill then
			return
		end
		if desc:GetAttribute("NoAutoFade") then
			return
		end
		self:RegisterFade(shell, desc, "content")
	end)

	if opts.Draggable ~= false then
		local dragStart
		local startPosVec

		self:AddConnection(header.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				if shell._HeaderControls and #shell._HeaderControls > 0 then
					local mp = self:GetMouseLocation()
					for _, ctrl in ipairs(shell._HeaderControls) do
						if ctrl and ctrl.Parent and ctrl.Visible then
							local ap, as = ctrl.AbsolutePosition, ctrl.AbsoluteSize
							if mp.X >= ap.X and mp.X <= ap.X + as.X and mp.Y >= ap.Y and mp.Y <= ap.Y + as.Y then
								return
							end
						end
					end
				end
				self:CloseAllPopups()
				shell._Dragging = true
				dragStart = self:GetMouseLocation()
				startPosVec = Vector2.new(outer.Position.X.Offset, outer.Position.Y.Offset)
				if shell.OnDragStart then
					shell.OnDragStart()
				end
				self:BeginDrag(function()
					if shell._Dragging then
						local cur = self:GetMouseLocation()
						local delta = cur - dragStart
						shell._PendingDragPos = Vector2.new(math.floor(startPosVec.X + delta.X), math.floor(startPosVec.Y + delta.Y))
						self._PendingDragShell = shell
					end
				end, function()
					if shell._Dragging then
						shell._Dragging = false
						local pPos = shell._PendingDragPos
						if pPos then
							shell._PendingDragPos = nil
							if self._PendingDragShell == shell and not shell._PendingResize then
								self._PendingDragShell = nil
							end
							shell._BasePos = pPos
							outer.Position = UDim2.fromOffset(pPos.X, pPos.Y)
							if shell.OnMoved then
								shell.OnMoved(pPos)
							end
						end
						if shell.OnDragEnd then
							shell.OnDragEnd(shell._BasePos)
						end
					end
				end)
			end
		end)
	end

	if opts.Resizable then
		local minSz = opts.MinSize or Vector2.new(440, 340)
		local resizeBtn = self:Create("TextButton", {
			Name = "ResizeGrip",
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -1, 1, -1),
			Size = UDim2.fromOffset(14, 14),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = (opts.ZIndex or 12) + 8,
		}, fill)

		local gripDots = {}
		local dotCoords = {
			{ 9, 1 },
			{ 5, 5 }, { 9, 5 },
			{ 1, 9 }, { 5, 9 }, { 9, 9 },
		}
		for _, pt in ipairs(dotCoords) do
			local dot = self:Create("Frame", {
				Position = UDim2.fromOffset(pt[1], pt[2]),
				Size = UDim2.fromOffset(2, 2),
				BorderSizePixel = 0,
				ZIndex = (opts.ZIndex or 12) + 9,
			}, resizeBtn)
			table.insert(gripDots, dot)
		end

		local resizing = false
		local resizeHover = false
		local resizeStart
		local startSz

		local function syncGripColor()
			local target = (resizing or resizeHover) and self.Theme["accent"] or self.Theme["separator"]
			for _, d in ipairs(gripDots) do
				self:Tween(d, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundColor3 = target,
				})
			end
		end
		syncGripColor()

		for _, d in ipairs(gripDots) do
			table.insert(self.ThemeRegistry, {
				Object = d,
				Property = "BackgroundColor3",
				Key = function(t)
					return (resizing or resizeHover) and t["accent"] or t["separator"]
				end,
			})
		end

		resizeBtn.MouseEnter:Connect(function()
			resizeHover = true
			syncGripColor()
		end)
		resizeBtn.MouseLeave:Connect(function()
			resizeHover = false
			syncGripColor()
		end)

		shell._ApplyResize = function(_, cur)
			local delta = cur - resizeStart
			local vp = self:GetViewportSize()
			local maxW = math.max(minSz.X, math.floor(vp.X - shell._BasePos.X - 8))
			local maxH = math.max(minSz.Y, math.floor(vp.Y - shell._BasePos.Y - 8))
			local newW = math.clamp(math.floor(startSz.X + delta.X), minSz.X, maxW)
			local minH = minSz.Y
			local fitH = shell.FitContent and shell._FitHeight
			if fitH then
				maxH = math.min(maxH, fitH)
				minH = math.min(minH, maxH)
			end
			local newH = math.clamp(math.floor(startSz.Y + delta.Y), minH, maxH)
			if fitH then
				shell._UserHeight = newH < fitH and newH or math.huge
			end
			shell.Size = Vector2.new(newW, newH)
			outer.Size = UDim2.fromOffset(newW, newH)
			if shell.LogoGlyph then
				local ls = math.clamp(math.floor(math.min(newW, newH) * 0.22), 54, 96)
				shell.LogoGlyph.Size = UDim2.fromOffset(ls, ls)
				shell._BaseLogoTextSize = math.floor(ls * 0.82)
			end
			if shell.OnMoved then
				shell.OnMoved(shell._BasePos)
			end
			if shell.OnResized then
				shell.OnResized(shell.Size)
			end
		end

		self:AddConnection(resizeBtn.MouseButton1Down, function()
			self:CloseAllPopups()
			resizing = true
			resizeStart = self:GetMouseLocation()
			startSz = shell.Size
			syncGripColor()
			self:BeginDrag(function()
				if resizing then
					shell._PendingResize = self:GetMouseLocation()
					self._PendingDragShell = shell
				end
			end, function()
				if resizing then
					resizing = false
					local pRes = shell._PendingResize
					shell._PendingResize = nil
					if self._PendingDragShell == shell and not shell._PendingDragPos then
						self._PendingDragShell = nil
					end
					if pRes then
						shell:_ApplyResize(pRes)
					end
					syncGripColor()
				end
			end)
		end)
	end

	function shell:SetVisible(state)
		state = not not state
		if self.IsOpen == state and not self._Animating then
			return
		end
		self.IsOpen = state
		if state then
			self.Frame.Visible = true
			if self._SantaHat and Library.ThemeSettings.SantaHat == true then
				if self._SantaHat.Image == "" then
					local hatAsset = Library:ResolveSantaHatAsset()
					if hatAsset then
						self._SantaHat.Image = hatAsset
					end
				end
				if self._SantaHat.Image ~= "" then
					self._SantaHat.Visible = true
					Library:RefreshSantaHatVisual(self._SantaHat, self)
				end
			end
		else
			Library:CloseAllPopups()
		end
		self._Animating = true
		self._SkipFrame = true
		self._AnimList = nil
		if self.OnStateChanged then
			self.OnStateChanged(state)
		end
	end

	function shell:Toggle()
		self:SetVisible(not self.IsOpen)
	end

	shell.StepAnimation = StepWindowAnimation

	table.insert(self.Windows, shell)
	return shell
end

local KeyDisplayNames = {
	[Enum.KeyCode.RightShift] = "rshift",
	[Enum.KeyCode.LeftShift] = "lshift",
	[Enum.KeyCode.RightControl] = "rctrl",
	[Enum.KeyCode.LeftControl] = "lctrl",
	[Enum.KeyCode.RightAlt] = "ralt",
	[Enum.KeyCode.LeftAlt] = "lalt",
	[Enum.KeyCode.Backspace] = "back",
	[Enum.KeyCode.Return] = "enter",
	[Enum.KeyCode.Space] = "space",
	[Enum.KeyCode.Tab] = "tab",
	[Enum.KeyCode.CapsLock] = "caps",
	[Enum.KeyCode.Insert] = "ins",
	[Enum.KeyCode.Delete] = "del",
	[Enum.KeyCode.Home] = "home",
	[Enum.KeyCode.End] = "end",
	[Enum.KeyCode.PageUp] = "pgup",
	[Enum.KeyCode.PageDown] = "pgdn",
	[Enum.UserInputType.MouseButton1] = "mb1",
	[Enum.UserInputType.MouseButton2] = "mb2",
	[Enum.UserInputType.MouseButton3] = "mb3",
}

local function FormatKeyName(key)
	if not key or key == Enum.KeyCode.Unknown or key == "None" or key == "none" then
		return "none"
	end
	if KeyDisplayNames[key] then
		return KeyDisplayNames[key]
	end
	if typeof(key) == "EnumItem" then
		return string.lower(key.Name)
	end
	return string.lower(tostring(key))
end

local KeyInputAliases = {
	mb1 = Enum.UserInputType.MouseButton1,
	mousebutton1 = Enum.UserInputType.MouseButton1,
	m1 = Enum.UserInputType.MouseButton1,
	lmb = Enum.UserInputType.MouseButton1,
	mb2 = Enum.UserInputType.MouseButton2,
	mousebutton2 = Enum.UserInputType.MouseButton2,
	m2 = Enum.UserInputType.MouseButton2,
	rmb = Enum.UserInputType.MouseButton2,
	mb3 = Enum.UserInputType.MouseButton3,
	mousebutton3 = Enum.UserInputType.MouseButton3,
	m3 = Enum.UserInputType.MouseButton3,
	mmb = Enum.UserInputType.MouseButton3,
	rshift = Enum.KeyCode.RightShift,
	lshift = Enum.KeyCode.LeftShift,
	rctrl = Enum.KeyCode.RightControl,
	lctrl = Enum.KeyCode.LeftControl,
	ralt = Enum.KeyCode.RightAlt,
	lalt = Enum.KeyCode.LeftAlt,
}

local function ResolveKeyInput(val)
	if not val or val == "None" or val == "none" then
		return nil
	end
	if typeof(val) == "EnumItem" then
		if val == Enum.KeyCode.Unknown then
			return nil
		end
		return val
	end
	local s = tostring(val)
	local low = string.lower(s)
	if KeyInputAliases[low] then
		return KeyInputAliases[low]
	end
	if Enum.KeyCode[s] and Enum.KeyCode[s] ~= Enum.KeyCode.Unknown then
		return Enum.KeyCode[s]
	end
	if Enum.UserInputType[s] then
		return Enum.UserInputType[s]
	end
	for _, item in ipairs(Enum.KeyCode:GetEnumItems()) do
		if item ~= Enum.KeyCode.Unknown and string.lower(item.Name) == low then
			return item
		end
	end
	for _, item in ipairs(Enum.UserInputType:GetEnumItems()) do
		if string.lower(item.Name) == low then
			return item
		end
	end
	return nil
end

function Library:OpenColorPickerPopup(anchorBtn, initialColor, initialAlpha, hasAlpha, onChanged)
	self:CloseAllPopups()
	local h, s, v = Color3.toHSV(initialColor or Color3.new(1, 1, 1))
	local curAlpha = initialAlpha or 0

	local width = hasAlpha and 212 or 194
	local height = 198
	local vp = self:GetViewportSize()
	local scale = (self.ScaleObj and self.ScaleObj.Scale) or 1
	local absPos = self:GetScreenPos(anchorBtn)
	local absSize = anchorBtn.AbsoluteSize / scale
	local px = math.clamp(absPos.X + absSize.X - width, 8, vp.X - width - 8)
	local openUp = (absPos.Y + absSize.Y + 4 + height > vp.Y - 8)
	local py = openUp and math.max(height + 8, absPos.Y - 4) or (absPos.Y + absSize.Y + 4)

	local outer, inner, fill = self:CreateBox(self.PopupLayer, {
		Name = "ColorPickerPopup",
		AnchorPoint = openUp and Vector2.new(0, 1) or Vector2.new(0, 0),
		Position = UDim2.fromOffset(px, py),
		Size = UDim2.fromOffset(width, height),
		TopKey = "container top",
		BottomKey = "container bottom",
		InnerBorderKey = "accent",
		ZIndex = 60,
		ClipsDescendants = true,
	})
	outer.Active = true
	inner.Active = true
	fill.Active = true

	self:Create("TextButton", {
		Name = "PopupBlocker",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 60,
	}, fill)

	local svOuter = self:Create("Frame", {
		Position = UDim2.fromOffset(8, 8),
		Size = UDim2.fromOffset(152, 136),
		BorderSizePixel = 0,
		ZIndex = 61,
	}, fill)
	self:RegisterTheme(svOuter, "BackgroundColor3", "outer border")

	local svHue = self:Create("Frame", {
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 62,
	}, svOuter)

	local svWhite = self:Create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 63,
	}, svHue)
	self:Create("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, svWhite)

	local svBlack = self:Create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		ZIndex = 64,
	}, svHue)
	self:Create("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0),
		}),
	}, svBlack)

	local svCursor = self:Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(s, 1 - v),
		Size = UDim2.fromOffset(6, 6),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 1,
		ZIndex = 65,
	}, svHue)

	local svBtn = self:Create("TextButton", {
		Name = "SVHitbox",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 66,
	}, svHue)

	local hueOuter = self:Create("Frame", {
		Position = UDim2.fromOffset(166, 8),
		Size = UDim2.fromOffset(16, 136),
		BorderSizePixel = 0,
		ZIndex = 61,
	}, fill)
	self:RegisterTheme(hueOuter, "BackgroundColor3", "outer border")

	local hueBar = self:Create("Frame", {
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 62,
	}, hueOuter)
	self:Create("UIGradient", {
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
			ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
			ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
			ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
			ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
		}),
	}, hueBar)

	local hueCursor = self:Create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, h),
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 1,
		ZIndex = 64,
	}, hueBar)

	local hueBtn = self:Create("TextButton", {
		Name = "HueHitbox",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 66,
	}, hueBar)

	local alphaBar, alphaGrad, alphaCursor, alphaBtn
	if hasAlpha then
		local alphaOuter = self:Create("Frame", {
			Position = UDim2.fromOffset(186, 8),
			Size = UDim2.fromOffset(14, 136),
			BorderSizePixel = 0,
			ZIndex = 61,
		}, fill)
		self:RegisterTheme(alphaOuter, "BackgroundColor3", "outer border")

		alphaBar = self:Create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			ZIndex = 62,
		}, alphaOuter)
		alphaGrad = self:Create("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(Color3.fromHSV(h, s, v), Color3.fromRGB(15, 15, 15)),
		}, alphaBar)

		alphaCursor = self:Create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromScale(0, curAlpha),
			Size = UDim2.new(1, 0, 0, 2),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			BorderSizePixel = 1,
			ZIndex = 64,
		}, alphaBar)

		alphaBtn = self:Create("TextButton", {
			Name = "AlphaHitbox",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Active = true,
			ZIndex = 66,
		}, alphaBar)
	end

	local hexOuter, _, hexFill = self:CreateBox(fill, {
		Position = UDim2.fromOffset(8, 150),
		Size = UDim2.new(1, -68, 0, 18),
		TopKey = "child bottom",
		BottomKey = "child top",
		ZIndex = 61,
		ClipsDescendants = true,
	})
	hexFill.ClipsDescendants = true
	local hexBox = self:Create("TextBox", {
		Size = UDim2.new(1, -8, 1, 0),
		Position = UDim2.fromOffset(4, 0),
		BackgroundTransparency = 1,
		Text = "#" .. Color3.fromHSV(h, s, v):ToHex(),
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		ZIndex = 62,
	}, hexFill)
	self:RegisterTheme(hexBox, "TextColor3", "active text")
	self:RegisterFontTarget(hexBox)

	local previewBox = self:Create("Frame", {
		Position = UDim2.new(1, -54, 0, 150),
		Size = UDim2.fromOffset(46, 18),
		BackgroundColor3 = Color3.fromHSV(h, s, v),
		BorderColor3 = self.Theme["outer border"],
		BorderSizePixel = 1,
		ZIndex = 62,
	}, fill)

	local function buildPopupButton(text, pos, sz)
		local bOuter, bInner, bFill, bGrad = self:CreateBox(fill, {
			Position = pos,
			Size = sz,
			TopKey = "child top",
			BottomKey = "child bottom",
			ZIndex = 61,
		})
		local bLbl = self:Create("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = text,
			TextSize = self.ThemeSettings.TextSize,
			ZIndex = 62,
		}, bFill)
		self:RegisterTheme(bLbl, "TextColor3", "active text")
		self:RegisterFontTarget(bLbl)

		local bBtn = self:Create("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Active = true,
			ZIndex = 63,
		}, bOuter)

		local hovering = false
		local function setHover(st)
			hovering = st
			local targetBorder = st and self.Theme["inner border"]:Lerp(self.Theme["accent"], 0.65) or self.Theme["inner border"]
			local targetText = st and self.Theme["active text"] or self.Theme["hover text"]
			local targetTop = st and self.Theme["active tab top"]:Lerp(self.Theme["accent"], 0.14) or self.Theme["child top"]
			local targetBot = st and self.Theme["active tab bottom"]:Lerp(self.Theme["accent"], 0.08) or self.Theme["child bottom"]
			self:Tween(bInner, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = targetBorder,
			})
			self:Tween(bLbl, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				TextColor3 = targetText,
			})
			bGrad.Color = ColorSequence.new(targetTop, targetBot)
		end

		bBtn.MouseEnter:Connect(function()
			setHover(true)
		end)
		bBtn.MouseLeave:Connect(function()
			setHover(false)
		end)
		bBtn.MouseButton1Down:Connect(function()
			bInner.BackgroundColor3 = self.Theme["accent"]
			bGrad.Color = ColorSequence.new(
				self.Theme["active tab top"]:Lerp(self.Theme["accent"], 0.25),
				self.Theme["active tab bottom"]:Lerp(self.Theme["accent"], 0.18)
			)
		end)
		bBtn.MouseButton1Up:Connect(function()
			setHover(hovering)
		end)

		return bBtn, bLbl, setHover, function()
			return hovering
		end
	end

	local copyBtn, copyLbl, copySetHover, copyIsHovering = buildPopupButton("copy", UDim2.fromOffset(8, 172), UDim2.new(0.5, -10, 0, 17))
	local pasteBtn, pasteLbl, pasteSetHover, pasteIsHovering = buildPopupButton("paste", UDim2.new(0.5, 2, 0, 172), UDim2.new(0.5, -10, 0, 17))

	local function applyColor(updateHex)
		local col = Color3.fromHSV(h, s, v)
		svHue.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		svCursor.Position = UDim2.fromScale(s, 1 - v)
		hueCursor.Position = UDim2.fromScale(0, h)
		previewBox.BackgroundColor3 = col
		if alphaGrad and alphaCursor then
			alphaGrad.Color = ColorSequence.new(col, Color3.fromRGB(15, 15, 15))
			alphaCursor.Position = UDim2.fromScale(0, curAlpha)
		end
		if updateHex ~= false and not hexBox:IsFocused() then
			hexBox.Text = "#" .. col:ToHex()
		end
		if onChanged then
			onChanged(col, curAlpha)
		end
	end

	local draggingSV, draggingHue, draggingAlpha = false, false, false

	local function updateFromInput(pos)
		local scaleVal = (self.ScaleObj and self.ScaleObj.Scale) or 1
		local mx = pos.X / scaleVal
		local my = pos.Y / scaleVal
		if draggingSV then
			local p = self:GetScreenPos(svHue)
			local sz = svHue.AbsoluteSize / scaleVal
			s = math.clamp((mx - p.X) / math.max(1, sz.X), 0, 1)
			v = 1 - math.clamp((my - p.Y) / math.max(1, sz.Y), 0, 1)
			applyColor(true)
		elseif draggingHue then
			local p = self:GetScreenPos(hueBar)
			local sz = hueBar.AbsoluteSize / scaleVal
			h = math.clamp((my - p.Y) / math.max(1, sz.Y), 0, 0.999)
			applyColor(true)
		elseif draggingAlpha and alphaBar then
			local p = self:GetScreenPos(alphaBar)
			local sz = alphaBar.AbsoluteSize / scaleVal
			curAlpha = math.clamp((my - p.Y) / math.max(1, sz.Y), 0, 1)
			applyColor(true)
		end
	end

	local conns = {}
	local function pickerMove()
		if draggingSV or draggingHue or draggingAlpha then
			updateFromInput(UserInputService:GetMouseLocation())
		end
	end
	local function pickerEnd()
		draggingSV, draggingHue, draggingAlpha = false, false, false
	end
	table.insert(conns, svBtn.MouseButton1Down:Connect(function()
		draggingSV = true
		updateFromInput(UserInputService:GetMouseLocation())
		self:BeginDrag(pickerMove, pickerEnd)
	end))
	table.insert(conns, hueBtn.MouseButton1Down:Connect(function()
		draggingHue = true
		updateFromInput(UserInputService:GetMouseLocation())
		self:BeginDrag(pickerMove, pickerEnd)
	end))
	if alphaBtn then
		table.insert(conns, alphaBtn.MouseButton1Down:Connect(function()
			draggingAlpha = true
			updateFromInput(UserInputService:GetMouseLocation())
			self:BeginDrag(pickerMove, pickerEnd)
		end))
	end

	table.insert(conns, hexBox.FocusLost:Connect(function()
		local raw = hexBox.Text:gsub("#", ""):gsub("%s+", "")
		if #raw == 6 then
			local ok, parsed = pcall(function()
				return Color3.fromHex(raw)
			end)
			if ok and parsed then
				h, s, v = Color3.toHSV(parsed)
				applyColor(true)
				return
			end
		end
		hexBox.Text = "#" .. Color3.fromHSV(h, s, v):ToHex()
	end))

	table.insert(conns, copyBtn.MouseButton1Click:Connect(function()
		local col = Color3.fromHSV(h, s, v)
		local hex = "#" .. col:ToHex()
		self._CopiedColor = col
		self._CopiedAlpha = curAlpha
		if type(setclipboard) == "function" then
			pcall(setclipboard, hex)
		end
		copyLbl.Text = "copied"
		self:Tween(copyLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			TextColor3 = self.Theme["accent"],
		})
		self:Notify({
			Title = self.Name,
			Description = "copied color " .. hex,
			Duration = 2.2,
		})
		task.delay(0.65, function()
			if copyLbl and copyLbl.Parent then
				copyLbl.Text = "copy"
				copySetHover(copyIsHovering())
			end
		end)
	end))

	table.insert(conns, pasteBtn.MouseButton1Click:Connect(function()
		local pastedCol = self._CopiedColor
		local pastedAlpha = self._CopiedAlpha
		if not pastedCol and type(getclipboard) == "function" then
			local okClip, clipStr = pcall(getclipboard)
			if okClip and type(clipStr) == "string" then
				local raw = clipStr:gsub("#", ""):gsub("%s+", "")
				if #raw == 6 then
					local okCol, parsed = pcall(Color3.fromHex, raw)
					if okCol and parsed then
						pastedCol = parsed
					end
				end
			end
		end
		if pastedCol then
			h, s, v = Color3.toHSV(pastedCol)
			if pastedAlpha ~= nil then
				curAlpha = pastedAlpha
			end
			applyColor(true)
			local hex = "#" .. pastedCol:ToHex()
			pasteLbl.Text = "pasted"
			self:Tween(pasteLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				TextColor3 = self.Theme["accent"],
			})
			self:Notify({
				Title = self.Name,
				Description = "pasted color " .. hex,
				Duration = 2.2,
			})
			task.delay(0.65, function()
				if pasteLbl and pasteLbl.Parent then
					pasteLbl.Text = "paste"
					pasteSetHover(pasteIsHovering())
				end
			end)
		else
			self:Notify({
				Title = self.Name,
				Description = "no color copied",
				Duration = 2.0,
			})
		end
	end))

	outer.Size = UDim2.fromOffset(width, 0)
	self:Tween(outer, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
		Size = UDim2.fromOffset(width, height),
	})

	local popup = {
		IsOpen = true,
		Frame = outer,
	}

	local popTopY = openUp and (py - height) or py
	function popup:IsPointInside(pt)
		if not outer or not outer.Parent then
			return false
		end
		return pt.X >= px and pt.X <= px + width and pt.Y >= popTopY and pt.Y <= popTopY + height
	end

	function popup:Close()
		if not self.IsOpen then
			return
		end
		self.IsOpen = false
		for _, c in ipairs(conns) do
			c:Disconnect()
		end
		Library:UnregisterPopup(self)
		local tw = Library:Tween(outer, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Size = UDim2.fromOffset(width, 0),
		})
		tw.Completed:Connect(function()
			if outer and outer.Parent then
				outer:Destroy()
			end
		end)
	end

	self:RegisterPopup(popup)
	return popup
end

function Library:AttachSectionMethods(section, shell)
	local content = section.Content

	function section:Label(opts)
		if type(opts) == "string" then
			opts = { Name = opts }
		end
		opts = opts or {}
		local row = Library:Create("Frame", {
			Name = "LabelRow",
			Size = UDim2.new(1, 0, 0, 13),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		local lbl = Library:Create("TextLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(1, 0, 0, 12),
			BackgroundTransparency = 1,
			Text = opts.Name or opts.Text or "label",
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextWrapped = opts.DoesWrap == true,
			TextSize = Library.ThemeSettings.TextSize,
		}, row)
		Library:RegisterTheme(lbl, "TextColor3", opts.ColorKey or "body text")
		Library:RegisterFontTarget(lbl)

		if opts.DoesWrap then
			row.AutomaticSize = Enum.AutomaticSize.Y
			lbl.AutomaticSize = Enum.AutomaticSize.Y
			lbl.Size = UDim2.new(1, 0, 0, 0)
		end

		local rightTray = Library:Create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
		}, row)
		Library:Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 4),
		}, rightTray)

		local obj = {
			Type = "Label",
			Row = row,
			Label = lbl,
			RightTray = rightTray,
		}

		function obj:Set(txt)
			lbl.Text = tostring(txt or "")
		end

		function obj:SetText(txt)
			self:Set(txt)
		end

		function obj:SetVisible(v)
			row.Visible = not not v
		end

		function obj:ColorPicker(cpOpts)
			return section:_CreateInlineColorPicker(rightTray, cpOpts)
		end

		function obj:Colorpicker(cpOpts)
			return self:ColorPicker(cpOpts)
		end

		function obj:AddColorPicker(idx, cpOpts)
			if type(idx) == "table" then
				return section:_CreateInlineColorPicker(rightTray, idx)
			end
			local cloned = {}
			for k, v in pairs(cpOpts or {}) do
				cloned[k] = v
			end
			cloned.Flag = cloned.Flag or idx
			return section:_CreateInlineColorPicker(rightTray, cloned)
		end

		function obj:Keybind(kbOpts)
			kbOpts = kbOpts or {}
			if not kbOpts.Name then
				kbOpts.Name = lbl.Text
			end
			return section:_CreateInlineKeybind(rightTray, kbOpts, nil)
		end

		function obj:AddKeyPicker(idx, kbOpts)
			if type(idx) == "table" then
				return self:Keybind(idx)
			end
			local cloned = {}
			for k, v in pairs(kbOpts or {}) do
				cloned[k] = v
			end
			cloned.Flag = cloned.Flag or idx
			cloned.Name = cloned.Name or cloned.Text or lbl.Text
			return section:_CreateInlineKeybind(rightTray, cloned, nil)
		end

		Library:BindTooltip(row, opts.Tooltip, obj)
		return obj
	end

	function section:Divider()
		local holder = Library:Create("Frame", {
			Name = "Divider",
			Size = UDim2.new(1, 0, 0, 5),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)
		local line = Library:Create("Frame", {
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BorderSizePixel = 0,
		}, holder)
		Library:RegisterTheme(line, "BackgroundColor3", "inner border")
		return holder
	end

	function section:_CreateInlineColorPicker(parentTray, cpOpts)
		cpOpts = cpOpts or {}
		local color = cpOpts.Default or Color3.fromRGB(255, 255, 255)
		local hasAlpha = (cpOpts.Transparency ~= nil) or (cpOpts.Alpha == true)
		local alpha = (cpOpts.Transparency ~= nil and tonumber(cpOpts.Transparency)) or (cpOpts.AlphaDefault or 0)
		local flag = cpOpts.Flag

		local outer = Library:Create("Frame", {
			Name = "ColorSwatch",
			Size = UDim2.fromOffset(22, 12),
			BorderSizePixel = 0,
			LayoutOrder = 10 + #parentTray:GetChildren(),
		}, parentTray)
		Library:RegisterTheme(outer, "BackgroundColor3", "outer border")

		local inner = Library:Create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BorderSizePixel = 0,
		}, outer)
		Library:RegisterTheme(inner, "BackgroundColor3", "inner border")

		local fill = Library:Create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BackgroundColor3 = color,
			BorderSizePixel = 0,
		}, inner)
		Library:Create("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(190, 190, 190)),
		}, fill)

		local btn = Library:Create("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
		}, outer)

		local cpObj = {
			Type = "ColorPicker",
			Value = color,
			Alpha = alpha,
			Transparency = alpha,
			Flag = flag,
			Callback = cpOpts.Callback,
			_OnChangedCallbacks = {},
			_DepListeners = {},
		}

		function cpObj:Set(newCol, newAlpha, skipCb)
			if typeof(newCol) == "table" then
				if newCol.R then
					newCol = Color3.new(newCol.R, newCol.G, newCol.B)
				elseif newCol[1] then
					if newCol[2] ~= nil and newAlpha == nil then
						newAlpha = tonumber(newCol[2])
					end
					if type(newCol[1]) == "string" then
						local okHex, colHex = pcall(Color3.fromHex, newCol[1]:gsub("#", ""))
						newCol = okHex and colHex or self.Value
					elseif typeof(newCol[1]) == "Color3" then
						newCol = newCol[1]
					end
				end
			end
			self.Value = newCol or self.Value
			if newAlpha ~= nil then
				self.Alpha = tonumber(newAlpha) or self.Alpha
				self.Transparency = self.Alpha
			end
			fill.BackgroundColor3 = self.Value
			if flag then
				Library.Flags[flag] = self.Value
			end
			if not skipCb then
				if self.Callback then
					task.spawn(self.Callback, self.Value, self.Transparency)
				end
				for _, fn in ipairs(self._OnChangedCallbacks) do
					task.spawn(fn, self.Value, self.Transparency)
				end
			end
			for _, fn in ipairs(self._DepListeners) do
				pcall(fn)
			end
		end

		function cpObj:SetValueRGB(newCol, newTrans)
			self:Set(newCol, newTrans)
		end

		function cpObj:SetValue(val, trans)
			self:Set(val, trans)
		end

		function cpObj:OnChanged(fn)
			if type(fn) == "function" then
				table.insert(self._OnChangedCallbacks, fn)
			end
		end

		function cpObj:Get()
			return self.Value, self.Transparency
		end

		function cpObj:AddColorPicker(idx, nextOpts)
			if type(idx) == "table" then
				return section:_CreateInlineColorPicker(parentTray, idx)
			end
			local cloned = {}
			for k, v in pairs(nextOpts or {}) do
				cloned[k] = v
			end
			cloned.Flag = cloned.Flag or idx
			return section:_CreateInlineColorPicker(parentTray, cloned)
		end

		function cpObj:ColorPicker(nextOpts)
			return section:_CreateInlineColorPicker(parentTray, nextOpts)
		end

		function cpObj:Colorpicker(nextOpts)
			return section:_CreateInlineColorPicker(parentTray, nextOpts)
		end

		local activePicker = nil
		btn.MouseEnter:Connect(function()
			Library:Tween(inner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = Library.Theme["inner border"]:Lerp(Library.Theme["accent"], 0.65),
			})
		end)
		btn.MouseLeave:Connect(function()
			Library:Tween(inner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = Library.Theme["inner border"],
			})
		end)
		btn.MouseButton1Click:Connect(function()
			if activePicker and activePicker.IsOpen then
				activePicker:Close()
				activePicker = nil
				return
			end
			activePicker = Library:OpenColorPickerPopup(outer, cpObj.Value, cpObj.Transparency, hasAlpha, function(c, a)
				cpObj:Set(c, a)
			end)
		end)

		if flag then
			Library.Flags[flag] = color
			Library.Options[flag] = cpObj
			Library.FlagObjects[flag] = cpObj
		end

		return cpObj
	end

	function section:_CreateInlineKeybind(parentTray, kbOpts, toggleObj)
		kbOpts = kbOpts or {}
		local curKey = ResolveKeyInput(kbOpts.Default)
		local curMode = string.lower(kbOpts.Mode or "toggle")
		local flag = kbOpts.Flag
		local displayName = kbOpts.Name or kbOpts.Text or (toggleObj and toggleObj._Name) or flag or "keybind"
		local listening = false
		local toggledState = (curMode == "always")
		local heldState = false

		local btn = Library:Create("TextButton", {
			Name = "Keybind",
			Size = UDim2.fromOffset(42, 13),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Text = "[" .. FormatKeyName(curKey) .. "]",
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = Library.ThemeSettings.TextSize,
			LayoutOrder = 20,
		}, parentTray)
		Library:RegisterTheme(btn, "TextColor3", "body text")
		Library:RegisterFontTarget(btn)

		local kbObj = {
			Type = "Keybind",
			Name = displayName,
			Value = curKey,
			Mode = curMode,
			NoUI = kbOpts.NoUI == true,
			State = (curMode == "always"),
			Flag = flag,
			Callback = kbOpts.Callback,
			SyncToggle = (kbOpts.SyncToggle ~= false and kbOpts.SyncToggleState ~= false) and toggleObj ~= nil,
			ParentToggle = toggleObj,
			_OnChangedCallbacks = {},
			_OnClickCallbacks = {},
			_DepListeners = {},
		}

		local function updateVisual()
			if listening then
				btn.Text = "[...]"
				btn.TextColor3 = Library.Theme["accent"]
			else
				btn.Text = "[" .. FormatKeyName(kbObj.Value) .. "]"
				btn.TextColor3 = Library.Theme["body text"]
			end
		end

		function kbObj:GetState()
			if self.Mode == "always" then
				return true
			elseif self.Mode == "hold" then
				if self.SyncToggle and self.ParentToggle and not self.Value then
					return self.ParentToggle.Value == true
				end
				return heldState
			else
				if self.SyncToggle and self.ParentToggle then
					return self.ParentToggle.Value == true
				end
				return self.State == true
			end
		end

		function kbObj:_SyncExternalToggle(val)
			toggledState = not not val
			if self.Mode == "toggle" then
				self.State = toggledState
			end
		end

		function kbObj:Set(newKey, newMode, skipCb)
			if type(newKey) == "table" then
				if newMode == nil and newKey[2] ~= nil then
					newMode = newKey[2]
				elseif newMode == nil and newKey.Mode ~= nil then
					newMode = newKey.Mode
				elseif newMode == nil and newKey.mode ~= nil then
					newMode = newKey.mode
				end
				newKey = newKey[1] ~= nil and newKey[1] or (newKey.Key ~= nil and newKey.Key or newKey.key)
			end
			if newKey == false or newKey == "None" or newKey == "none" then
				self.Value = nil
			elseif newKey ~= nil then
				self.Value = ResolveKeyInput(newKey)
			end
			if newMode then
				self.Mode = string.lower(tostring(newMode))
				if self.Mode == "always" then
					self.State = true
					if self.SyncToggle and toggleObj then
						toggleObj:Set(true)
					end
				elseif self.Mode == "hold" then
					if self.Value ~= nil then
						self.State = heldState
						if self.SyncToggle and toggleObj then
							toggleObj:Set(heldState)
						end
					else
						if self.SyncToggle and toggleObj then
							self.State = not not toggleObj.Value
						else
							self.State = false
						end
					end
				else
					if self.SyncToggle and toggleObj then
						toggledState = not not toggleObj.Value
					end
					self.State = toggledState
				end
			elseif self.SyncToggle and toggleObj and self.Mode == "toggle" then
				toggledState = not not toggleObj.Value
				self.State = toggledState
			end
			listening = false
			Library._BindingKey = false
			updateVisual()
			if flag then
				Library.Flags[flag] = { Key = self.Value and self.Value.Name or "None", Mode = self.Mode }
			end
			if Library.ToggleKeybind == self or flag == "MenuKeybind" then
				Library.ThemeSettings.MenuKey = self.Value
			elseif Library.DeckToggleKeybind == self or flag == "DeckKeybind" then
				Library.ThemeSettings.DeckKey = self.Value
			end
			if Library.RefreshKeybindList then
				Library:RefreshKeybindList()
			end
			if not skipCb then
				if kbOpts.OnChanged then
					task.spawn(kbOpts.OnChanged, self.Value, self.Mode)
				end
				for _, fn in ipairs(self._OnChangedCallbacks) do
					task.spawn(fn, self.Value, self.Mode)
				end
				if self.Callback then
					task.spawn(self.Callback, self:GetState())
				end
			end
			for _, fn in ipairs(self._DepListeners) do
				pcall(fn)
			end
		end

		function kbObj:SetValue(newKey, newMode)
			self:Set(newKey, newMode)
		end

		function kbObj:OnChanged(fn)
			if type(fn) == "function" then
				table.insert(self._OnChangedCallbacks, fn)
			end
		end

		function kbObj:OnClick(fn)
			if type(fn) == "function" then
				table.insert(self._OnClickCallbacks, fn)
			end
		end

		function kbObj:Get()
			return self.Value, self.Mode
		end

		local modePopup = nil
		local function openModeMenu(anchorCtrl)
			if modePopup and modePopup.IsOpen then
				modePopup:Close()
				return
			end
			Library:CloseAllPopups()
			local modes = { "hold", "toggle", "always" }
			local scaleVal = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
			local targetCtrl = anchorCtrl or btn
			local ap = Library:GetScreenPos(targetCtrl)
			local asz = targetCtrl.AbsoluteSize / scaleVal
			local vp = Library:GetViewportSize()
			local popW = 92
			local rowH = 18
			local divH = 7
			local unbindH = 16
			local popH = #modes * rowH + divH + unbindH + 6
			local px = math.clamp(ap.X + asz.X - popW, 6, vp.X - popW - 6)
			local openUp = (ap.Y + asz.Y + 2 + popH > vp.Y - 6)
			local py = openUp and math.max(popH + 6, ap.Y - 2) or (ap.Y + asz.Y + 2)

			local outer, _, fill = Library:CreateBox(Library.PopupLayer, {
				Name = "KeybindModePopup",
				AnchorPoint = openUp and Vector2.new(0, 1) or Vector2.new(0, 0),
				Position = UDim2.fromOffset(px, py),
				Size = UDim2.fromOffset(popW, 0),
				TopKey = "child top",
				BottomKey = "child bottom",
				InnerBorderKey = "inner border",
				ZIndex = 60,
				ClipsDescendants = true,
			})

			-- thin accent line along the top edge
			local topLine = Library:Create("Frame", {
				Size = UDim2.new(1, 0, 0, 1),
				BorderSizePixel = 0,
				BackgroundTransparency = 0.3,
				ZIndex = 64,
			}, fill)
			Library:RegisterTheme(topLine, "BackgroundColor3", "accent")

			local listHolder = Library:Create("Frame", {
				Position = UDim2.fromOffset(3, 3),
				Size = UDim2.new(1, -6, 1, -6),
				BackgroundTransparency = 1,
				ZIndex = 62,
			}, fill)
			Library:Create("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, listHolder)

			local popup = { IsOpen = true }
			local rowItems = {}
			local hoverTween = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

			local function makeRow(order, text, height)
				local row = Library:Create("TextButton", {
					Size = UDim2.new(1, 0, 0, height),
					BackgroundColor3 = Library.Theme["active tab top"],
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
					LayoutOrder = order,
					ZIndex = 63,
				}, listHolder)
				local lbl = Library:Create("TextLabel", {
					Position = UDim2.fromOffset(9, 0),
					Size = UDim2.new(1, -12, 1, 0),
					BackgroundTransparency = 1,
					Text = text,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextSize = Library.ThemeSettings.TextSize,
					TextColor3 = Library.Theme["body text"],
					ZIndex = 64,
				}, row)
				Library:RegisterFontTarget(lbl)
				return row, lbl
			end

			for i, m in ipairs(modes) do
				local isCurrent = (kbObj.Mode == m)
				local mBtn, mTxt = makeRow(i, m, rowH)
				if isCurrent then
					-- selected row: soft accent tint + accent bar + accent text
					mBtn.BackgroundColor3 = Library.Theme["accent"]
					mBtn.BackgroundTransparency = 0.88
					mTxt.TextColor3 = Library.Theme["accent"]
				end

				local bar = Library:Create("Frame", {
					Position = UDim2.fromOffset(0, 3),
					Size = UDim2.new(0, 2, 1, -6),
					BorderSizePixel = 0,
					Visible = isCurrent,
					ZIndex = 65,
				}, mBtn)
				Library:RegisterTheme(bar, "BackgroundColor3", "accent")

				mBtn.MouseEnter:Connect(function()
					if not isCurrent then
						mBtn.BackgroundColor3 = Library.Theme["active tab top"]
						Library:Tween(mBtn, hoverTween, { BackgroundTransparency = 0.5 })
						Library:Tween(mTxt, hoverTween, { TextColor3 = Library.Theme["hover text"] })
					end
				end)
				mBtn.MouseLeave:Connect(function()
					if not isCurrent then
						Library:Tween(mBtn, hoverTween, { BackgroundTransparency = 1 })
						Library:Tween(mTxt, hoverTween, { TextColor3 = Library.Theme["body text"] })
					end
				end)
				mBtn.MouseButton1Down:Connect(function()
					kbObj:Set(nil, m)
					popup:Close()
				end)
				table.insert(rowItems, { Mode = m, Bar = bar, Label = mTxt })
			end

			-- divider + compact unbind action
			local divHolder = Library:Create("Frame", {
				Size = UDim2.new(1, 0, 0, divH),
				BackgroundTransparency = 1,
				LayoutOrder = #modes + 1,
				ZIndex = 62,
			}, listHolder)
			local divLine = Library:Create("Frame", {
				Position = UDim2.new(0, 4, 0.5, 0),
				Size = UDim2.new(1, -8, 0, 1),
				BorderSizePixel = 0,
				BackgroundTransparency = 0.35,
				ZIndex = 63,
			}, divHolder)
			Library:RegisterTheme(divLine, "BackgroundColor3", "separator")

			local canUnbind = kbObj.Value ~= nil
			local ubBtn, ubTxt = makeRow(#modes + 2, "unbind key", unbindH)
			ubTxt.TextSize = math.max(10, Library.ThemeSettings.TextSize - 1)
			ubTxt.TextTransparency = canUnbind and 0 or 0.55
			if canUnbind then
				ubBtn.MouseEnter:Connect(function()
					Library:Tween(ubBtn, hoverTween, { BackgroundTransparency = 0.5 })
					Library:Tween(ubTxt, hoverTween, { TextColor3 = Library.Theme["hover text"] })
				end)
				ubBtn.MouseLeave:Connect(function()
					Library:Tween(ubBtn, hoverTween, { BackgroundTransparency = 1 })
					Library:Tween(ubTxt, hoverTween, { TextColor3 = Library.Theme["body text"] })
				end)
				ubBtn.MouseButton1Down:Connect(function()
					kbObj:Set("None")
					popup:Close()
				end)
			end

			Library:Tween(outer, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				Size = UDim2.fromOffset(popW, popH),
			})

			function popup:IsPointInside(pt)
				if not outer or not outer.Parent then
					return false
				end
				local p = Library:GetScreenPos(outer)
				local sz = outer.AbsoluteSize / scaleVal
				return pt.X >= p.X and pt.X <= p.X + sz.X and pt.Y >= p.Y and pt.Y <= p.Y + sz.Y
			end

			function popup:Close()
				if not self.IsOpen then
					return
				end
				self.IsOpen = false
				modePopup = nil
				Library:UnregisterPopup(self)
				local tw = Library:Tween(outer, TweenInfo.new(0.11, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
					Size = UDim2.fromOffset(popW, 0),
				})
				tw.Completed:Connect(function()
					if outer and outer.Parent then
						outer:Destroy()
					end
				end)
			end

			modePopup = popup
			Library:RegisterPopup(popup)
		end

		kbObj.OpenModeMenu = openModeMenu

		btn.MouseEnter:Connect(function()
			if not listening then
				Library:Tween(btn, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["hover text"],
				})
			end
		end)
		btn.MouseLeave:Connect(function()
			if not listening then
				Library:Tween(btn, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["body text"],
				})
			end
		end)

		btn.MouseButton1Click:Connect(function()
			Library:CloseAllPopups()
			listening = true
			Library._BindingKey = true
			updateVisual()
		end)

		btn.MouseButton2Click:Connect(function()
			openModeMenu(btn)
		end)

		Library:AddConnection(UserInputService.InputBegan, function(inp, gp)
			if listening then
				if inp.UserInputType == Enum.UserInputType.Keyboard then
					if inp.KeyCode == Enum.KeyCode.Backspace or inp.KeyCode == Enum.KeyCode.Escape then
						kbObj:Set("None")
					else
						kbObj:Set(inp.KeyCode)
					end
				elseif inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.MouseButton2 or inp.UserInputType == Enum.UserInputType.MouseButton3 then
					kbObj:Set(inp.UserInputType)
				end
				return
			end
			if gp or not kbObj.Value then
				return
			end
			local matched = (inp.KeyCode == kbObj.Value and inp.KeyCode ~= Enum.KeyCode.Unknown) or (inp.UserInputType == kbObj.Value)
			if matched then
				if kbObj.Mode == "toggle" then
					toggledState = not toggledState
					kbObj.State = toggledState
					if kbObj.SyncToggle and toggleObj then
						toggleObj:Set(toggledState)
					end
					if kbObj.Callback then
						task.spawn(kbObj.Callback, toggledState)
					end
					for _, fn in ipairs(kbObj._OnClickCallbacks) do
						task.spawn(fn, toggledState)
					end
					for _, fn in ipairs(kbObj._DepListeners) do
						pcall(fn)
					end
					if Library.RefreshKeybindList then
						Library:RefreshKeybindList()
					end
				elseif kbObj.Mode == "hold" then
					heldState = true
					kbObj.State = true
					if kbObj.SyncToggle and toggleObj then
						toggleObj:Set(true)
					end
					if kbObj.Callback then
						task.spawn(kbObj.Callback, true)
					end
					for _, fn in ipairs(kbObj._OnClickCallbacks) do
						task.spawn(fn, true)
					end
					for _, fn in ipairs(kbObj._DepListeners) do
						pcall(fn)
					end
					if Library.RefreshKeybindList then
						Library:RefreshKeybindList()
					end
				end
			end
		end)

		Library:AddConnection(UserInputService.InputEnded, function(inp)
			if not kbObj.Value or kbObj.Mode ~= "hold" then
				return
			end
			local matched = (inp.KeyCode == kbObj.Value and inp.KeyCode ~= Enum.KeyCode.Unknown) or (inp.UserInputType == kbObj.Value)
			if matched and heldState then
				heldState = false
				kbObj.State = false
				if kbObj.SyncToggle and toggleObj then
					toggleObj:Set(false)
				end
				if kbObj.Callback then
					task.spawn(kbObj.Callback, false)
				end
				for _, fn in ipairs(kbObj._DepListeners) do
					pcall(fn)
				end
				if Library.RefreshKeybindList then
					Library:RefreshKeybindList()
				end
			end
		end)

		table.insert(Library.Keybinds, kbObj)
		if Library.RefreshKeybindList then
			Library:RefreshKeybindList()
		end

		if flag then
			Library.Flags[flag] = { Key = curKey and curKey.Name or "None", Mode = curMode }
			Library.Options[flag] = kbObj
			Library.FlagObjects[flag] = kbObj
		end

		return kbObj
	end

	function section:ColorPicker(opts)
		opts = opts or {}
		local lblObj = self:Label({ Name = opts.Name or "color", ColorKey = "body text" })
		return lblObj:ColorPicker(opts)
	end

	function section:Colorpicker(opts)
		return self:ColorPicker(opts)
	end

	function section:Keybind(opts)
		opts = opts or {}
		local lblObj = self:Label({ Name = opts.Name or "keybind", ColorKey = "body text" })
		return lblObj:Keybind(opts)
	end

	function section:Toggle(opts)
		opts = opts or {}
		local state = (opts.Default == true) and (opts.Disabled ~= true)
		local isRisky = opts.Risky == true
		local isDisabled = opts.Disabled == true
		local flag = opts.Flag
		local hovering = false
		local riskyOff = Color3.fromRGB(215, 70, 70)
		local riskyHover = Color3.fromRGB(245, 92, 92)
		local riskyOn = Color3.fromRGB(255, 82, 82)
		local function resolveLabelColor(t, on, isHover)
			if isDisabled then
				return t["separator"]:Lerp(t["body text"], 0.28)
			end
			if isRisky then
				return on and riskyOn or (isHover and riskyHover or riskyOff)
			end
			return on and t["active text"] or (isHover and t["hover text"] or t["body text"])
		end

		local row = Library:Create("Frame", {
			Name = "ToggleRow",
			Size = UDim2.new(1, 0, 0, 13),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		local boxOuter = Library:Create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.fromOffset(11, 11),
			BorderSizePixel = 0,
		}, row)
		Library:RegisterTheme(boxOuter, "BackgroundColor3", "outer border")

		local boxInner = Library:Create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BorderSizePixel = 0,
		}, boxOuter)
		Library:RegisterTheme(boxInner, "BackgroundColor3", "inner border")

		local boxInside = Library:Create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BorderSizePixel = 0,
		}, boxInner)
		Library:RegisterTheme(boxInside, "BackgroundColor3", "child bottom")

		local boxFill = Library:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = state and UDim2.new(1, -2, 1, -2) or UDim2.fromOffset(0, 0),
			BackgroundColor3 = Library.Theme["accent"],
			BackgroundTransparency = state and 0 or 1,
			BorderSizePixel = 0,
		}, boxInside)
		Library:RegisterTheme(boxFill, "BackgroundColor3", "accent")
		Library:Create("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(205, 205, 205)),
		}, boxFill)

		local label = Library:Create("TextLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 16, 0.5, -1),
			Size = UDim2.new(1, -72, 0, 13),
			BackgroundTransparency = 1,
			Text = opts.Name or "toggle",
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = Library.ThemeSettings.TextSize,
			TextColor3 = resolveLabelColor(Library.Theme, state, false),
		}, row)
		Library:RegisterFontTarget(label)

		local rightTray = Library:Create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ZIndex = 3,
		}, row)
		Library:Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 4),
		}, rightTray)

		local hitBtn = Library:Create("TextButton", {
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.new(1, -55, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 2,
		}, row)

		local toggleObj = {
			Type = "Toggle",
			_Name = opts.Name or "toggle",
			Value = state,
			Risky = isRisky,
			Disabled = isDisabled,
			Flag = flag,
			Callback = opts.Callback,
			_MutexGroup = nil,
			_OnChangedCallbacks = {},
			_DepListeners = {},
		}

		local function refreshVisual()
			local on = toggleObj.Value and not toggleObj.Disabled
			local targetText = resolveLabelColor(Library.Theme, on, hovering)
			Library:Tween(boxFill, TweenInfo.new(on and 0.16 or 0.12, on and Enum.EasingStyle.Cubic or Enum.EasingStyle.Quad, on and Enum.EasingDirection.Out or Enum.EasingDirection.In), {
				Size = on and UDim2.new(1, -2, 1, -2) or UDim2.fromOffset(0, 0),
			})
			Library:SetFadeBase(shell, boxFill, "BackgroundTransparency", on and 0 or 1)
			Library:Tween(label, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				TextColor3 = targetText,
			})
		end

		table.insert(Library.ThemeRegistry, {
			Object = label,
			Property = "TextColor3",
			Key = function(t)
				return resolveLabelColor(t, toggleObj.Value, hovering)
			end,
		})

		function toggleObj:SetMutexGroup(groupName)
			if self._MutexGroup and Library._MutexGroups[self._MutexGroup] then
				local oldList = Library._MutexGroups[self._MutexGroup]
				local oldIdx = table.find(oldList, self)
				if oldIdx then
					table.remove(oldList, oldIdx)
				end
			end
			if type(groupName) == "string" and groupName ~= "" then
				self._MutexGroup = groupName
				local grp = Library._MutexGroups[groupName]
				if not grp then
					grp = {}
					Library._MutexGroups[groupName] = grp
				end
				if not table.find(grp, self) then
					table.insert(grp, self)
				end
			else
				self._MutexGroup = nil
			end
			return self
		end

		function toggleObj:Set(val, skipCb, syncCb)
			if self.Disabled then
				if not self.Value then
					return
				end
				val = false
			else
				val = not not val
			end
			if val and self._MutexGroup then
				local grp = Library._MutexGroups[self._MutexGroup]
				if grp then
					for i = 1, #grp do
						local peer = grp[i]
						if peer ~= self and peer.Value then
							peer:Set(false, skipCb, true)
						end
					end
				end
			end
			self.Value = val
			refreshVisual()
			if self._Keybind and self._Keybind.SyncToggle then
				self._Keybind:_SyncExternalToggle(val)
			end
			if flag then
				Library.Flags[flag] = val
			end
			if Library.RefreshKeybindList then
				Library:RefreshKeybindList()
			end
			if not skipCb then
				if self.Callback then
					if syncCb then
						pcall(self.Callback, val)
					else
						task.spawn(self.Callback, val)
					end
				end
				for _, fn in ipairs(self._OnChangedCallbacks) do
					if syncCb then
						pcall(fn, val)
					else
						task.spawn(fn, val)
					end
				end
			end
			for _, fn in ipairs(self._DepListeners) do
				pcall(fn)
			end
		end

		if opts.MutexGroup then
			toggleObj:SetMutexGroup(opts.MutexGroup)
		end

		function toggleObj:SetDisabled(d)
			self.Disabled = not not d
			isDisabled = self.Disabled
			if isDisabled and self.Value then
				self:Set(false, false)
			else
				refreshVisual()
			end
		end

		function toggleObj:SetValue(val)
			self:Set(val)
		end

		function toggleObj:OnChanged(fn)
			if type(fn) == "function" then
				table.insert(self._OnChangedCallbacks, fn)
			end
		end

		function toggleObj:SetVisible(v)
			row.Visible = not not v
		end

		function toggleObj:Get()
			return self.Value
		end

		function toggleObj:Keybind(kbOpts)
			kbOpts = kbOpts or {}
			if not kbOpts.Name then
				kbOpts.Name = self._Name
			end
			local kb = section:_CreateInlineKeybind(rightTray, kbOpts, self)
			self._Keybind = kb
			return kb
		end

		function toggleObj:AddKeybind(kbOpts)
			return self:Keybind(kbOpts)
		end

		function toggleObj:AddKeyPicker(idx, kbOpts)
			if type(idx) == "table" then
				return self:Keybind(idx)
			end
			local cloned = {}
			for k, v in pairs(kbOpts or {}) do
				cloned[k] = v
			end
			cloned.Flag = cloned.Flag or idx
			cloned.Name = cloned.Name or cloned.Text or self._Name
			return self:Keybind(cloned)
		end

		function toggleObj:ColorPicker(cpOpts)
			return section:_CreateInlineColorPicker(rightTray, cpOpts)
		end

		function toggleObj:Colorpicker(cpOpts)
			return self:ColorPicker(cpOpts)
		end

		function toggleObj:AddColorPicker(idx, cpOpts)
			if type(idx) == "table" then
				return section:_CreateInlineColorPicker(rightTray, idx)
			end
			local cloned = {}
			for k, v in pairs(cpOpts or {}) do
				cloned[k] = v
			end
			cloned.Flag = cloned.Flag or idx
			return section:_CreateInlineColorPicker(rightTray, cloned)
		end

		hitBtn.MouseEnter:Connect(function()
			hovering = true
			if not toggleObj.Value and not toggleObj.Disabled then
				Library:Tween(label, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = resolveLabelColor(Library.Theme, false, true),
				})
			end
		end)

		hitBtn.MouseLeave:Connect(function()
			hovering = false
			if not toggleObj.Value and not toggleObj.Disabled then
				Library:Tween(label, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = resolveLabelColor(Library.Theme, false, false),
				})
			end
		end)

		hitBtn.MouseButton1Click:Connect(function()
			if toggleObj.Disabled then
				return
			end
			toggleObj:Set(not toggleObj.Value)
		end)

		hitBtn.MouseButton2Click:Connect(function()
			if toggleObj.Disabled then
				return
			end
			if toggleObj._Keybind and toggleObj._Keybind.OpenModeMenu then
				toggleObj._Keybind.OpenModeMenu(row)
			end
		end)

		if flag then
			Library.Flags[flag] = state
			Library.Toggles[flag] = toggleObj
			Library.FlagObjects[flag] = toggleObj
		end

		Library:BindTooltip(row, opts.Tooltip, toggleObj)
		return toggleObj
	end

	function section:Slider(opts)
		opts = opts or {}
		local minVal = opts.Min or 0
		local maxVal = opts.Max or 100
		local decimals = opts.Decimals
		if decimals == nil then
			decimals = opts.Rounding
		end
		local increment = opts.Increment or opts.Step
		if decimals == nil then
			if increment and increment < 1 then
				local str = tostring(increment)
				local dot = str:find("%.")
				decimals = dot and (#str - dot) or 1
			else
				decimals = 1
			end
		end
		if not increment then
			increment = 10 ^ (-decimals)
		end
		local suffix = opts.Suffix or ""
		local flag = opts.Flag
		local value = math.clamp(opts.Default ~= nil and opts.Default or minVal, minVal, maxVal)

		local holder = Library:Create("Frame", {
			Name = "SliderRow",
			Size = UDim2.new(1, 0, 0, 21),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		local titleLbl = Library:Create("TextLabel", {
			Size = UDim2.new(0.62, 0, 0, 12),
			BackgroundTransparency = 1,
			Text = opts.Name or "slider",
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = Library.ThemeSettings.TextSize,
		}, holder)
		Library:RegisterTheme(titleLbl, "TextColor3", "body text")
		Library:RegisterFontTarget(titleLbl)

		local valueLbl = Library:Create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0.38, 0, 0, 12),
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = Library.ThemeSettings.TextSize,
			ZIndex = 3,
		}, holder)
		Library:RegisterTheme(valueLbl, "TextColor3", "active text")
		Library:RegisterFontTarget(valueLbl)

		local trackOuter = Library:Create("Frame", {
			Position = UDim2.fromOffset(0, 13),
			Size = UDim2.new(1, 0, 0, 7),
			BorderSizePixel = 0,
		}, holder)
		Library:RegisterTheme(trackOuter, "BackgroundColor3", "outer border")

		local trackInner = Library:Create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BorderSizePixel = 0,
		}, trackOuter)
		Library:RegisterTheme(trackInner, "BackgroundColor3", "inner border")

		local trackFillBg = Library:Create("Frame", {
			Position = UDim2.fromOffset(1, 1),
			Size = UDim2.new(1, -2, 1, -2),
			BorderSizePixel = 0,
			ClipsDescendants = true,
		}, trackInner)
		Library:RegisterTheme(trackFillBg, "BackgroundColor3", "child bottom")

		local initialPct = (maxVal > minVal) and ((value - minVal) / (maxVal - minVal)) or 0
		local fillBar = Library:Create("Frame", {
			Size = UDim2.fromScale(initialPct, 1),
			BackgroundColor3 = Library.Theme["accent"],
			BorderSizePixel = 0,
			ZIndex = 3,
		}, trackFillBg)
		Library:RegisterTheme(fillBar, "BackgroundColor3", "accent")
		Library:Create("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(185, 185, 185)),
		}, fillBar)

		local dragBtn = Library:Create("TextButton", {
			Position = UDim2.fromOffset(0, 11),
			Size = UDim2.new(1, 0, 0, 12),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 5,
		}, holder)

		local function formatNum(n)
			if decimals <= 0 then
				return tostring(math.round(n)) .. suffix
			end
			local fmt = "%." .. tostring(decimals) .. "f"
			local s = string.format(fmt, n)
			if s == "-0." .. string.rep("0", decimals) or s == "-0" then
				s = s:sub(2)
			end
			return s .. suffix
		end

		valueLbl.Text = formatNum(value)

		local targetPct = initialPct
		local lerpState = {
			Bar = fillBar,
			Holder = holder,
			Shell = shell,
			Target = initialPct,
			Visual = initialPct,
			Active = false,
		}
		local dragging = false
		local hovering = false

		local sliderObj = {
			Type = "Slider",
			Value = value,
			Min = minVal,
			Max = maxVal,
			Suffix = suffix,
			Flag = flag,
			Disabled = false,
			Callback = opts.Callback,
			_OnChangedCallbacks = {},
			_DepListeners = {},
		}

		function sliderObj:Set(newVal, skipCb)
			local num = tonumber(newVal)
			if not num then
				return
			end
			local snapped = math.round((num - minVal) / increment) * increment + minVal
			snapped = math.clamp(snapped, minVal, maxVal)
			local pow = 10 ^ decimals
			snapped = math.round(snapped * pow) / pow
			self.Value = snapped
			targetPct = (maxVal > minVal) and ((snapped - minVal) / (maxVal - minVal)) or 0
			lerpState.Target = targetPct
			if not lerpState.Active then
				lerpState.Active = true
				table.insert(Library._ActiveSliderLerps, lerpState)
			end
			valueLbl.Text = formatNum(snapped)
			if flag then
				Library.Flags[flag] = snapped
			end
			if not skipCb then
				if self.Callback then
					task.spawn(self.Callback, snapped)
				end
				for _, fn in ipairs(self._OnChangedCallbacks) do
					task.spawn(fn, snapped)
				end
			end
			for _, fn in ipairs(self._DepListeners) do
				pcall(fn)
			end
		end

		function sliderObj:SetValue(newVal)
			self:Set(newVal)
		end

		function sliderObj:OnChanged(fn)
			if type(fn) == "function" then
				table.insert(self._OnChangedCallbacks, fn)
			end
		end

		function sliderObj:SetText(txt)
			if type(txt) == "string" then
				titleLbl.Text = txt
			end
		end

		function sliderObj:SetVisible(v)
			holder.Visible = not not v
		end

		function sliderObj:SetDisabled(d)
			self.Disabled = not not d
		end

		function sliderObj:Get()
			return self.Value
		end

		local function updateFromMouse()
			local scaleVal = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
			local mx = Library:GetMouseLocation().X
			local p = trackFillBg.AbsolutePosition.X / scaleVal
			local w = math.max(1, trackFillBg.AbsoluteSize.X / scaleVal)
			local pct = math.clamp((mx - p) / w, 0, 1)
			local raw = minVal + (maxVal - minVal) * pct
			sliderObj:Set(raw)
		end

		dragBtn.MouseEnter:Connect(function()
			hovering = true
			if not dragging then
				Library:Tween(titleLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["hover text"],
				})
			end
		end)

		dragBtn.MouseLeave:Connect(function()
			hovering = false
			if not dragging then
				Library:Tween(titleLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["body text"],
				})
			end
		end)

		dragBtn.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
				titleLbl.TextColor3 = Library.Theme["active text"]
				updateFromMouse()
				Library:BeginDrag(function()
					if dragging then
						updateFromMouse()
					end
				end, function()
					if dragging then
						dragging = false
						Library:Tween(titleLbl, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							TextColor3 = hovering and Library.Theme["hover text"] or Library.Theme["body text"],
						})
					end
				end)
			end
		end)

		if flag then
			Library.Flags[flag] = value
			Library.Options[flag] = sliderObj
			Library.FlagObjects[flag] = sliderObj
		end

		Library:BindTooltip(holder, opts.Tooltip, sliderObj)
		return sliderObj
	end

	-- One track with two handles for picking a min/max range
	function section:RangeSlider(opts)
		opts = opts or {}
		local minVal = opts.Min or 0
		local maxVal = opts.Max or 100
		local decimals = opts.Decimals or opts.Rounding or 0
		local step = opts.Increment or 10 ^ -decimals
		local suffix = opts.Suffix or ""
		local flag = opts.Flag

		local function snap(n)
			n = math.round((n - minVal) / step) * step + minVal
			local pow = 10 ^ decimals
			return math.clamp(math.round(n * pow) / pow, minVal, maxVal)
		end
		local function pct(n)
			return (maxVal > minVal) and (n - minVal) / (maxVal - minVal) or 0
		end

		local default = opts.Default or {}
		local low = snap(tonumber(default.Min or default[1]) or minVal)
		local high = snap(tonumber(default.Max or default[2]) or maxVal)
		if low > high then
			low, high = high, low
		end

		local holder = Library:Create("Frame", {
			Name = "RangeSliderRow",
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		local function makeLabel(props, colorKey)
			local lbl = Library:Create("TextLabel", props, holder)
			lbl.BackgroundTransparency = 1
			lbl.TextSize = Library.ThemeSettings.TextSize
			Library:RegisterTheme(lbl, "TextColor3", colorKey)
			Library:RegisterFontTarget(lbl)
			return lbl
		end
		local titleLbl = makeLabel({
			Size = UDim2.new(0.62, 0, 0, 12),
			Text = opts.Name or "range",
			TextXAlignment = Enum.TextXAlignment.Left,
		}, "body text")
		local valueLbl = makeLabel({
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0.38, 0, 0, 12),
			TextXAlignment = Enum.TextXAlignment.Right,
		}, "active text")

		local function makeBox(parent, position, size, colorKey, zIndex)
			local frame = Library:Create("Frame", {
				Position = position,
				Size = size,
				BorderSizePixel = 0,
				ZIndex = zIndex or 1,
			}, parent)
			Library:RegisterTheme(frame, "BackgroundColor3", colorKey)
			return frame
		end
		local trackOuter = makeBox(holder, UDim2.fromOffset(0, 16), UDim2.new(1, 0, 0, 7), "outer border")
		local trackInner = makeBox(trackOuter, UDim2.fromOffset(1, 1), UDim2.new(1, -2, 1, -2), "inner border")
		local track = makeBox(trackInner, UDim2.fromOffset(1, 1), UDim2.new(1, -2, 1, -2), "child bottom")
		local fill = makeBox(track, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), "accent", 2)

		-- handles live in an inset layer so they never overhang the groupbox
		local rail = Library:Create("Frame", {
			Position = UDim2.fromOffset(3, 14),
			Size = UDim2.new(1, -6, 0, 11),
			BackgroundTransparency = 1,
			ZIndex = 4,
		}, holder)
		local function makeHandle()
			local outer = makeBox(rail, UDim2.fromScale(0, 0), UDim2.fromOffset(7, 11), "outer border", 4)
			outer.AnchorPoint = Vector2.new(0.5, 0)
			local core = makeBox(outer, UDim2.fromOffset(1, 1), UDim2.new(1, -2, 1, -2), "active text", 5)
			return { Outer = outer, Core = core }
		end
		local handles = { Min = makeHandle(), Max = makeHandle() }

		local hitBtn = Library:Create("TextButton", {
			Position = UDim2.fromOffset(0, 12),
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 6,
		}, holder)

		local rangeObj = {
			Type = "RangeSlider",
			Value = { Min = low, Max = high },
			Min = minVal,
			Max = maxVal,
			Flag = flag,
			Callback = opts.Callback,
			_OnChangedCallbacks = {},
			_DepListeners = {},
		}

		local function format(n)
			return string.format("%." .. decimals .. "f", n) .. suffix
		end
		local function redraw()
			local a, b = pct(rangeObj.Value.Min), pct(rangeObj.Value.Max)
			handles.Min.Outer.Position = UDim2.fromScale(a, 0)
			handles.Max.Outer.Position = UDim2.fromScale(b, 0)
			fill.Position = UDim2.fromScale(a, 0)
			fill.Size = UDim2.fromScale(b - a, 1)
			valueLbl.Text = format(rangeObj.Value.Min) .. " - " .. format(rangeObj.Value.Max)
		end

		function rangeObj:Set(range, skipCb)
			if type(range) ~= "table" then
				return
			end
			local newLow = snap(tonumber(range.Min or range[1]) or self.Value.Min)
			local newHigh = snap(tonumber(range.Max or range[2]) or self.Value.Max)
			if newLow > newHigh then
				newLow, newHigh = newHigh, newLow
			end
			local changed = newLow ~= self.Value.Min or newHigh ~= self.Value.Max
			self.Value = { Min = newLow, Max = newHigh }
			redraw()
			if flag then
				Library.Flags[flag] = self.Value
			end
			if changed and not skipCb then
				if self.Callback then
					task.spawn(self.Callback, self.Value)
				end
				for _, fn in ipairs(self._OnChangedCallbacks) do
					task.spawn(fn, self.Value)
				end
			end
			for _, fn in ipairs(self._DepListeners) do
				pcall(fn)
			end
		end
		function rangeObj:SetValue(range)
			self:Set(range)
		end
		function rangeObj:OnChanged(fn)
			if type(fn) == "function" then
				table.insert(self._OnChangedCallbacks, fn)
			end
		end
		function rangeObj:SetVisible(v)
			holder.Visible = not not v
		end
		function rangeObj:Get()
			return self.Value.Min, self.Value.Max
		end

		local active = nil -- "Min", "Max", or "Either" while the handles overlap
		local hovering = false

		local function mouseValue()
			local scale = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
			local left = rail.AbsolutePosition.X / scale
			local width = math.max(1, rail.AbsoluteSize.X / scale)
			local p = math.clamp((Library:GetMouseLocation().X - left) / width, 0, 1)
			return snap(minVal + (maxVal - minVal) * p)
		end
		local function highlight()
			for key, handle in pairs(handles) do
				local on = active == key or active == "Either"
				handle.Core.BackgroundColor3 = Library.Theme[on and "accent" or "active text"]
			end
			titleLbl.TextColor3 = Library.Theme[active and "active text" or (hovering and "hover text" or "body text")]
		end
		local function drag()
			local v = mouseValue()
			local cur = rangeObj.Value
			if active == "Either" then
				if v == cur.Min then
					return
				end
				active = v < cur.Min and "Min" or "Max"
				highlight()
			end
			if active == "Min" then
				rangeObj:Set({ Min = math.min(v, cur.Max), Max = cur.Max })
			else
				rangeObj:Set({ Min = cur.Min, Max = math.max(v, cur.Min) })
			end
		end

		hitBtn.MouseEnter:Connect(function()
			hovering = true
			highlight()
		end)
		hitBtn.MouseLeave:Connect(function()
			hovering = false
			highlight()
		end)
		hitBtn.InputBegan:Connect(function(inp)
			if inp.UserInputType ~= Enum.UserInputType.MouseButton1 then
				return
			end
			-- grab whichever handle is closest to the click
			local v = mouseValue()
			local toMin = math.abs(v - rangeObj.Value.Min)
			local toMax = math.abs(v - rangeObj.Value.Max)
			if toMin < toMax then
				active = "Min"
			elseif toMax < toMin then
				active = "Max"
			elseif rangeObj.Value.Min == rangeObj.Value.Max then
				active = "Either"
			else
				active = "Max"
			end
			highlight()
			drag()
			Library:BeginDrag(function()
				if active then
					drag()
				end
			end, function()
				if active then
					active = nil
					highlight()
				end
			end)
		end)

		redraw()
		if flag then
			Library.Flags[flag] = rangeObj.Value
			Library.Options[flag] = rangeObj
			Library.FlagObjects[flag] = rangeObj
		end

		Library:BindTooltip(holder, opts.Tooltip, rangeObj)
		return rangeObj
	end

	function section:Button(opts)
		opts = opts or {}
		local row = Library:Create("Frame", {
			Name = "ButtonRow",
			Size = UDim2.new(1, 0, 0, 17),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)
		Library:Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 4),
		}, row)

		local entries = {}
		local function relayout()
			local n = #entries
			if n == 0 then
				return
			end
			local gap = 4 * (n - 1)
			for _, e in ipairs(entries) do
				e.Outer.Size = UDim2.new(1 / n, -(gap / n), 1, 0)
			end
		end

		local function addSubBtn(bOpts)
			bOpts = bOpts or {}
			local bName = bOpts.Name or "button"
			local outer, inner, fill, grad = Library:CreateBox(row, {
				Name = "Btn_" .. bName,
				Control = true,
				TopKey = "child top",
				BottomKey = "child bottom",
				LayoutOrder = #entries + 1,
			})
			local lbl = Library:Create("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = bName,
				TextSize = Library.ThemeSettings.TextSize,
				ZIndex = 2,
			}, fill)
			Library:RegisterTheme(lbl, "TextColor3", "active text")
			Library:RegisterFontTarget(lbl)

			local btn = Library:Create("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 3,
			}, outer)

			local hovering = false
			local confirming = false
			local token = 0

			local function setHover(state)
				hovering = state
				local targetBorder = state and Library.Theme["inner border"]:Lerp(Library.Theme["accent"], 0.65) or Library.Theme["inner border"]
				local targetText = confirming and Library.Theme["accent"] or (state and Library.Theme["active text"] or Library.Theme["hover text"])
				local targetFillTop = state and Library.Theme["active tab top"]:Lerp(Library.Theme["accent"], 0.14) or Library.Theme["child top"]
				local targetFillBot = state and Library.Theme["active tab bottom"]:Lerp(Library.Theme["accent"], 0.08) or Library.Theme["child bottom"]
				Library:Tween(inner, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundColor3 = targetBorder,
				})
				Library:Tween(lbl, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = targetText,
				})
				grad.Color = ColorSequence.new(targetFillTop, targetFillBot)
			end

			btn.MouseEnter:Connect(function()
				setHover(true)
			end)
			btn.MouseLeave:Connect(function()
				setHover(false)
			end)
			btn.MouseButton1Down:Connect(function()
				inner.BackgroundColor3 = Library.Theme["accent"]
				grad.Color = ColorSequence.new(
					Library.Theme["active tab top"]:Lerp(Library.Theme["accent"], 0.25),
					Library.Theme["active tab bottom"]:Lerp(Library.Theme["accent"], 0.18)
				)
			end)
			btn.MouseButton1Up:Connect(function()
				setHover(hovering)
			end)
			btn.MouseButton1Click:Connect(function()
				if bOpts.Confirm then
					if confirming then
						confirming = false
						token += 1
						lbl.Text = bName
						setHover(hovering)
						if bOpts.Callback then
							task.spawn(bOpts.Callback)
						end
					else
						confirming = true
						token += 1
						local mine = token
						lbl.Text = "confirm?"
						Library:Tween(lbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							TextColor3 = Library.Theme["accent"],
						})
						task.delay(3, function()
							if token == mine and lbl and lbl.Parent then
								confirming = false
								lbl.Text = bName
								setHover(hovering)
							end
						end)
					end
				else
					Library:Tween(lbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						TextColor3 = Library.Theme["accent"],
					})
					task.delay(0.12, function()
						if lbl and lbl.Parent then
							setHover(hovering)
						end
					end)
					if bOpts.Callback then
						task.spawn(bOpts.Callback)
					end
				end
			end)

			local item = { Outer = outer, Label = lbl }
			Library:BindTooltip(outer, bOpts.Tooltip, item)
			table.insert(entries, item)
			relayout()
			return item
		end

		addSubBtn(opts)

		local btnObj = { Frame = row }
		function btnObj:Button(moreOpts)
			addSubBtn(moreOpts)
			return self
		end
		function btnObj:AddButton(arg1, arg2)
			local bOpts
			if type(arg1) == "table" then
				bOpts = {
					Name = arg1.Text or arg1.Name or "button",
					Confirm = arg1.DoubleClick == true or arg1.Confirm == true,
					Callback = arg1.Func or arg1.Callback,
				}
			else
				bOpts = {
					Name = tostring(arg1 or "button"),
					Callback = arg2,
				}
			end
			addSubBtn(bOpts)
			return self
		end
		function btnObj:SetText(txt)
			if entries[1] then
				entries[1].Label.Text = txt
			end
		end
		function btnObj:SetVisible(v)
			row.Visible = not not v
		end
		return btnObj
	end

	function section:DoubleButton(opts)
		opts = opts or {}
		local b = self:Button(opts.Left or {})
		b:Button(opts.Right or {})
		return b
	end

	function section:List(opts)
		opts = opts or {}
		local name = opts.Name
		local optionsList = {}
		for _, v in ipairs(opts.Options or {}) do
			table.insert(optionsList, tostring(v))
		end
		local height = tonumber(opts.Height) or 92
		local isMulti = opts.Multi == true
		local flag = opts.Flag

		local value
		if isMulti then
			value = {}
			if type(opts.Default) == "table" then
				for _, v in ipairs(opts.Default) do
					value[tostring(v)] = true
				end
			end
		else
			value = opts.Default ~= nil and tostring(opts.Default) or (optionsList[1] or "")
		end

		local holder = Library:Create("Frame", {
			Name = "ListRow",
			Size = UDim2.new(1, 0, 0, name and (height + 14) or height),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		if name then
			local lbl = Library:Create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 12),
				BackgroundTransparency = 1,
				Text = name,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = Library.ThemeSettings.TextSize,
			}, holder)
			Library:RegisterTheme(lbl, "TextColor3", "active text")
			Library:RegisterFontTarget(lbl)
		end

		local _, _, boxFill = Library:CreateBox(holder, {
			Position = UDim2.fromOffset(0, name and 13 or 0),
			Size = UDim2.new(1, 0, 0, height),
			Control = true,
			TopKey = "child top",
			BottomKey = "child bottom",
		})

		local scroller = Library:Create("ScrollingFrame", {
			Position = UDim2.fromOffset(2, 2),
			Size = UDim2.new(1, -4, 1, -4),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 2,
			TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
			BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
			MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0),
		}, boxFill)
		Library:RegisterTheme(scroller, "ScrollBarImageColor3", "separator")
		Library:Create("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 1),
		}, scroller)

		local rowBtns = {}
		local function isSel(opt)
			if isMulti then
				return value[opt] == true
			end
			return value == opt
		end

		local function refreshColors()
			for _, b in ipairs(rowBtns) do
				local sel = isSel(b.Opt)
				Library:Tween(b.Label, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = sel and Library.Theme["accent"] or Library.Theme["body text"],
				})
				b.Bar.Visible = sel
			end
		end

		local listObj = {
			Type = "List",
			Value = value,
			Flag = flag,
			Callback = opts.Callback,
		}

		local function buildRows()
			for _, ch in ipairs(scroller:GetChildren()) do
				if ch:IsA("GuiObject") then
					ch:Destroy()
				end
			end
			table.clear(rowBtns)
			for i, optName in ipairs(optionsList) do
				local rBtn = Library:Create("TextButton", {
					Size = UDim2.new(1, 0, 0, 16),
					BackgroundColor3 = Library.Theme["active tab top"],
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
					LayoutOrder = i,
				}, scroller)
				local bar = Library:Create("Frame", {
					Position = UDim2.fromOffset(0, 2),
					Size = UDim2.new(0, 2, 1, -4),
					BorderSizePixel = 0,
					Visible = isSel(optName),
				}, rBtn)
				Library:RegisterTheme(bar, "BackgroundColor3", "accent")
				local txt = Library:Create("TextLabel", {
					Position = UDim2.fromOffset(6, 0),
					Size = UDim2.new(1, -10, 1, 0),
					BackgroundTransparency = 1,
					Text = optName,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextSize = Library.ThemeSettings.TextSize,
					TextColor3 = isSel(optName) and Library.Theme["accent"] or Library.Theme["body text"],
				}, rBtn)
				Library:RegisterFontTarget(txt)

				rBtn.MouseEnter:Connect(function()
					if not isSel(optName) then
						Library:Tween(txt, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							TextColor3 = Library.Theme["hover text"],
						})
					end
				end)
				rBtn.MouseLeave:Connect(function()
					if not isSel(optName) then
						Library:Tween(txt, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							TextColor3 = Library.Theme["body text"],
						})
					end
				end)
				rBtn.MouseButton1Click:Connect(function()
					listObj:Set(optName)
				end)
				table.insert(rowBtns, { Opt = optName, Label = txt, Bar = bar })
			end
		end

		function listObj:Set(v, skipCb)
			if isMulti then
				if type(v) == "table" then
					value = {}
					for _, k in ipairs(v) do
						value[tostring(k)] = true
					end
				else
					local s = tostring(v)
					value[s] = (not value[s]) or nil
				end
			else
				value = tostring(v or "")
			end
			self.Value = value
			refreshColors()
			if flag then
				Library.Flags[flag] = value
			end
			if not skipCb and self.Callback then
				task.spawn(self.Callback, value)
			end
		end

		function listObj:Get()
			return value
		end

		function listObj:SetOptions(newOpts)
			table.clear(optionsList)
			for _, v in ipairs(newOpts or {}) do
				table.insert(optionsList, tostring(v))
			end
			if not isMulti and not table.find(optionsList, value) then
				value = optionsList[1] or ""
				self.Value = value
			end
			buildRows()
		end

		table.insert(Library.ThemeRegistry, {
			Object = holder,
			Property = "BackgroundTransparency",
			Key = function()
				refreshColors()
				return 1
			end,
		})

		buildRows()
		if flag then
			Library.Flags[flag] = value
			Library.Options[flag] = listObj
			Library.FlagObjects[flag] = listObj
		end
		return listObj
	end

	function section:Textbox(opts)
		opts = opts or {}
		local flag = opts.Flag
		local value = opts.Default or ""

		local holder = Library:Create("Frame", {
			Name = "TextboxRow",
			Size = UDim2.new(1, 0, 0, opts.Name and 30 or 17),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		if opts.Name then
			local titleLbl = Library:Create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 12),
				BackgroundTransparency = 1,
				Text = opts.Name,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = Library.ThemeSettings.TextSize,
			}, holder)
			Library:RegisterTheme(titleLbl, "TextColor3", "active text")
			Library:RegisterFontTarget(titleLbl)
		end

		local _, inner, fill = Library:CreateBox(holder, {
			Position = UDim2.fromOffset(0, opts.Name and 13 or 0),
			Size = UDim2.new(1, 0, 0, 17),
			Control = true,
			TopKey = "child top",
			BottomKey = "child bottom",
			ClipsDescendants = true,
		})
		fill.ClipsDescendants = true

		local tb = Library:Create("TextBox", {
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -12, 1, 0),
			BackgroundTransparency = 1,
			Text = value,
			PlaceholderText = opts.Placeholder or "...",
			TextXAlignment = Enum.TextXAlignment.Left,
			TextSize = Library.ThemeSettings.TextSize,
			ClearTextOnFocus = opts.ClearOnFocus == true,
			ClipsDescendants = true,
		}, fill)
		Library:RegisterTheme(tb, "TextColor3", "active text")
		Library:RegisterTheme(tb, "PlaceholderColor3", "separator")
		Library:RegisterFontTarget(tb)

		local tbObj = {
			Type = "Textbox",
			Value = value,
			Flag = flag,
			Callback = opts.Callback,
			_OnChangedCallbacks = {},
			_DepListeners = {},
		}

		function tbObj:Set(txt, skipCb)
			txt = tostring(txt or "")
			if opts.Numeric then
				txt = txt:gsub("[^%d%.%-]", "")
			end
			self.Value = txt
			tb.Text = txt
			if flag then
				Library.Flags[flag] = txt
			end
			if not skipCb then
				if self.Callback then
					task.spawn(self.Callback, txt)
				end
				for _, fn in ipairs(self._OnChangedCallbacks) do
					task.spawn(fn, txt)
				end
			end
			for _, fn in ipairs(self._DepListeners) do
				pcall(fn)
			end
		end

		function tbObj:SetValue(txt)
			self:Set(txt)
		end

		function tbObj:OnChanged(fn)
			if type(fn) == "function" then
				table.insert(self._OnChangedCallbacks, fn)
			end
		end

		function tbObj:SetVisible(v)
			holder.Visible = not not v
		end

		function tbObj:Get()
			return self.Value
		end

		tb.Focused:Connect(function()
			Library:Tween(inner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = Library.Theme["accent"],
			})
		end)

		tb.FocusLost:Connect(function(enterPressed)
			Library:Tween(inner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = Library.Theme["inner border"],
			})
			if opts.Finished then
				if enterPressed then
					tbObj:Set(tb.Text)
				end
			else
				tbObj:Set(tb.Text)
			end
		end)

		if not opts.Finished then
			tb:GetPropertyChangedSignal("Text"):Connect(function()
				if tb:IsFocused() then
					tbObj.Value = tb.Text
					if flag then
						Library.Flags[flag] = tb.Text
					end
					if tbObj.Callback then
						task.spawn(tbObj.Callback, tb.Text)
					end
				end
			end)
		end

		if flag then
			Library.Flags[flag] = value
			Library.Options[flag] = tbObj
			Library.FlagObjects[flag] = tbObj
		end

		Library:BindTooltip(holder, opts.Tooltip, tbObj)
		return tbObj
	end

	function section:Dropdown(opts)
		opts = opts or {}
		local isMulti = opts.Multi == true
		local isMapValue = isMulti and (opts.MultiMap == true)
		local optionsList = {}
		for _, v in ipairs(opts.Options or opts.Values or {}) do
			table.insert(optionsList, tostring(v))
		end
		local maxVisible = opts.MaxVisible or 7
		local flag = opts.Flag
		local titleName = opts.Name or opts.Text

		local selected = nil
		local multiList = {}
		local multiMap = {}

		local function resolveSingleOption(rawVal)
			if rawVal == nil then
				return nil
			end
			if type(rawVal) == "number" and optionsList[rawVal] ~= nil then
				return optionsList[rawVal]
			end
			local s = tostring(rawVal)
			if table.find(optionsList, s) then
				return s
			end
			local low = string.lower(s)
			for _, candidate in ipairs(optionsList) do
				if string.lower(candidate) == low then
					return candidate
				end
			end
			return s
		end

		local function resolveMultiOption(rawVal)
			if rawVal == nil then
				return nil
			end
			if type(rawVal) == "number" and optionsList[rawVal] ~= nil then
				return optionsList[rawVal]
			end
			local s = tostring(rawVal)
			if table.find(optionsList, s) then
				return s
			end
			local low = string.lower(s)
			for _, candidate in ipairs(optionsList) do
				if string.lower(candidate) == low then
					return candidate
				end
			end
			return s
		end

		local function applyMultiTable(val)
			local parsed = {}
			local seen = {}
			local function push(raw)
				local s = resolveMultiOption(raw)
				if s ~= nil and not seen[s] then
					seen[s] = true
					table.insert(parsed, s)
				end
			end
			if type(val) == "table" then
				local n = #val
				for i = 1, n do
					if val[i] ~= nil then
						push(val[i])
					end
				end
				for k, v in pairs(val) do
					if type(k) == "number" then
						if k < 1 or k > n or k % 1 ~= 0 then
							push(v)
						end
					elseif v == true then
						push(k)
					end
				end
			end
			table.clear(multiList)
			table.clear(multiMap)
			for _, s in ipairs(parsed) do
				multiMap[s] = true
				table.insert(multiList, s)
			end
		end

		if isMulti then
			if type(opts.Default) == "table" then
				applyMultiTable(opts.Default)
			end
		else
			if opts.Default ~= nil then
				selected = resolveSingleOption(opts.Default)
			elseif #optionsList > 0 then
				selected = optionsList[1]
			end
		end

		local holder = Library:Create("Frame", {
			Name = "DropdownRow",
			Size = UDim2.new(1, 0, 0, titleName and 30 or 17),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		if titleName then
			local titleLbl = Library:Create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 12),
				BackgroundTransparency = 1,
				Text = titleName,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextSize = Library.ThemeSettings.TextSize,
			}, holder)
			Library:RegisterTheme(titleLbl, "TextColor3", "body text")
			Library:RegisterFontTarget(titleLbl)
		end

		local outer, inner, fill = Library:CreateBox(holder, {
			Position = UDim2.fromOffset(0, titleName and 13 or 0),
			Size = UDim2.new(1, 0, 0, 17),
			Control = true,
			TopKey = "child top",
			BottomKey = "child bottom",
		})

		local valueText = Library:Create("TextLabel", {
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -20, 1, 0),
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextSize = Library.ThemeSettings.TextSize,
		}, fill)
		Library:RegisterTheme(valueText, "TextColor3", "active text")
		Library:RegisterFontTarget(valueText)

		local arrowFrame = Library:Create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -5, 0.5, 0),
			Size = UDim2.fromOffset(7, 7),
			BackgroundTransparency = 1,
		}, fill)
		local arrowH = Library:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(7, 1),
			BorderSizePixel = 0,
		}, arrowFrame)
		local arrowV = Library:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(1, 7),
			BorderSizePixel = 0,
		}, arrowFrame)
		Library:RegisterTheme(arrowH, "BackgroundColor3", "body text")
		Library:RegisterTheme(arrowV, "BackgroundColor3", "body text")

		local clickBtn = Library:Create("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 3,
		}, outer)

		local ddObj = {
			Type = "Dropdown",
			Multi = isMulti,
			MultiMap = isMapValue,
			Options = optionsList,
			Value = isMulti and (isMapValue and multiMap or multiList) or selected,
			Map = multiMap,
			Flag = flag,
			Callback = opts.Callback,
			_OnChangedCallbacks = {},
			_DepListeners = {},
		}

		local function updateDisplay()
			if isMulti then
				if #multiList == 0 then
					valueText.Text = "none"
					valueText.TextColor3 = Library.Theme["body text"]
				else
					valueText.Text = table.concat(multiList, ", ")
					valueText.TextColor3 = Library.Theme["active text"]
				end
			else
				valueText.Text = selected or "none"
				valueText.TextColor3 = selected and Library.Theme["active text"] or Library.Theme["body text"]
			end
		end
		updateDisplay()

		local activePopup = nil

		function ddObj:IsSelected(opt)
			if isMulti then
				return multiMap[opt] == true
			end
			return selected == opt
		end

		function ddObj:Set(val, skipCb)
			if isMulti then
				applyMultiTable(val)
				self.Value = isMapValue and multiMap or multiList
			else
				selected = val ~= nil and resolveSingleOption(val) or nil
				self.Value = selected
			end
			updateDisplay()
			if flag then
				Library.Flags[flag] = self.Value
			end
			if activePopup and activePopup.RefreshRows then
				activePopup.RefreshRows()
			end
			if not skipCb then
				if self.Callback then
					task.spawn(self.Callback, self.Value)
				end
				for _, fn in ipairs(self._OnChangedCallbacks) do
					task.spawn(fn, self.Value)
				end
			end
			for _, fn in ipairs(self._DepListeners) do
				pcall(fn)
			end
		end

		function ddObj:SetValue(val)
			self:Set(val)
		end

		function ddObj:OnChanged(fn)
			if type(fn) == "function" then
				table.insert(self._OnChangedCallbacks, fn)
			end
		end

		function ddObj:SetVisible(v)
			holder.Visible = not not v
		end

		function ddObj:Get()
			return self.Value
		end

		function ddObj:Refresh(newOpts, keepSelection)
			table.clear(optionsList)
			for _, v in ipairs(newOpts or {}) do
				table.insert(optionsList, tostring(v))
			end
			if not keepSelection then
				if isMulti then
					self:Set({}, true)
				else
					self:Set(optionsList[1], true)
				end
			end
			if activePopup and activePopup.IsOpen then
				activePopup:Close()
			end
		end

		function ddObj:SetValues(newOpts)
			table.clear(optionsList)
			for _, v in ipairs(newOpts or {}) do
				table.insert(optionsList, tostring(v))
			end
			if isMulti then
				local kept = {}
				for _, item in ipairs(multiList) do
					if table.find(optionsList, item) then
						kept[item] = true
					end
				end
				self:Set(kept, true)
			else
				if selected and not table.find(optionsList, selected) then
					self:Set(optionsList[1], true)
				elseif not selected and #optionsList > 0 then
					self:Set(optionsList[1], true)
				end
			end
			if activePopup and activePopup.IsOpen then
				activePopup:Close()
			end
		end

		local function openDropdown()
			if activePopup and activePopup.IsOpen then
				activePopup:Close()
				return
			end
			Library:CloseAllPopups()

			local scaleVal = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
			local ap = Library:GetScreenPos(outer)
			local asz = outer.AbsoluteSize / scaleVal
			local vp = Library:GetViewportSize()

			local rowH = 16
			local visCount = math.min(maxVisible, math.max(1, #optionsList))
			local popH = visCount * rowH + 6
			local popW = asz.X
			local openUp = (ap.Y + asz.Y + 2 + popH > vp.Y - 6)
			local py = openUp and math.max(popH + 6, ap.Y - 2) or (ap.Y + asz.Y + 2)

			arrowV.Visible = false
			Library:Tween(inner, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = Library.Theme["accent"],
			})

			local pOuter, pInner, pFill = Library:CreateBox(Library.PopupLayer, {
				Name = "DropdownPopup",
				AnchorPoint = openUp and Vector2.new(0, 1) or Vector2.new(0, 0),
				Position = UDim2.fromOffset(ap.X, py),
				Size = UDim2.fromOffset(popW, 0),
				TopKey = "child top",
				BottomKey = "child bottom",
				InnerBorderKey = "inner border",
				ZIndex = 60,
				ClipsDescendants = true,
			})
			pOuter.BackgroundTransparency = 1
			pInner.BackgroundTransparency = 1
			pFill.BackgroundTransparency = 1

			local scroller = Library:Create("ScrollingFrame", {
				Position = UDim2.fromOffset(2, 2),
				Size = UDim2.new(1, -4, 1, -4),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				CanvasSize = UDim2.fromOffset(0, #optionsList * rowH),
				ZIndex = 62,
			}, pFill)
			Library:RegisterTheme(scroller, "ScrollBarImageColor3", "separator")

			Library:Create("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, scroller)

			local rowWidgets = {}
			for i, optName in ipairs(optionsList) do
				local rFrame = Library:Create("TextButton", {
					Size = UDim2.new(1, 0, 0, rowH),
					BackgroundColor3 = Library.Theme["active tab top"],
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
					LayoutOrder = i,
					ZIndex = 63,
				}, scroller)

				local bar = Library:Create("Frame", {
					Position = UDim2.fromOffset(0, 2),
					Size = UDim2.new(0, 2, 1, -4),
					BorderSizePixel = 0,
					Visible = ddObj:IsSelected(optName),
					ZIndex = 64,
				}, rFrame)
				Library:RegisterTheme(bar, "BackgroundColor3", "accent")

				local rTxt = Library:Create("TextLabel", {
					Position = UDim2.fromOffset(7, 0),
					Size = UDim2.new(1, -12, 1, 0),
					BackgroundTransparency = 1,
					Text = optName,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextSize = Library.ThemeSettings.TextSize,
					TextTransparency = 1,
					ZIndex = 64,
				}, rFrame)
				Library:RegisterFontTarget(rTxt)

				local isRowHovered = false
				local function syncRowStyle(hovering)
					if hovering ~= nil then
						isRowHovered = hovering
					end
					local sel = ddObj:IsSelected(optName)
					bar.Visible = sel
					local targetCol = sel and Library.Theme["accent"] or (isRowHovered and Library.Theme["hover text"] or Library.Theme["body text"])
					Library:Tween(rTxt, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						TextColor3 = targetCol,
					})
					Library:Tween(rFrame, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundTransparency = isRowHovered and 0.65 or 1,
					})
				end

				rTxt.TextColor3 = ddObj:IsSelected(optName) and Library.Theme["accent"] or Library.Theme["body text"]
				Library:Tween(rTxt, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextTransparency = 0,
				})

				rFrame.MouseEnter:Connect(function()
					syncRowStyle(true)
				end)
				rFrame.MouseLeave:Connect(function()
					syncRowStyle(false)
				end)
				rFrame.MouseButton1Down:Connect(function()
					if isMulti then
						local nextList = {}
						local removing = multiMap[optName] == true
						for _, item in ipairs(multiList) do
							if not (removing and item == optName) then
								table.insert(nextList, item)
							end
						end
						if not removing then
							table.insert(nextList, optName)
						end
						ddObj:Set(nextList)
					else
						ddObj:Set(optName)
						if activePopup then
							activePopup:Close()
						end
					end
				end)

				table.insert(rowWidgets, { Sync = syncRowStyle, Label = rTxt })
			end

			Library:Tween(pOuter, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				Size = UDim2.fromOffset(popW, popH),
				BackgroundTransparency = 0,
			})
			Library:Tween(pInner, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				BackgroundTransparency = 0,
			})
			Library:Tween(pFill, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				BackgroundTransparency = 0,
			})

			local popup = { IsOpen = true }
			local posConn
			local function syncPopupPos()
				if not pOuter or not pOuter.Parent or not outer or not outer.Parent then return end
				local sVal = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
				local curAp = Library:GetScreenPos(outer)
				local curSz = outer.AbsoluteSize / sVal
				local curVp = Library:GetViewportSize()
				local curUp = (curAp.Y + curSz.Y + 2 + popH > curVp.Y - 6)
				local curPy = curUp and math.max(popH + 6, curAp.Y - 2) or (curAp.Y + curSz.Y + 2)
				pOuter.AnchorPoint = curUp and Vector2.new(0, 1) or Vector2.new(0, 0)
				pOuter.Position = UDim2.fromOffset(curAp.X, curPy)
			end
			posConn = outer:GetPropertyChangedSignal("AbsolutePosition"):Connect(syncPopupPos)
			function popup.RefreshRows()
				for _, rw in ipairs(rowWidgets) do
					rw.Sync()
				end
			end

			function popup:IsPointInside(pt)
				if not pOuter or not pOuter.Parent then
					return false
				end
				local p = Library:GetScreenPos(pOuter)
				local sz = pOuter.AbsoluteSize / scaleVal
				return pt.X >= p.X and pt.X <= p.X + sz.X and pt.Y >= p.Y and pt.Y <= p.Y + sz.Y
			end

			function popup:Close()
				if not self.IsOpen then
					return
				end
				self.IsOpen = false
				activePopup = nil
				if posConn then
					pcall(function() posConn:Disconnect() end)
					posConn = nil
				end
				arrowV.Visible = true
				Library:UnregisterPopup(self)
				Library:Tween(inner, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundColor3 = Library.Theme["inner border"],
				})
				for _, rw in ipairs(rowWidgets) do
					Library:Tween(rw.Label, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
						TextTransparency = 1,
					})
				end
				Library:Tween(pFill, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					BackgroundTransparency = 1,
				})
				Library:Tween(pInner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					BackgroundTransparency = 1,
				})
				local tw = Library:Tween(pOuter, TweenInfo.new(0.13, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
					Size = UDim2.fromOffset(popW, 0),
					BackgroundTransparency = 1,
				})
				tw.Completed:Connect(function()
					if pOuter and pOuter.Parent then
						pOuter:Destroy()
					end
				end)
			end

			activePopup = popup
			Library:RegisterPopup(popup)
		end

		clickBtn.MouseEnter:Connect(function()
			if not (activePopup and activePopup.IsOpen) then
				Library:Tween(inner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundColor3 = Library.Theme["inner border"]:Lerp(Library.Theme["accent"], 0.4),
				})
			end
		end)
		clickBtn.MouseLeave:Connect(function()
			if not (activePopup and activePopup.IsOpen) then
				Library:Tween(inner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundColor3 = Library.Theme["inner border"],
				})
			end
		end)
		clickBtn.MouseButton1Click:Connect(openDropdown)

		if flag then
			Library.Flags[flag] = ddObj.Value
			Library.Options[flag] = ddObj
			Library.FlagObjects[flag] = ddObj
		end

		Library:BindTooltip(holder, opts.Tooltip, ddObj)
		return ddObj
	end

	function section:DualSlider(idx1, info1, idx2, info2)
		info1 = info1 or {}
		info2 = info2 or {}
		local rowHolder = Library:Create("Frame", {
			Name = "DualSliderRow",
			Size = UDim2.new(1, 0, 0, 21),
			BackgroundTransparency = 1,
			LayoutOrder = section:NextOrder(),
		}, content)

		local function buildHalf(flagName, info, isRight)
			local minVal = info.Min or 0
			local maxVal = info.Max or 100
			local decimals = info.Decimals
			if decimals == nil then
				decimals = info.Rounding
			end
			if decimals == nil then
				decimals = 1
			end
			local increment = info.Increment or (10 ^ (-decimals))
			local suffix = info.Suffix or ""
			local value = math.clamp(info.Default ~= nil and info.Default or minVal, minVal, maxVal)

			local halfFrame = Library:Create("Frame", {
				Position = isRight and UDim2.new(0.5, 3, 0, 0) or UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(0.5, -3, 1, 0),
				BackgroundTransparency = 1,
			}, rowHolder)

			local titleLbl = Library:Create("TextLabel", {
				Size = UDim2.new(0.58, 0, 0, 12),
				BackgroundTransparency = 1,
				Text = info.Text or info.Name or "slider",
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextSize = Library.ThemeSettings.TextSize,
			}, halfFrame)
			Library:RegisterTheme(titleLbl, "TextColor3", "body text")
			Library:RegisterFontTarget(titleLbl)

			local valueLbl = Library:Create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.fromScale(1, 0),
				Size = UDim2.new(0.42, 0, 0, 12),
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = Library.ThemeSettings.TextSize,
				ZIndex = 3,
			}, halfFrame)
			Library:RegisterTheme(valueLbl, "TextColor3", "active text")
			Library:RegisterFontTarget(valueLbl)

			local trackOuter = Library:Create("Frame", {
				Position = UDim2.fromOffset(0, 13),
				Size = UDim2.new(1, 0, 0, 7),
				BorderSizePixel = 0,
			}, halfFrame)
			Library:RegisterTheme(trackOuter, "BackgroundColor3", "outer border")

			local trackInner = Library:Create("Frame", {
				Position = UDim2.fromOffset(1, 1),
				Size = UDim2.new(1, -2, 1, -2),
				BorderSizePixel = 0,
			}, trackOuter)
			Library:RegisterTheme(trackInner, "BackgroundColor3", "inner border")

			local trackFillBg = Library:Create("Frame", {
				Position = UDim2.fromOffset(1, 1),
				Size = UDim2.new(1, -2, 1, -2),
				BorderSizePixel = 0,
				ClipsDescendants = true,
			}, trackInner)
			Library:RegisterTheme(trackFillBg, "BackgroundColor3", "child bottom")

			local initialPct = (maxVal > minVal) and ((value - minVal) / (maxVal - minVal)) or 0
			local fillBar = Library:Create("Frame", {
				Size = UDim2.fromScale(initialPct, 1),
				BackgroundColor3 = Library.Theme["accent"],
				BorderSizePixel = 0,
				ZIndex = 3,
			}, trackFillBg)
			Library:RegisterTheme(fillBar, "BackgroundColor3", "accent")
			Library:Create("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(185, 185, 185)),
			}, fillBar)

			local dragBtn = Library:Create("TextButton", {
				Position = UDim2.fromOffset(0, 11),
				Size = UDim2.new(1, 0, 0, 12),
				BackgroundTransparency = 1,
				Text = "",
				ZIndex = 5,
			}, halfFrame)

			local function formatNum(n)
				if decimals <= 0 then
					return tostring(math.round(n)) .. suffix
				end
				local fmt = "%." .. tostring(decimals) .. "f"
				local s = string.format(fmt, n)
				if s == "-0." .. string.rep("0", decimals) or s == "-0" then
					s = s:sub(2)
				end
				return s .. suffix
			end
			valueLbl.Text = formatNum(value)

			local targetPct = initialPct
			local lerpState = {
				Bar = fillBar,
				Holder = rowHolder,
				Shell = shell,
				Target = initialPct,
				Visual = initialPct,
				Active = false,
			}
			local dragging = false
			local hovering = false

			local sObj = {
				Type = "Slider",
				Value = value,
				Min = minVal,
				Max = maxVal,
				Suffix = suffix,
				Flag = flagName,
				Callback = info.Callback,
				_OnChangedCallbacks = {},
				_DepListeners = {},
			}

			function sObj:Set(newVal, skipCb)
				local num = tonumber(newVal)
				if not num then
					return
				end
				local snapped = math.round((num - minVal) / increment) * increment + minVal
				snapped = math.clamp(snapped, minVal, maxVal)
				local pow = 10 ^ decimals
				snapped = math.round(snapped * pow) / pow
				self.Value = snapped
				targetPct = (maxVal > minVal) and ((snapped - minVal) / (maxVal - minVal)) or 0
				lerpState.Target = targetPct
				if not lerpState.Active then
					lerpState.Active = true
					table.insert(Library._ActiveSliderLerps, lerpState)
				end
				valueLbl.Text = formatNum(snapped)
				if flagName then
					Library.Flags[flagName] = snapped
				end
				if not skipCb then
					if self.Callback then
						task.spawn(self.Callback, snapped)
					end
					for _, fn in ipairs(self._OnChangedCallbacks) do
						task.spawn(fn, snapped)
					end
				end
				for _, fn in ipairs(self._DepListeners) do
					pcall(fn)
				end
			end

			function sObj:SetValue(newVal)
				self:Set(newVal)
			end

			function sObj:OnChanged(fn)
				if type(fn) == "function" then
					table.insert(self._OnChangedCallbacks, fn)
				end
			end

			function sObj:Get()
				return self.Value
			end

			local function updateFromMouse()
				local scaleVal = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
				local mx = Library:GetMouseLocation().X
				local p = trackFillBg.AbsolutePosition.X / scaleVal
				local w = math.max(1, trackFillBg.AbsoluteSize.X / scaleVal)
				local pct = math.clamp((mx - p) / w, 0, 1)
				sObj:Set(minVal + (maxVal - minVal) * pct)
			end

			dragBtn.MouseEnter:Connect(function()
				hovering = true
				if not dragging then
					Library:Tween(titleLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						TextColor3 = Library.Theme["hover text"],
					})
				end
			end)
			dragBtn.MouseLeave:Connect(function()
				hovering = false
				if not dragging then
					Library:Tween(titleLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						TextColor3 = Library.Theme["body text"],
					})
				end
			end)
			dragBtn.InputBegan:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseButton1 then
					dragging = true
					titleLbl.TextColor3 = Library.Theme["active text"]
					updateFromMouse()
					Library:BeginDrag(function()
						if dragging then
							updateFromMouse()
						end
					end, function()
						if dragging then
							dragging = false
							Library:Tween(titleLbl, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								TextColor3 = hovering and Library.Theme["hover text"] or Library.Theme["body text"],
							})
						end
					end)
				end
			end)
			if flagName then
				Library.Flags[flagName] = value
				Library.Options[flagName] = sObj
				Library.FlagObjects[flagName] = sObj
			end
			Library:BindTooltip(halfFrame, info.Tooltip, sObj)
			return sObj
		end

		return buildHalf(idx1, info1, false), buildHalf(idx2, info2, true)
	end

	function section:DependencyBox()
		local depOuter = Library:Create("Frame", {
			Name = "DependencyBox",
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Visible = false,
			LayoutOrder = section:NextOrder(),
		}, content)

		local depRail = Library:Create("Frame", {
			Name = "DependencyRail",
			Position = UDim2.fromOffset(3, 0),
			Size = UDim2.new(0, 1, 1, 0),
			BorderSizePixel = 0,
		}, depOuter)
		Library:RegisterTheme(depRail, "BackgroundColor3", function(t)
			return t["inner border"]:Lerp(t["accent"], 0.75)
		end)

		local depDepth = (section._DepDepth or 0) + 1
		local parentIndent = section._DepIndent or 0
		local indent = depDepth > 1 and 7 or 9
		Library:SetFadeBase(shell, depRail, "BackgroundTransparency", 0.4)

		-- nested boxes hang off their parent's rail with a small elbow so the
		-- whole dependency tree reads as one connected line
		local elbow
		if depDepth > 1 then
			elbow = Library:Create("Frame", {
				Name = "DependencyElbow",
				Position = UDim2.fromOffset(3 - parentIndent, 0),
				Size = UDim2.fromOffset(math.max(1, parentIndent - 1), 1),
				BorderSizePixel = 0,
			}, depOuter)
			Library:RegisterTheme(elbow, "BackgroundColor3", function(t)
				return t["inner border"]:Lerp(t["accent"], 0.75)
			end)
			Library:SetFadeBase(shell, elbow, "BackgroundTransparency", 0.4)
		end

		-- consecutive visible boxes share one unbroken line: each box stretches its
		-- rail up over the gap to the box above it. Hidden and empty boxes are skipped.
		local function refreshRail()
			local parent = depOuter.Parent
			if not parent or depOuter.AbsoluteSize.Y <= 0 then
				return
			end
			local order = depOuter.LayoutOrder
			local above
			local empties = {}
			for _, sib in ipairs(parent:GetChildren()) do
				if sib:IsA("GuiObject") and sib.Visible and sib.LayoutOrder < order then
					if sib.Name == "DependencyBox" and sib.AbsoluteSize.Y <= 0 then
						table.insert(empties, sib.LayoutOrder)
					elseif not above or sib.LayoutOrder > above.LayoutOrder then
						above = sib
					end
				end
			end
			local gap = 0
			local joined = above ~= nil and above.Name == "DependencyBox"
			if joined then
				local layout = parent:FindFirstChildOfClass("UIListLayout")
				local pad = layout and layout.Padding.Offset or 0
				gap = pad
				for _, emptyOrder in ipairs(empties) do
					if emptyOrder > above.LayoutOrder then
						gap += pad
					end
				end
			end
			depRail.Position = UDim2.fromOffset(2, -gap)
			depRail.Size = UDim2.new(0, 1, 1, gap)
			if elbow then
				elbow.Visible = not joined
			end
		end
		depOuter:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			Library:QueueDepRailRefresh()
		end)

		local depInner = Library:Create("Frame", {
			Name = "DependencyContent",
			Position = UDim2.fromOffset(indent, 0),
			Size = UDim2.new(1, -indent, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, depOuter)

		local depLayout = Library:Create("UIListLayout", {
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, depInner)

		local depBox = {
			Outer = depOuter,
			Content = depInner,
			Container = depInner,
			Layout = depLayout,
			Dependencies = {},
			_Order = 0,
			_DepDepth = depDepth,
			_DepIndent = indent,
			_RefreshRail = refreshRail,
			Path = section.Path,
			Host = section,
		}

		function depBox:NextOrder()
			self._Order += 1
			return self._Order
		end

		function depBox:Update()
			local show = true
			for _, dep in ipairs(self.Dependencies) do
				local ctrl = dep[1]
				local expected = dep[2]
				if type(ctrl) == "table" then
					local val
					if ctrl.Type == "Dropdown" and ctrl.Multi and type(expected) == "string" and ctrl.IsSelected then
						val = ctrl:IsSelected(expected)
						if not val then
							show = false
							break
						end
					else
						if ctrl.GetState and ctrl.Type == "Keybind" then
							val = ctrl:GetState()
						else
							val = ctrl.Value
						end
						if val ~= expected then
							show = false
							break
						end
					end
				elseif ctrl == false then
					show = false
					break
				end
			end
			local wasVisible = depOuter.Visible
			depOuter.Visible = show
			if show and not wasVisible then
				Library:SyncContainerFades(shell, depOuter)
			end
			Library:QueueDepRailRefresh()
		end

		function depBox:SetupDependencies(deps)
			self.Dependencies = deps or {}
			for _, dep in ipairs(self.Dependencies) do
				local ctrl = dep[1]
				if type(ctrl) == "table" then
					if type(ctrl._DepListeners) == "table" then
						table.insert(ctrl._DepListeners, function()
							self:Update()
						end)
					elseif type(ctrl.OnChanged) == "function" then
						pcall(function()
							ctrl:OnChanged(function()
								self:Update()
							end)
						end)
					end
				end
			end
			self:Update()
		end

		table.insert(Library._Dependencies, depBox)
		Library:AttachSectionMethods(depBox, shell)
		return depBox
	end

	for method, kind in pairs({ Toggle = "toggle", Slider = "slider", RangeSlider = "slider", Dropdown = "dropdown", Textbox = "textbox", Button = "button", Label = "label", List = "list", DualSlider = "slider" }) do
		local build = section[method]
		section[method] = function(this, ...)
			local results = table.pack(build(this, ...))
			local first, second, _, fourth = ...
			local name
			if method == "DualSlider" then
				local a, b = second or {}, fourth or {}
				name = (a.Text or a.Name or tostring(first)) .. " / " .. (b.Text or b.Name or "")
			elseif type(first) == "table" then
				name = first.Name or first.Text or first.Flag
			else
				name = first
			end
			for _, row in ipairs(this.Content:GetChildren()) do
				if row:IsA("GuiObject") and row.LayoutOrder == this._Order then
					table.insert(Library._Features, { Name = tostring(name or kind), Kind = kind, Row = row, Host = this, Obj = results[1] })
					break
				end
			end
			return table.unpack(results, 1, results.n)
		end
	end

	Library:AttachLinoriaMethods(section)
end

function Library:BindExclusiveToggles(groupName, list)
	if type(groupName) ~= "string" or groupName == "" or type(list) ~= "table" then
		return
	end
	for i = 1, #list do
		local tgl = list[i]
		if type(tgl) == "table" and type(tgl.SetMutexGroup) == "function" then
			tgl:SetMutexGroup(groupName)
		end
	end
end

function Library:AttachLinoriaMethods(target)
	function target:AddToggle(idx, info)
		info = info or {}
		return self:Toggle({
			Name = info.Text or info.Name or tostring(idx),
			Default = info.Default,
			Risky = info.Risky == true,
			Disabled = info.Disabled == true,
			MutexGroup = info.MutexGroup,
			Flag = idx,
			Tooltip = info.Tooltip or info.DisabledTooltip,
			Callback = info.Callback,
		})
	end

	function target:AddSlider(idx, info)
		info = info or {}
		return self:Slider({
			Name = info.Text or info.Name or tostring(idx),
			Min = info.Min,
			Max = info.Max,
			Default = info.Default,
			Decimals = info.Rounding ~= nil and info.Rounding or info.Decimals,
			Increment = info.Increment,
			Suffix = info.Suffix,
			Compact = info.Compact,
			Flag = idx,
			Tooltip = info.Tooltip,
			Callback = info.Callback,
		})
	end

	function target:AddRangeSlider(idx, info)
		info = info or {}
		return self:RangeSlider({
			Name = info.Text or info.Name or tostring(idx),
			Min = info.Min,
			Max = info.Max,
			Default = info.Default,
			Decimals = info.Rounding,
			Increment = info.Increment,
			Suffix = info.Suffix,
			Flag = idx,
			Tooltip = info.Tooltip,
			Callback = info.Callback,
		})
	end

	function target:AddDropdown(idx, info)
		info = info or {}
		return self:Dropdown({
			Name = info.Text or info.Name,
			Options = info.Values or info.Options or {},
			Default = info.Default,
			Multi = info.Multi == true,
			MultiMap = true,
			MaxVisible = info.MaxVisible,
			Flag = idx,
			Tooltip = info.Tooltip,
			Callback = info.Callback,
		})
	end

	function target:AddInput(idx, info)
		info = info or {}
		return self:Textbox({
			Name = info.Text or info.Name,
			Default = info.Default or "",
			Placeholder = info.Placeholder or "...",
			Numeric = info.Numeric,
			Finished = info.Finished,
			Flag = idx,
			Tooltip = info.Tooltip,
			Callback = info.Callback,
		})
	end

	function target:AddButton(arg1, arg2)
		if type(arg1) == "table" then
			return self:Button({
				Name = arg1.Text or arg1.Name or "button",
				Confirm = arg1.DoubleClick == true or arg1.Confirm == true,
				Tooltip = arg1.Tooltip,
				Callback = arg1.Func or arg1.Callback,
			})
		end
		return self:Button({
			Name = tostring(arg1 or "button"),
			Callback = arg2,
		})
	end

	function target:AddLabel(text, doesWrap)
		if type(text) == "table" then
			return self:Label(text)
		end
		return self:Label({
			Name = tostring(text or ""),
			DoesWrap = doesWrap == true,
		})
	end

	function target:AddDivider()
		return self:Divider()
	end

	function target:AddBlank()
	end

	function target:Resize()
	end

	function target:AddDependencyBox()
		return self:DependencyBox()
	end

	function target:AddDualSliders(idx1, info1, idx2, info2)
		return self:DualSlider(idx1, info1, idx2, info2)
	end
end

function Library:CreateTabView(parent, shell, opts)
	opts = opts or {}
	local tabBoxOuter = self:Create("Frame", {
		Name = "TabBarBox",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, 26),
		BorderSizePixel = 0,
		ZIndex = 4,
	}, parent)
	self:RegisterTheme(tabBoxOuter, "BackgroundColor3", "outer border")

	local tabBoxInner = self:Create("Frame", {
		Name = "TabBarInner",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		ZIndex = 4,
	}, tabBoxOuter)
	self:RegisterTheme(tabBoxInner, "BackgroundColor3", "inner border")

	local tabBoxRecess = self:Create("Frame", {
		Name = "TabBarRecess",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		ZIndex = 4,
	}, tabBoxInner)
	self:RegisterTheme(tabBoxRecess, "BackgroundColor3", "outer border")

	local tabBar = self:Create("Frame", {
		Name = "TabBar",
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(1, -2, 1, -2),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 4,
	}, tabBoxRecess)
	local tabBarGrad = self:Create("UIGradient", {
		Rotation = 90,
	}, tabBar)
	self:RegisterGradient(tabBarGrad, "tab top", "tab bottom")

	local _, _, pagesFill = self:CreateBox(parent, {
		Name = "PagesWell",
		Position = UDim2.fromOffset(0, 30),
		Size = UDim2.new(1, 0, 1, -30),
		TopKey = function(t)
			return t["child bottom"]:Lerp(t["container top"], 0.35)
		end,
		BottomKey = "child bottom",
		ZIndex = 3,
	})
	if shell then
		shell.WellFill = pagesFill
	end

	local pagesHolder = self:Create("Frame", {
		Name = "PagesHolder",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 4,
		ClipsDescendants = true,
	}, pagesFill)

	local view = {
		PagesFill = pagesFill,
		TabBar = tabBar,
		Tabs = {},
		ActiveTab = nil,
		OnTabChanged = opts.OnTabChanged,
		Columns = opts.Columns or 2,
		PagesHolder = pagesHolder,
		Shell = shell,
	}
	if shell then
		shell._TabView = view
	end

	local fitQueued = false
	local function fitWindow()
		fitQueued = false
		local tab = view.ActiveTab
		if not tab or not shell.Frame.Visible then
			return
		end
		local col = tab.Columns.Left
		local layout = col:FindFirstChildOfClass("UIListLayout")
		local scale = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
		local content = layout.AbsoluteContentSize.Y / scale
		if content <= 0 then
			return
		end
		-- swap the column's visible height for what it actually needs (+8 = its padding)
		local fitH = math.floor(shell.Size.Y - col.AbsoluteSize.Y / scale + content + 8 + 0.5)
		shell._FitHeight = fitH
		local height = math.min(fitH, shell._UserHeight or shell._DesignHeight)
		if math.abs(height - shell.Size.Y) > 1 then
			shell.Size = Vector2.new(shell.Size.X, height)
			shell.Frame.Size = UDim2.fromOffset(shell.Size.X, height)
		end
	end
	local function queueFit()
		if shell and shell.FitContent and not fitQueued then
			fitQueued = true
			task.defer(fitWindow)
		end
	end
	if shell and shell.FitContent then
		shell.Frame:GetPropertyChangedSignal("Visible"):Connect(queueFit)
	end

	local function layoutTabButtons()
		local count = #view.Tabs
		if count == 0 then
			return
		end
		for i, tab in ipairs(view.Tabs) do
			local w = 1 / count
			tab.Outer.Position = UDim2.fromScale((i - 1) * w, 0)
			tab.Outer.Size = UDim2.new(w, 0, 1, 0)
		end
	end

	function view:SelectTab(tab, smooth)
		if self.ActiveTab == tab then
			return
		end
		Library:CloseAllPopups()
		if shell then
			if shell._Animating then
				shell._AnimList = nil
			end
			if tab._SyncedEpoch ~= shell._FadeEpoch or tab._SyncedAlpha ~= shell._ContentAlpha then
				Library:SyncContainerFades(shell, tab.Page)
				tab._SyncedEpoch = shell._FadeEpoch
				tab._SyncedAlpha = shell._ContentAlpha
			end
		end
		local prevTab = self.ActiveTab
		local prevIdx, nextIdx
		if smooth and prevTab then
			for i, t in ipairs(self.Tabs) do
				if t == prevTab then
					prevIdx = i
				end
				if t == tab then
					nextIdx = i
				end
			end
		end
		self._SwitchEpoch = (self._SwitchEpoch or 0) + 1
		local switchEp = self._SwitchEpoch
		local slideOutPrev = (smooth == true and prevTab ~= nil and prevIdx ~= nil and nextIdx ~= nil)
		local dir = (slideOutPrev and nextIdx < prevIdx) and -1 or 1
		for _, t in ipairs(self.Tabs) do
			local isAct = (t == tab)
			Library:SetFadeBase(shell, t.Fill, "BackgroundTransparency", isAct and 0 or 1)
			if isAct then
				t.Page.Visible = true
				Library:Tween(t.Label, TweenInfo.new(smooth and 0.24 or 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["active text"],
				})
				if slideOutPrev then
					t.Page.Position = UDim2.fromOffset(dir * 26, 0)
					Library:Tween(t.Page, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
						Position = UDim2.fromOffset(0, 0),
					})
				else
					t.Page.Position = UDim2.fromOffset(0, 4)
					Library:Tween(t.Page, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
						Position = UDim2.fromOffset(0, 0),
					})
				end
				if t._SyncSizes then
					for _, fn in ipairs(t._SyncSizes) do
						fn()
					end
					task.defer(function()
						if view.ActiveTab == t and t._SyncSizes then
							for _, fn in ipairs(t._SyncSizes) do
								fn()
							end
						end
					end)
				end
			else
				if slideOutPrev and t == prevTab then
					local outTw = Library:Tween(t.Page, TweenInfo.new(0.24, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
						Position = UDim2.fromOffset(-dir * 18, 0),
					})
					outTw.Completed:Connect(function()
						if self._SwitchEpoch == switchEp and self.ActiveTab ~= t then
							t.Page.Visible = false
							t.Page.Position = UDim2.fromOffset(0, 0)
						end
					end)
				else
					t.Page.Visible = false
					t.Page.Position = UDim2.fromOffset(0, 0)
				end
				Library:Tween(t.Label, TweenInfo.new(smooth and 0.24 or 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["body text"],
				})
			end
		end
		self.ActiveTab = tab
		queueFit()
		if self.OnTabChanged then
			self.OnTabChanged(tab)
		end
	end

	function view:AddTab(tabOpts)
		if type(tabOpts) == "string" then
			tabOpts = { Name = tabOpts }
		end
		tabOpts = tabOpts or {}
		local tabName = tabOpts.Name or "tab"

		local tOuter = Library:Create("Frame", {
			Name = "TabOuter_" .. tabName,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 5,
		}, tabBar)

		local tFill = Library:Create("Frame", {
			Name = "TabFill",
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 6,
		}, tOuter)
		local tGrad = Library:Create("UIGradient", {
			Rotation = 90,
		}, tFill)
		Library:RegisterGradient(tGrad, "active tab top", "active tab bottom")

		local tLbl = Library:Create("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = tabName,
			TextColor3 = Library.Theme["body text"],
			TextSize = Library.ThemeSettings.TextSize,
			ZIndex = 7,
		}, tOuter)
		Library:RegisterFontTarget(tLbl)

		local tBtn = Library:Create("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 8,
		}, tOuter)

		local page = Library:Create("Frame", {
			Name = "Page_" .. tabName,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Visible = false,
			ZIndex = 3,
		}, pagesHolder)

		local columns = {}
		if view.Columns == 1 then
			local col = Library:Create("ScrollingFrame", {
				Position = UDim2.fromOffset(6, 6),
				Size = UDim2.new(1, -12, 1, -12),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0),
				ZIndex = 3,
			}, page)
			Library:RegisterTheme(col, "ScrollBarImageColor3", "separator")
			Library:Create("UIListLayout", {
				Padding = UDim.new(0, 5),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, col)
			Library:Create("UIPadding", {
				PaddingTop = UDim.new(0, 4),
				PaddingBottom = UDim.new(0, 4),
				PaddingRight = UDim.new(0, 3),
			}, col)
			columns.Left = col
			columns.Right = col
		else
			local leftCol = Library:Create("ScrollingFrame", {
				Position = UDim2.fromOffset(6, 5),
				Size = UDim2.new(0.5, -8, 1, -10),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0),
				ZIndex = 3,
			}, page)
			Library:RegisterTheme(leftCol, "ScrollBarImageColor3", "separator")
			Library:Create("UIListLayout", {
				Padding = UDim.new(0, 5),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, leftCol)
			Library:Create("UIPadding", {
				PaddingTop = UDim.new(0, 4),
				PaddingBottom = UDim.new(0, 4),
				PaddingRight = UDim.new(0, 3),
			}, leftCol)

			local rightCol = Library:Create("ScrollingFrame", {
				Position = UDim2.new(0.5, 2, 0, 5),
				Size = UDim2.new(0.5, -8, 1, -10),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromOffset(0, 0),
				ZIndex = 3,
			}, page)
			Library:RegisterTheme(rightCol, "ScrollBarImageColor3", "separator")
			Library:Create("UIListLayout", {
				Padding = UDim.new(0, 5),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, rightCol)
			Library:Create("UIPadding", {
				PaddingTop = UDim.new(0, 4),
				PaddingBottom = UDim.new(0, 4),
				PaddingRight = UDim.new(0, 3),
			}, rightCol)

			columns.Left = leftCol
			columns.Right = rightCol
		end

		if shell and shell.FitContent then
			local col = columns.Left
			col:FindFirstChildOfClass("UIListLayout"):GetPropertyChangedSignal("AbsoluteContentSize"):Connect(queueFit)
			col:GetPropertyChangedSignal("AbsoluteSize"):Connect(queueFit)
		end

		local tabObj = {
			Name = tabName,
			EspPreview = tabOpts.EspPreview,
			Outer = tOuter,
			Fill = tFill,
			Gradient = tGrad,
			Label = tLbl,
			Page = page,
			Columns = columns,
			_SectionCount = 0,
			_SyncSizes = {},
			_SyncedAlpha = shell and shell._ContentAlpha or 1,
			_SyncedEpoch = shell and shell._FadeEpoch or 0,
			View = view,
		}

		table.insert(Library.ThemeRegistry, {
			Object = tLbl,
			Property = "TextColor3",
			Key = function(t)
				return (view.ActiveTab == tabObj) and t["active text"] or t["body text"]
			end,
		})

		tBtn.MouseEnter:Connect(function()
			if view.ActiveTab ~= tabObj then
				Library:Tween(tLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["hover text"],
				})
			end
		end)
		tBtn.MouseLeave:Connect(function()
			if view.ActiveTab ~= tabObj then
				Library:Tween(tLbl, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = Library.Theme["body text"],
				})
			end
		end)
		tBtn.MouseButton1Click:Connect(function()
			view:SelectTab(tabObj)
		end)

		function tabObj:Section(secOpts)
			if type(secOpts) == "string" then
				secOpts = { Name = secOpts }
			end
			secOpts = secOpts or {}
			local secName = secOpts.Name or "section"
			local side = (secOpts.Side and string.lower(secOpts.Side) == "right") and columns.Right or columns.Left
			tabObj._SectionCount += 1

			local secOuter = Library:Create("Frame", {
				Name = "Section_" .. secName,
				Size = UDim2.new(1, 0, 0, 32),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = tabObj._SectionCount,
			}, side)

			local function makeEdge(anchor, pos, sz, colKey, z)
				local f = Library:Create("Frame", {
					AnchorPoint = anchor,
					Position = pos,
					Size = sz,
					BorderSizePixel = 0,
					ZIndex = z or 5,
				}, secOuter)
				Library:RegisterTheme(f, "BackgroundColor3", colKey)
				return f
			end

			local topEdge = makeEdge(Vector2.new(0, 0), UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 1), "outer border", 5)
			local topEdgeGrad = Library:Create("UIGradient", { Rotation = 0 }, topEdge)
			local topAccentBar = Library:Create("Frame", {
				Name = "TopAccent",
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 0, 1),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				ZIndex = 5,
			}, secOuter)
			local topGrad = Library:Create("UIGradient", {
				Rotation = 0,
			}, topAccentBar)
			Library:RegisterGradient(topGrad, "accent", function(t)
				return t["inner border"]:Lerp(t["accent"], 0.35)
			end)

			makeEdge(Vector2.new(0, 1), UDim2.new(0, 0, 1, 0), UDim2.new(1, 0, 0, 1), "outer border", 5)
			makeEdge(Vector2.new(0, 1), UDim2.new(0, 1, 1, -1), UDim2.new(1, -2, 0, 1), "inner border", 5)
			makeEdge(Vector2.new(0, 0), UDim2.new(0, 0, 0, 0), UDim2.new(0, 1, 1, 0), "outer border", 5)
			makeEdge(Vector2.new(0, 0), UDim2.new(0, 1, 0, 2), UDim2.new(0, 1, 1, -3), "inner border", 5)
			makeEdge(Vector2.new(1, 0), UDim2.new(1, 0, 0, 0), UDim2.new(0, 1, 1, 0), "outer border", 5)
			makeEdge(Vector2.new(1, 0), UDim2.new(1, -1, 0, 2), UDim2.new(0, 1, 1, -3), "inner border", 5)

			local secTitle = Library:Create("TextLabel", {
				Name = "Title",
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 11, 0, 1),
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 0, 14),
				BackgroundTransparency = 1,
				Text = secName,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = Library.ThemeSettings.TextSize,
				ZIndex = 7,
			}, secOuter)
			Library:RegisterTheme(secTitle, "TextColor3", "active text")
			Library:RegisterFontTarget(secTitle)

			-- cut a real gap in the top border + accent line behind the title
			-- (no painted cover, so it works over any background / image)
			local function updateCover()
				if not secOuter.Parent or not secTitle.Parent then
					return
				end
				local sc = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
				local W = secOuter.AbsoluteSize.X / sc
				local w = math.max(12, Library:MeasureText(secTitle.Text, Library.ThemeSettings.TextSize).X + 8)
				topEdgeGrad.Transparency = Library:GapSequence(W, 7, 7 + w)
				topGrad.Transparency = Library:GapSequence(W - 2, 6, 6 + w)
			end
			table.insert(Library.SectionCovers, updateCover)
			secOuter:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateCover)
			secTitle:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateCover)
			task.defer(updateCover)

			local secContent = Library:Create("Frame", {
				Name = "SectionContent",
				Position = UDim2.fromOffset(8, 8),
				Size = UDim2.new(1, -16, 0, 0),
				BackgroundTransparency = 1,
			}, secOuter)

			local listLayout = Library:Create("UIListLayout", {
				Padding = UDim.new(0, 2),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, secContent)

			local function syncSectionHeight()
				local h = listLayout.AbsoluteContentSize.Y
				secContent.Size = UDim2.new(1, -16, 0, h)
				secOuter.Size = UDim2.new(1, 0, 0, h + 13)
			end
			table.insert(tabObj._SyncSizes, updateCover)
			table.insert(tabObj._SyncSizes, syncSectionHeight)
			listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(syncSectionHeight)
			task.defer(syncSectionHeight)

			local section = {
				Outer = secOuter,
				Content = secContent,
				Container = secContent,
				TitleLabel = secTitle,
				Layout = listLayout,
				_Order = 0,
				Path = { Tab = tabObj, Name = secName },
			}
			function section:SetTitle(newTitle)
				local s = tostring(newTitle or "")
				if secTitle.Text ~= s then
					secTitle.Text = s
					updateCover()
				end
			end
			function section:NextOrder()
				self._Order += 1
				return self._Order
			end

			Library:AttachSectionMethods(section, shell)
			return section
		end

		function tabObj:Tabbox(tbOpts)
			if type(tbOpts) == "string" then
				tbOpts = { Name = tbOpts }
			end
			tbOpts = tbOpts or {}
			local side = (tbOpts.Side and string.lower(tbOpts.Side) == "right") and columns.Right or columns.Left
			tabObj._SectionCount += 1

			local tbOuter = Library:Create("Frame", {
				Name = "Tabbox_" .. tostring(tbOpts.Name or tabObj._SectionCount),
				Size = UDim2.new(1, 0, 0, 40),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = tabObj._SectionCount,
			}, side)

			local function makeEdge(anchor, pos, sz, colKey, z)
				local f = Library:Create("Frame", {
					AnchorPoint = anchor,
					Position = pos,
					Size = sz,
					BorderSizePixel = 0,
					ZIndex = z or 5,
				}, tbOuter)
				Library:RegisterTheme(f, "BackgroundColor3", colKey)
				return f
			end

			local topEdge = makeEdge(Vector2.new(0, 0), UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 1), "outer border", 5)
			local topAccentBar = Library:Create("Frame", {
				Name = "TopAccent",
				Position = UDim2.new(0, 1, 0, 1),
				Size = UDim2.new(1, -2, 0, 1),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				ZIndex = 5,
			}, tbOuter)
			local topGrad = Library:Create("UIGradient", {
				Rotation = 0,
			}, topAccentBar)
			Library:RegisterGradient(topGrad, "accent", function(t)
				return t["inner border"]:Lerp(t["accent"], 0.35)
			end)

			makeEdge(Vector2.new(0, 1), UDim2.new(0, 0, 1, 0), UDim2.new(1, 0, 0, 1), "outer border", 5)
			makeEdge(Vector2.new(0, 1), UDim2.new(0, 1, 1, -1), UDim2.new(1, -2, 0, 1), "inner border", 5)
			makeEdge(Vector2.new(0, 0), UDim2.new(0, 0, 0, 0), UDim2.new(0, 1, 1, 0), "outer border", 5)
			makeEdge(Vector2.new(0, 0), UDim2.new(0, 1, 0, 2), UDim2.new(0, 1, 1, -3), "inner border", 5)
			makeEdge(Vector2.new(1, 0), UDim2.new(1, 0, 0, 0), UDim2.new(0, 1, 1, 0), "outer border", 5)
			makeEdge(Vector2.new(1, 0), UDim2.new(1, -1, 0, 2), UDim2.new(0, 1, 1, -3), "inner border", 5)

			local headerText = tbOpts.Title
			local hasTitle = (type(headerText) == "string" and headerText ~= "")
			local hasRow2 = false
			local isCardLayout = hasTitle
			local hoverTab = nil

			local topEdgeGrad, tbTitle
			local syncTitleGap = nil
			if hasTitle then
				topEdgeGrad = Library:Create("UIGradient", {
					Rotation = 0,
				}, topEdge)
				tbTitle = Library:Create("TextLabel", {
					Name = "TabboxTitle",
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0, 1),
					Size = UDim2.fromOffset(0, 14),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					Text = string.lower(tostring(headerText)),
					TextXAlignment = Enum.TextXAlignment.Center,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextSize = Library.ThemeSettings.TextSize,
					ZIndex = 7,
				}, tbOuter)
				Library:RegisterTheme(tbTitle, "TextColor3", "active text")
				Library:RegisterFontTarget(tbTitle)

				syncTitleGap = function()
					local w = tbOuter.AbsoluteSize.X
					if w <= 24 then
						return
					end
					local tw = tbTitle.TextBounds.X
					if tw <= 0 then
						tw = tbTitle.AbsoluteSize.X
					end
					if tw <= 0 then
						local ok, ts = pcall(function()
							return game:GetService("TextService"):GetTextSize(tbTitle.Text, tbTitle.TextSize, tbTitle.Font, Vector2.new(1000, 32))
						end)
						if ok and ts then
							tw = ts.X
						end
					end
					if tw <= 0 then
						return
					end
					local pad = 7
					local halfW = w * 0.5
					local x1 = math.clamp(math.floor(halfW - tw * 0.5 - pad), 4, w - 8)
					local x2 = math.clamp(math.ceil(halfW + tw * 0.5 + pad), x1 + 2, w - 4)
					topEdgeGrad.Transparency = Library:GapSequence(w, x1, x2)
					topGrad.Transparency = Library:GapSequence(w - 2, math.max(2, x1 - 1), math.min(w - 4, x2 - 1))
				end
				tbOuter:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncTitleGap)
				tbTitle:GetPropertyChangedSignal("TextBounds"):Connect(syncTitleGap)
				tbTitle:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncTitleGap)
				table.insert(Library.SectionCovers, syncTitleGap)
				table.insert(tabObj._SyncSizes, syncTitleGap)
				task.defer(syncTitleGap)
			end

			local subBar = Library:Create("Frame", {
				Name = "SubTabBar",
				Position = UDim2.new(0, 2, 0, 2),
				Size = UDim2.new(1, -4, 0, 20),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ClipsDescendants = false,
				ZIndex = 5,
			}, tbOuter)

			local subBarBg = Library:Create("Frame", {
				Name = "SubTabBarBg",
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Visible = not isCardLayout,
				ZIndex = 4,
			}, subBar)
			local subBarGrad = Library:Create("UIGradient", {
				Rotation = 90,
			}, subBarBg)
			Library:RegisterGradient(subBarGrad, "tab top", "tab bottom")

			local rowSep = Library:Create("Frame", {
				Name = "SubRowSep",
				Position = UDim2.new(0, 0, 0, 20),
				Size = UDim2.new(1, 0, 0, 1),
				BorderSizePixel = 0,
				Visible = false,
				ZIndex = 8,
			}, subBar)
			Library:RegisterTheme(rowSep, "BackgroundColor3", "inner border")

			local subBarSep = Library:Create("Frame", {
				Position = UDim2.new(0, 2, 0, 22),
				Size = UDim2.new(1, -4, 0, 1),
				BorderSizePixel = 0,
				ZIndex = 5,
			}, tbOuter)
			Library:RegisterTheme(subBarSep, "BackgroundColor3", "inner border")

			local subBody = Library:Create("Frame", {
				Name = "SubBody",
				Position = UDim2.fromOffset(8, 28),
				Size = UDim2.new(1, -16, 0, 0),
				BackgroundTransparency = 1,
				ZIndex = 5,
			}, tbOuter)

			local tabbox = {
				Outer = tbOuter,
				Tabs = {},
				ActiveTab = nil,
				_TabChangedCallbacks = {},
			}
			local rowDivs = {}

			local function getBarMetrics()
				isCardLayout = hasTitle or hasRow2
				local barX = isCardLayout and 8 or 2
				local barY = isCardLayout and (hasTitle and 12 or 6) or 2
				local btnH = isCardLayout and 22 or 20
				local rowGap = isCardLayout and 4 or 1
				local barH = hasRow2 and (btnH * 2 + rowGap) or btnH
				local sepGap = isCardLayout and 6 or 0
				local bodyPad = 6
				return barX, barY, btnH, rowGap, barH, sepGap, bodyPad
			end

			local function updateTabVisual(st)
				local isAct = (tabbox.ActiveTab == st)
				local isHov = (hoverTab == st)
				local fillAlpha = isAct and 0 or (isCardLayout and isHov and 0.55 or 1)
				local accentAlpha = isCardLayout and (isAct and 0 or (isHov and 0.65 or 1)) or 1
				local lblCol = isAct and Library.Theme["active text"] or (isHov and Library.Theme["hover text"] or Library.Theme["body text"])
				Library:SetFadeBase(shell, st.BtnFill, "BackgroundTransparency", fillAlpha)
				Library:SetFadeBase(shell, st.BtnAccent, "BackgroundTransparency", accentAlpha)
				Library:Tween(st.BtnLabel, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					TextColor3 = lblCol,
				})
				if isCardLayout then
					local bdrCol = isAct and Library.Theme["inner border"]:Lerp(Library.Theme["accent"], 0.72)
						or (isHov and Library.Theme["inner border"]:Lerp(Library.Theme["accent"], 0.35) or Library.Theme["inner border"])
					Library:Tween(st.CardInner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundColor3 = bdrCol,
					})
				end
			end

			local function syncTabboxHeight()
				local act = tabbox.ActiveTab
				local h = act and act.Layout.AbsoluteContentSize.Y or 0
				local barX, barY, _, _, barH, sepGap, bodyPad = getBarMetrics()
				local sepY = barY + barH + sepGap
				local bodyY = sepY + bodyPad
				local bottomPad = isCardLayout and 8 or 6
				subBar.Position = UDim2.new(0, barX, 0, barY)
				subBar.Size = UDim2.new(1, -barX * 2, 0, barH)
				subBarBg.Visible = not isCardLayout
				subBarSep.Position = UDim2.new(0, barX, 0, sepY)
				subBarSep.Size = UDim2.new(1, -barX * 2, 0, 1)
				subBody.Position = UDim2.fromOffset(8, bodyY)
				subBody.Size = UDim2.new(1, -16, 0, h)
				tbOuter.Size = UDim2.new(1, 0, 0, h + bodyY + bottomPad)
				if syncTitleGap then
					syncTitleGap()
				end
			end

			local function layoutRowButtons(rowTabs, yOff, divIdx, btnH)
				local count = #rowTabs
				if count == 0 then
					return divIdx
				end
				local w = 1 / count
				local gap = isCardLayout and 4 or 0
				local totalGap = (count - 1) * gap
				local widthTrim = totalGap / count
				for i, st in ipairs(rowTabs) do
					if isCardLayout then
						local xOff = math.round(((i - 1) * gap) / count)
						local wOff = (count > 1) and -math.round(widthTrim) or 0
						st.BtnOuter.Position = UDim2.new((i - 1) * w, xOff, 0, yOff)
						st.BtnOuter.Size = UDim2.new(w, wOff, 0, btnH)
					else
						st.BtnOuter.Position = UDim2.new((i - 1) * w, 0, 0, yOff)
						st.BtnOuter.Size = UDim2.new(w, 0, 0, btnH)
						if i < count then
							divIdx += 1
							local div = rowDivs[divIdx]
							if not div then
								div = Library:Create("Frame", {
									BorderSizePixel = 0,
									ZIndex = 8,
								}, subBar)
								Library:RegisterTheme(div, "BackgroundColor3", "inner border")
								rowDivs[divIdx] = div
							end
							div.Position = UDim2.new(i * w, 0, 0, yOff)
							div.Size = UDim2.new(0, 1, 0, btnH)
							div.Visible = true
						end
					end
				end
				return divIdx
			end

			local function layoutSubButtons()
				local row1, row2 = {}, {}
				for _, st in ipairs(tabbox.Tabs) do
					if st.Row == 2 then
						table.insert(row2, st)
					else
						table.insert(row1, st)
					end
				end
				hasRow2 = (#row2 > 0)
				local _, _, btnH, rowGap = getBarMetrics()
				rowSep.Visible = (not isCardLayout) and hasRow2
				for _, div in ipairs(rowDivs) do
					div.Visible = false
				end
				for _, st in ipairs(tabbox.Tabs) do
					st.CardOuter.Visible = isCardLayout
					st.BtnAccent.Visible = isCardLayout
					if isCardLayout then
						st.BtnFill.Position = UDim2.fromOffset(2, 2)
						st.BtnFill.Size = UDim2.new(1, -4, 1, -4)
						st.BtnLabel.Position = UDim2.fromOffset(6, 0)
						st.BtnLabel.Size = UDim2.new(1, -12, 1, 0)
					else
						st.BtnFill.Position = UDim2.fromOffset(0, 0)
						st.BtnFill.Size = UDim2.fromScale(1, 1)
						st.BtnLabel.Position = UDim2.fromOffset(0, 0)
						st.BtnLabel.Size = UDim2.fromScale(1, 1)
					end
					updateTabVisual(st)
				end
				local divIdx = layoutRowButtons(row1, 0, 0, btnH)
				layoutRowButtons(row2, btnH + rowGap, divIdx, btnH)
				syncTabboxHeight()
			end

			local function selectSubTab(st)
				if tabbox.ActiveTab == st then
					return
				end
				Library:CloseAllPopups()
				tabbox.ActiveTab = st
				for _, item in ipairs(tabbox.Tabs) do
					item.Content.Visible = (item == st)
					updateTabVisual(item)
				end
				if shell then
					if shell._Animating then
						shell._AnimList = nil
						shell._FadeDirty = true
					end
					Library:SyncContainerFades(shell, st.Content)
				end
				Library:QueueDepRailRefresh()
				syncTabboxHeight()
				for _, cb in ipairs(tabbox._TabChangedCallbacks) do
					if type(cb) == "function" then
						pcall(cb, st.Name, st)
					end
				end
				task.defer(function()
					if tabbox.ActiveTab == st then
						syncTabboxHeight()
						if shell then
							Library:SyncContainerFades(shell, st.Content)
						end
					end
				end)
			end

			function tabbox:AddTab(subName, subOpts)
				if type(subName) == "table" then
					subOpts = subName
					subName = subOpts.Name
				end
				subOpts = subOpts or {}
				subName = tostring(subName or "tab")
				local bOuter = Library:Create("Frame", {
					Name = "SubTab_" .. subName,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ZIndex = 5,
				}, subBar)

				local subTab
				local cOuter, cInner = Library:CreateBox(bOuter, {
					Name = "SubTabCard",
					Size = UDim2.fromScale(1, 1),
					TopKey = "child top",
					BottomKey = "child bottom",
					InnerBorderKey = function(t)
						if not isCardLayout or not subTab then
							return t["inner border"]
						end
						if tabbox.ActiveTab == subTab then
							return t["inner border"]:Lerp(t["accent"], 0.72)
						elseif hoverTab == subTab then
							return t["inner border"]:Lerp(t["accent"], 0.35)
						end
						return t["inner border"]
					end,
					Control = true,
					ZIndex = 5,
				})
				cOuter.Visible = isCardLayout

				local bFill = Library:Create("Frame", {
					Name = "SubTabFill",
					Size = UDim2.fromScale(1, 1),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ZIndex = 6,
				}, bOuter)
				local bGrad = Library:Create("UIGradient", {
					Rotation = 90,
				}, bFill)
				Library:RegisterGradient(bGrad, "active tab top", "active tab bottom")

				local bAccent = Library:Create("Frame", {
					Name = "SubTabAccent",
					Position = UDim2.fromOffset(2, 2),
					Size = UDim2.new(1, -4, 0, 1),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Visible = isCardLayout,
					ZIndex = 7,
				}, bOuter)
				Library:RegisterTheme(bAccent, "BackgroundColor3", "accent")

				local bLbl = Library:Create("TextLabel", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Text = subName,
					TextColor3 = Library.Theme["body text"],
					TextSize = Library.ThemeSettings.TextSize,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 7,
				}, bOuter)
				Library:RegisterFontTarget(bLbl)

				local bBtn = Library:Create("TextButton", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Text = "",
					ZIndex = 8,
				}, bOuter)

				local subContent = Library:Create("Frame", {
					Name = "SubContent_" .. subName,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					BackgroundTransparency = 1,
					Visible = false,
					ZIndex = 5,
				}, subBody)

				local subLayout = Library:Create("UIListLayout", {
					Padding = UDim.new(0, 2),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}, subContent)

				subTab = {
					Name = subName,
					Outer = tbOuter,
					Content = subContent,
					Container = subContent,
					Layout = subLayout,
					BtnOuter = bOuter,
					CardOuter = cOuter,
					CardInner = cInner,
					BtnFill = bFill,
					BtnAccent = bAccent,
					BtnLabel = bLbl,
					Row = (subOpts.Row == 2 or subOpts.BottomRow == true) and 2 or 1,
					_Order = 0,
				}
				subTab.Path = {
					Tab = tabObj,
					Name = subName,
					Select = function()
						selectSubTab(subTab)
					end,
				}
				function subTab:NextOrder()
					self._Order += 1
					return self._Order
				end

				subLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
					if tabbox.ActiveTab == subTab then
						syncTabboxHeight()
					end
				end)

				table.insert(Library.ThemeRegistry, {
					Object = bLbl,
					Property = "TextColor3",
					Key = function(t)
						if tabbox.ActiveTab == subTab then
							return t["active text"]
						elseif hoverTab == subTab then
							return t["hover text"]
						end
						return t["body text"]
					end,
				})

				bBtn.MouseEnter:Connect(function()
					hoverTab = subTab
					if tabbox.ActiveTab ~= subTab then
						updateTabVisual(subTab)
					end
				end)
				bBtn.MouseLeave:Connect(function()
					if hoverTab == subTab then
						hoverTab = nil
					end
					if tabbox.ActiveTab ~= subTab then
						updateTabVisual(subTab)
					end
				end)
				bBtn.MouseButton1Click:Connect(function()
					selectSubTab(subTab)
				end)

				Library:AttachSectionMethods(subTab, shell)
				table.insert(tabbox.Tabs, subTab)
				layoutSubButtons()
				if #tabbox.Tabs == 1 then
					selectSubTab(subTab)
				end
				table.insert(tabObj._SyncSizes, syncTabboxHeight)
				task.defer(syncTabboxHeight)
				return subTab
			end

			function tabbox:OnTabChanged(cb, fireInitial)
				if type(cb) == "function" then
					table.insert(self._TabChangedCallbacks, cb)
					if fireInitial and self.ActiveTab then
						pcall(cb, self.ActiveTab.Name, self.ActiveTab)
					end
				end
			end

			return tabbox
		end

		function tabObj:AddLeftGroupbox(name)
			return self:Section({ Name = name, Side = "left" })
		end

		function tabObj:AddRightGroupbox(name)
			return self:Section({ Name = name, Side = "right" })
		end

		function tabObj:AddLeftTabbox(name)
			if type(name) == "table" then
				local o = table.clone(name)
				o.Side = "left"
				return self:Tabbox(o)
			end
			return self:Tabbox({ Name = name, Side = "left" })
		end

		function tabObj:AddRightTabbox(name)
			if type(name) == "table" then
				local o = table.clone(name)
				o.Side = "right"
				return self:Tabbox(o)
			end
			return self:Tabbox({ Name = name, Side = "right" })
		end

		function tabObj:AddRightFinderTracker(tkOpts)
			tkOpts = tkOpts or {}
			local sec = self:Section({ Name = tkOpts.Title or "finder tracker", Side = "right" })
			local isDocked = tkOpts.Docked ~= false

			local activeHolder = Library:Create("Frame", {
				Name = "DockedFinderHolder",
				Size = UDim2.new(1, 0, 0, 164),
				BackgroundTransparency = 1,
				Visible = isDocked,
				LayoutOrder = sec:NextOrder(),
				ZIndex = 6,
			}, sec.Content)

			local cardParts = Library:BuildFinderStatsCard(activeHolder, shell, 7)
			if cardParts then
				if cardParts.Status then
					cardParts.Status.Size = UDim2.new(1, -52, 1, 0)
				end
				cardParts.SetTitle = function(val)
					sec:SetTitle(val)
				end
			end

			local dropHolder = Library:Create("Frame", {
				Name = "DetachedDropHolder",
				Size = UDim2.new(1, 0, 0, 54),
				BackgroundTransparency = 1,
				Visible = not isDocked,
				LayoutOrder = sec:NextOrder(),
				ZIndex = 6,
			}, sec.Content)

			local snapActive = false
			local snapDragVisible = false
			local dropOuter, dropInner, dropFill = Library:CreateBox(dropHolder, {
				Name = "SnapDropWell",
				Size = UDim2.fromScale(1, 1),
				TopKey = "child top",
				BottomKey = "child bottom",
				InnerBorderKey = function(t)
					if snapActive then
						return t["accent"]
					elseif snapDragVisible then
						return t["inner border"]:Lerp(t["accent"], 0.45)
					end
					return t["inner border"]
				end,
				Control = true,
				ZIndex = 7,
			})
			Library:RegisterFade(shell, dropOuter, "well")
			Library:RegisterFade(shell, dropInner, "well")
			Library:RegisterFade(shell, dropFill, "well")

			local dropStripe = Library:Create("Frame", {
				Position = UDim2.fromOffset(0, 0),
				Size = UDim2.new(1, 0, 0, 2),
				BorderSizePixel = 0,
				BackgroundTransparency = 0.65,
				ZIndex = 8,
			}, dropFill)
			Library:RegisterTheme(dropStripe, "BackgroundColor3", "accent")
			Library:RegisterFade(shell, dropStripe, "content")

			local dropLbl = Library:Create("TextLabel", {
				Position = UDim2.fromOffset(10, 6),
				Size = UDim2.new(1, -64, 0, 40),
				BackgroundTransparency = 1,
				Text = "tracker detached\ndrag window here to snap",
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = math.max(10, Library.ThemeSettings.TextSize - 1),
				ZIndex = 8,
			}, dropFill)
			Library:RegisterTheme(dropLbl, "TextColor3", "body text")
			Library:RegisterFontTarget(dropLbl)
			Library:RegisterFade(shell, dropLbl, "content")

			local snapBtnOuter, snapBtnInner, snapBtnFill = Library:CreateBox(dropFill, {
				Name = "SnapBtn",
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(44, 20),
				TopKey = "tab top",
				BottomKey = "tab bottom",
				ZIndex = 8,
			})
			Library:RegisterFade(shell, snapBtnOuter, "well")
			Library:RegisterFade(shell, snapBtnInner, "well")
			Library:RegisterFade(shell, snapBtnFill, "well")

			local snapBtnLbl = Library:Create("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "snap",
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = Library.ThemeSettings.TextSize,
				ZIndex = 9,
			}, snapBtnFill)
			Library:RegisterTheme(snapBtnLbl, "TextColor3", "active text")
			Library:RegisterFontTarget(snapBtnLbl)
			Library:RegisterFade(shell, snapBtnLbl, "content")

			local snapBtn = Library:Create("TextButton", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 10,
			}, snapBtnFill)

			local gripBadge = Library:Create("TextLabel", {
				Name = "DragHint",
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -7, 0, 12),
				Size = UDim2.fromOffset(30, 14),
				BackgroundTransparency = 1,
				Text = "::: drag",
				TextXAlignment = Enum.TextXAlignment.Right,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = math.max(9, Library.ThemeSettings.TextSize - 2),
				Visible = true,
				ZIndex = 11,
			}, activeHolder)
			Library:RegisterTheme(gripBadge, "TextColor3", "separator")
			Library:RegisterFontTarget(gripBadge)
			Library:RegisterFade(shell, gripBadge, "content")

			local dragStrip = Library:Create("TextButton", {
				Name = "TrackerDragStrip",
				Position = UDim2.fromOffset(0, -10),
				Size = UDim2.new(1, 0, 0, 36),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				Visible = isDocked,
				ZIndex = 12,
			}, activeHolder)

			local trackerCtrl
			local function applySnapVisual(inZone, draggingFloat)
				snapActive = not not inZone
				snapDragVisible = not not draggingFloat
				local t = Library.Theme
				dropInner.BackgroundColor3 = snapActive and t["accent"] or (snapDragVisible and t["inner border"]:Lerp(t["accent"], 0.45) or t["inner border"])
				dropStripe.BackgroundTransparency = snapActive and 0.1 or (snapDragVisible and 0.35 or 0.65)
				Library:SetFadeBase(shell, dropStripe, "BackgroundTransparency", dropStripe.BackgroundTransparency)
				dropLbl.Text = snapActive and "release to snap\ninto right groupbox" or "tracker detached\ndrag window here to snap"
				dropLbl.TextColor3 = snapActive and t["accent"] or t["body text"]
			end

			local function setDocked(docked, silent)
				docked = not not docked
				if isDocked == docked then
					return
				end
				isDocked = docked
				Library._FinderTrackerDocked = docked
				activeHolder.Visible = docked
				dropHolder.Visible = not docked
				dragStrip.Visible = docked
				gripBadge.Visible = docked
				if docked then
					applySnapVisual(false, false)
					if Library.LegendaryFinderWindow then
						Library.LegendaryFinderWindow:SetVisible(false)
					end
					if Library.MainWindow and Library.MainWindow.IsOpen then
						Library:SyncContainerFades(shell, sec.Outer)
					end
				else
					if Library.MainWindow and Library.MainWindow.IsOpen then
						Library:SyncContainerFades(shell, dropHolder)
					end
				end
				for _, fn in ipairs(tabObj._SyncSizes) do
					pcall(fn)
				end
				if not silent and tkOpts.OnDockedChanged then
					pcall(tkOpts.OnDockedChanged, docked)
				end
			end

			local function isInSnapZone(winPos)
				if not (Library.MainWindow and Library.MainWindow.IsOpen and tabObj.View and tabObj.View.ActiveTab == tabObj) then
					return false
				end
				if not sec.Outer or not sec.Outer.Parent then
					return false
				end
				local sc = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
				local slotPos = Library:GetScreenPos(sec.Outer)
				local slotSz = sec.Outer.AbsoluteSize / sc
				local pad = 26
				local mPos = Library:GetMouseLocation()
				if mPos.X >= slotPos.X - pad and mPos.X <= slotPos.X + slotSz.X + pad and mPos.Y >= slotPos.Y - pad and mPos.Y <= slotPos.Y + slotSz.Y + pad then
					return true
				end
				if typeof(winPos) == "Vector2" then
					local wSz = (Library.LegendaryFinderWindow and Library.LegendaryFinderWindow.Size) or Vector2.new(256, 223)
					local cx, cy = winPos.X + wSz.X * 0.5, winPos.Y + wSz.Y * 0.5
					if cx >= slotPos.X - pad and cx <= slotPos.X + slotSz.X + pad and cy >= slotPos.Y - pad and cy <= slotPos.Y + slotSz.Y + pad then
						return true
					end
				end
				return false
			end

			dragStrip.MouseEnter:Connect(function()
				gripBadge.TextColor3 = Library.Theme["accent"]
			end)
			dragStrip.MouseLeave:Connect(function()
				gripBadge.TextColor3 = Library.Theme["separator"]
			end)
			dragStrip.MouseButton1Down:Connect(function()
				if not isDocked then
					return
				end
				Library:CloseAllPopups()
				local pressPos = Library:GetMouseLocation()
				local tornOff = false
				local floatWin = Library.LegendaryFinderWindow or Library:CreateLegendaryFinderWindow({
					Position = tkOpts.Position,
					DefaultOpen = false,
					OnMoved = tkOpts.OnFloatMoved,
					OnStateChanged = tkOpts.OnFloatStateChanged,
				})
				local winW = (floatWin and floatWin.Size and floatWin.Size.X) or 256
				local winH = (floatWin and floatWin.Size and floatWin.Size.Y) or 223
				local grabOff = Vector2.new(math.floor(winW * 0.5), 13)
				local dragMoved = false
				Library:BeginDrag(function()
					local cur = Library:GetMouseLocation()
					if not tornOff then
						if (cur - pressPos).Magnitude < 6 then
							return
						end
						tornOff = true
						dragMoved = true
						setDocked(false, true)
						floatWin = Library.LegendaryFinderWindow or Library:CreateLegendaryFinderWindow({ DefaultOpen = false })
						if floatWin then
							floatWin._SavedSlide = floatWin.SlideOffset
							floatWin.SlideOffset = 0
							floatWin.IsOpen = true
							floatWin._Animating = false
							floatWin._Progress = 1
							floatWin.Frame.Visible = true
							Library:ApplyPanelAlpha(floatWin, 1, 1, 0)
							if Library._LastFinderStatsData then
								Library:UpdateLegendaryFinderStats(Library._LastFinderStatsData)
							end
						end
					end
					if tornOff and floatWin and floatWin.Frame then
						local vp = Library:GetViewportSize()
						local nx = math.clamp(math.floor(cur.X - grabOff.X), 4, math.max(4, vp.X - winW - 4))
						local ny = math.clamp(math.floor(cur.Y - grabOff.Y), 4, math.max(4, vp.Y - winH - 4))
						local np = Vector2.new(nx, ny)
						floatWin._BasePos = np
						floatWin.Frame.Position = UDim2.fromOffset(nx, ny)
						local inZone = isInSnapZone(np)
						applySnapVisual(inZone, true)
						if floatWin._FinderParts and floatWin._FinderParts.RightTitle then
							floatWin._FinderParts.RightTitle.Text = inZone and "snap" or (floatWin._FinderParts.Cache.badge or "active")
						end
					end
				end, function()
					gripBadge.TextColor3 = Library.Theme["separator"]
					if tornOff and floatWin then
						if floatWin._SavedSlide ~= nil then
							floatWin.SlideOffset = floatWin._SavedSlide
							floatWin._SavedSlide = nil
						end
						local finalPos = floatWin._BasePos
						local inZone = isInSnapZone(finalPos)
						applySnapVisual(false, false)
						if inZone then
							setDocked(true, false)
						else
							if floatWin.OnMoved and dragMoved then
								pcall(floatWin.OnMoved, finalPos)
							end
							if tkOpts.OnDockedChanged then
								pcall(tkOpts.OnDockedChanged, false)
							end
							if floatWin._FinderParts and floatWin._FinderParts.RightTitle then
								floatWin._FinderParts.RightTitle.Text = floatWin._FinderParts.Cache.badge or "active"
							end
						end
					end
				end)
			end)

			snapBtn.MouseEnter:Connect(function()
				snapBtnLbl.TextColor3 = Library.Theme["accent"]
			end)
			snapBtn.MouseLeave:Connect(function()
				snapBtnLbl.TextColor3 = Library.Theme["active text"]
			end)
			snapBtn.MouseButton1Click:Connect(function()
				setDocked(true, false)
			end)

			trackerCtrl = {
				Section = sec,
				IsDocked = function()
					return isDocked
				end,
				SetDocked = function(_, d, silent)
					setDocked(d, silent)
				end,
				IsInSnapZone = isInSnapZone,
				SetSnapPreview = applySnapVisual,
			}
			Library._FinderTrackerDock = trackerCtrl
			Library._FinderTrackerDocked = isDocked
			Library._FinderStatViews = Library._FinderStatViews or {}
			table.insert(Library._FinderStatViews, cardParts)
			if Library._LastFinderStatsData then
				Library:UpdateLegendaryFinderStats(Library._LastFinderStatsData)
			end
			return trackerCtrl
		end

		table.insert(view.Tabs, tabObj)
		layoutTabButtons()
		if #view.Tabs == 1 then
			view:SelectTab(tabObj)
		end
		return tabObj
	end

	return view
end

Library.EspPreviewState = {
	Box = true,
	BoxColor = Color3.fromHex("8b93a4"),
	BoxFill = false,
	BoxFillColor1 = Color3.fromRGB(255, 255, 255),
	BoxFillTrans1 = 0.5,
	BoxFillColor2 = Color3.fromRGB(255, 255, 255),
	BoxFillTrans2 = 1.0,
	BoxFillSpin = false,
	BoxFillSpinSpeed = 150,
	HealthBar = true,
	HealthBarColor = Color3.fromRGB(95, 225, 115),
	HealthBarMidColor = Color3.fromRGB(255, 255, 0),
	HealthBarLowColor = Color3.fromRGB(255, 55, 55),
	HealthBarThickness = 2,
	HealthBarOffset = 5,
	HealthGradient = false,
	HealthGradientAnim = false,
	HealthGradientAnimSpeed = 1,
	HealthGradientAnimStyle = "stream",
	HealthText = false,
	HealthTextColor = Color3.fromRGB(255, 255, 255),
	Name = true,
	NameColor = Color3.fromRGB(240, 242, 246),
	Distance = true,
	DistanceColor = Color3.fromRGB(190, 196, 206),
	Tool = true,
	ToolColor = Color3.fromHex("8b93a4"),
	Skeleton = false,
	SkeletonColor = Color3.fromRGB(255, 255, 255),
	SkeletonTransparency = 0,
	Flags = false,
	FlagsText = "visible",
	FlagsColor = Color3.fromRGB(0, 255, 0),
	Bounty = false,
	BountyText = "$2,500",
	BountyColor = Color3.fromRGB(255, 255, 255),
	Chams = false,
	ChamsType = "adornment",
	ChamsColor = Color3.fromRGB(165, 130, 245),
	ChamsTransparency = 0.45,
	ChamsOutlineColor = Color3.fromRGB(255, 255, 255),
	ChamsOutlineTransparency = 0,
	ChamsGlowEnabled = true,
	ChamsGlowSize = 1.75,
	TextGradient = false,
	TextGradColor1 = Color3.fromRGB(255, 255, 255),
	TextGradColor2 = Color3.fromHex("8b93a4"),
	TextGradColor3 = Color3.fromRGB(255, 255, 255),
	TextGradRot = false,
	TextGradRotSpeed = 1,
	FontName = "proggyclean",
	PreviewMode = "player",
	PreviewTitle = "player",
	PlayerName = LocalPlayer.Name,
	WeaponName = "revolver",
	DistanceText = "42s",
	TextSize = 12,
	HealthPercent = 0.88,
}

Library.GetEspPreviewModel = nil

function Library:CreateEspPreview()
	if self.EspPreviewWindow then
		return self.EspPreviewWindow
	end
	local mainPos = self.MainWindow and self.MainWindow._BasePos or Vector2.new(300, 200)
	local mainSize = self.MainWindow and self.MainWindow.Size or Vector2.new(638, 632)
	local prevSize = Vector2.new(258, 344)
	local lastCharCheckAt = 0
	local shell
	local hbPoseConn = nil
	local syncPreviewHeartbeat
	shell = self:CreateWindowShell({
		Name = "EspPreviewWindow",
		Title = "preview",
		Size = prevSize,
		Position = Vector2.new(mainPos.X + mainSize.X + 8, mainPos.Y),
		DefaultOpen = false,
		ZIndex = 11,
		SlideOffset = -26,
		OnStateChanged = function(open)
			if self.DeckSyncState then
				self.DeckSyncState("esp preview", open)
			end
			if syncPreviewHeartbeat then
				syncPreviewHeartbeat(open)
			end
			if open then
				if self._EspModelDirty or (shell.NeedsCharacterRefresh and shell:NeedsCharacterRefresh()) then
					self:RefreshEspPreviewModel()
				elseif shell.StepLivePose then
					shell:StepLivePose(true)
				end
			end
		end,
	})
	self:AttachBackground(shell)

	local secOuter = self:Create("Frame", {
		Name = "Section_player",
		Position = UDim2.fromOffset(8, 12),
		Size = UDim2.new(1, -16, 1, -20),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 13,
	}, shell.Content)

	local function mkEdge(anchor, pos, sz, colKey)
		local f = self:Create("Frame", {
			AnchorPoint = anchor,
			Position = pos,
			Size = sz,
			BorderSizePixel = 0,
			ZIndex = 14,
		}, secOuter)
		self:RegisterTheme(f, "BackgroundColor3", colKey)
		return f
	end
	local prevTopEdge = mkEdge(Vector2.new(0, 0), UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 1), "outer border")
	local prevTopEdgeGrad = self:Create("UIGradient", { Rotation = 0 }, prevTopEdge)
	local topAccent = self:Create("Frame", {
		Position = UDim2.new(0, 1, 0, 1),
		Size = UDim2.new(1, -2, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 14,
	}, secOuter)
	local topGrad = self:Create("UIGradient", { Rotation = 0 }, topAccent)
	self:RegisterGradient(topGrad, "accent", function(t)
		return t["inner border"]:Lerp(t["accent"], 0.35)
	end)
	mkEdge(Vector2.new(0, 1), UDim2.new(0, 0, 1, 0), UDim2.new(1, 0, 0, 1), "outer border")
	mkEdge(Vector2.new(0, 1), UDim2.new(0, 1, 1, -1), UDim2.new(1, -2, 0, 1), "inner border")
	mkEdge(Vector2.new(0, 0), UDim2.new(0, 0, 0, 0), UDim2.new(0, 1, 1, 0), "outer border")
	mkEdge(Vector2.new(0, 0), UDim2.new(0, 1, 0, 2), UDim2.new(0, 1, 1, -3), "inner border")
	mkEdge(Vector2.new(1, 0), UDim2.new(1, 0, 0, 0), UDim2.new(0, 1, 1, 0), "outer border")
	mkEdge(Vector2.new(1, 0), UDim2.new(1, -1, 0, 2), UDim2.new(0, 1, 1, -3), "inner border")

	local currentPreviewTitle = tostring(self.EspPreviewState.PreviewTitle or "player")
	local secTitle = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 11, 0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 14),
		BackgroundTransparency = 1,
		Text = currentPreviewTitle,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextSize = self.ThemeSettings.TextSize,
		ZIndex = 16,
	}, secOuter)
	self:RegisterTheme(secTitle, "TextColor3", "active text")
	self:RegisterFontTarget(secTitle)

	local function updatePrevCover()
		if not secOuter.Parent then
			return
		end
		local sc = (self.ScaleObj and self.ScaleObj.Scale) or 1
		local W = secOuter.AbsoluteSize.X / sc
		local w = math.max(16, self:MeasureText(currentPreviewTitle, self.ThemeSettings.TextSize).X + 8)
		prevTopEdgeGrad.Transparency = self:GapSequence(W, 7, 7 + w)
		topGrad.Transparency = self:GapSequence(W - 2, 6, 6 + w)
	end
	function shell:SetPreviewTitle(title)
		local nextTitle = tostring(title or "player")
		if nextTitle == currentPreviewTitle then
			return
		end
		currentPreviewTitle = nextTitle
		secTitle.Text = nextTitle
		Library.EspPreviewState.PreviewTitle = nextTitle
		updatePrevCover()
	end
	secOuter:GetPropertyChangedSignal("AbsoluteSize"):Connect(updatePrevCover)
	table.insert(self.SectionCovers, updatePrevCover)
	task.defer(updatePrevCover)

	local viewport = self:Create("ViewportFrame", {
		Position = UDim2.fromOffset(6, 14),
		Size = UDim2.new(1, -12, 1, -20),
		BackgroundTransparency = 1,
		Ambient = Color3.fromRGB(165, 170, 180),
		LightColor = Color3.fromRGB(255, 255, 255),
		LightDirection = Vector3.new(-0.4, -0.8, -0.6),
		ZIndex = 14,
	}, secOuter)

	local worldModel = self:Create("WorldModel", {}, viewport)
	local cam = self:Create("Camera", {
		FieldOfView = 38,
	}, viewport)
	viewport.CurrentCamera = cam

	local function buildFallbackRig()
		local m = Instance.new("Model")
		m.Name = "PreviewRig"
		local function mkPart(name, size, cf, col)
			local p = Instance.new("Part")
			p.Name = name
			p.Size = size
			p.CFrame = cf
			p.Color = col
			p.Material = Enum.Material.SmoothPlastic
			p.TopSurface = Enum.SurfaceType.Smooth
			p.BottomSurface = Enum.SurfaceType.Smooth
			p.Anchored = true
			p.Parent = m
			return p
		end
		mkPart("Torso", Vector3.new(2, 2, 1), CFrame.new(0, 0, 0), Color3.fromRGB(32, 34, 40))
		local head = mkPart("Head", Vector3.new(1.15, 1.15, 1.15), CFrame.new(0, 1.58, 0), Color3.fromRGB(235, 235, 238))
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Head
		mesh.Scale = Vector3.new(1.2, 1.2, 1.2)
		mesh.Parent = head
		mkPart("Left Arm", Vector3.new(1, 2, 1), CFrame.new(-1.5, 0, 0), Color3.fromRGB(220, 222, 228))
		mkPart("Right Arm", Vector3.new(1, 2, 1), CFrame.new(1.5, 0, 0), Color3.fromRGB(220, 222, 228))
		mkPart("Left Leg", Vector3.new(1, 2, 1), CFrame.new(-0.5, -2, 0), Color3.fromRGB(45, 52, 64))
		mkPart("Right Leg", Vector3.new(1, 2, 1), CFrame.new(0.5, -2, 0), Color3.fromRGB(45, 52, 64))
		m.PrimaryPart = m:FindFirstChild("Torso")
		return m
	end

	local previewModel = nil
	local trackedLiveChar = nil
	local poseSourceChar = nil
	local framedChar = nil
	local srcRoot = nil
	local lastValidBaseCF = nil
	local syncPairs = {}
	local syncBonePairs = {}
	local attachedFollows = {}
	local liveCharConns = {}
	local pendingModelRebuild = false
	local pendingRebuildAt = 0
	local rigCenter = Vector3.new(0, 0, 0)
	local rigDist = 12.5
	local yaw = 0
	local pitch = 0.06
	local spinning = false
	local spinStart
	local resetAnimToken = 0
	local activeBonePairs = {}
	local skelLines = {}
	local skelWasVisible = false
	local adornFolder = nil
	local adornInlines = {}
	local adornEdges = {}
	local adornBuilt = false
	local adornBodyLimbs = {}
	local adornPartLookup = {}
	local rigSlots = {}
	local activeRigMode = "player"
	local modeSources = {}
	local transitionToken = 0
	local lastPoseStepAt = 0
	local resolveSourceCharacter
	local stepLivePose
	local ensureAdornParts

	local function disconnectLiveCharConns()
		for i = #liveCharConns, 1, -1 do
			local conn = liveCharConns[i]
			if conn then
				pcall(function()
					conn:Disconnect()
				end)
			end
			liveCharConns[i] = nil
		end
	end
	self:OnUnload(function()
		if hbPoseConn then
			pcall(function() hbPoseConn:Disconnect() end)
			hbPoseConn = nil
		end
		disconnectLiveCharConns()
		for k, slot in pairs(rigSlots) do
			if slot.Model and slot.Model.Parent then
				pcall(function() slot.Model:Destroy() end)
			elseif slot.Model then
				pcall(function() slot.Model:Destroy() end)
			end
			if slot.AdornFolder then
				pcall(function() slot.AdornFolder:Destroy() end)
			end
			rigSlots[k] = nil
		end
	end)

	local function isIgnoredPreviewClass(inst)
		return inst:IsA("Script")
			or inst:IsA("LocalScript")
			or inst:IsA("ModuleScript")
			or inst:IsA("ForceField")
			or inst:IsA("Sound")
			or inst:IsA("ParticleEmitter")
			or inst:IsA("Trail")
			or inst:IsA("Beam")
			or inst:IsA("BillboardGui")
			or inst:IsA("SurfaceGui")
			or inst:IsA("Highlight")
			or inst:IsA("Animator")
	end

	local function isExcludedPreviewPartName(nameStr)
		local ln = string.lower(nameStr)
		return ln == "humanoidrootpart"
			or string.find(ln, "hitbox", 1, true) ~= nil
			or string.find(ln, "collider", 1, true) ~= nil
			or string.find(ln, "kickbox", 1, true) ~= nil
	end

	local function isStructuralChild(inst)
		return inst:IsA("Tool")
			or inst:IsA("Accessory")
			or inst:IsA("Accoutrement")
			or inst:IsA("Model")
			or inst:IsA("BasePart")
			or inst:IsA("Shirt")
			or inst:IsA("Pants")
			or inst:IsA("ShirtGraphic")
			or inst:IsA("BodyColors")
			or inst:IsA("CharacterMesh")
	end

	local function isStructuralDescendant(inst, rootModel)
		if inst.Parent == rootModel then
			return isStructuralChild(inst)
		end
		if inst:IsA("Tool")
			or inst:IsA("Accessory")
			or inst:IsA("Accoutrement")
			or inst:IsA("Shirt")
			or inst:IsA("Pants")
			or inst:IsA("ShirtGraphic")
			or inst:IsA("BodyColors")
			or inst:IsA("CharacterMesh") then
			return true
		end
		if inst:IsA("Model") or (inst:IsA("BasePart") and inst.Parent and inst.Parent:IsA("Folder") and not isExcludedPreviewPartName(inst.Name)) then
			local ln = string.lower(inst.Name)
			return not string.find(ln, "effect", 1, true)
				and not string.find(ln, "muzzle", 1, true)
				and not string.find(ln, "casing", 1, true)
				and not string.find(ln, "flash", 1, true)
				and not string.find(ln, "tracer", 1, true)
				and not string.find(ln, "spark", 1, true)
		end
		return false
	end
	local R15_BONES = {
		"Head", "UpperTorso", "LowerTorso",
		"LeftUpperArm", "LeftLowerArm", "LeftHand",
		"RightUpperArm", "RightLowerArm", "RightHand",
		"LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
		"RightUpperLeg", "RightLowerLeg", "RightFoot",
	}
	local R15_LINKS = {
		{1, 2}, {2, 3},
		{2, 4}, {4, 5}, {5, 6},
		{2, 7}, {7, 8}, {8, 9},
		{3, 10}, {10, 11}, {11, 12},
		{3, 13}, {13, 14}, {14, 15},
	}
	local R6_BONES = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }
	local R6_LINKS = { {1, 2}, {2, 3}, {2, 4}, {2, 5}, {2, 6} }

	local function buildBonePairs(model)
		table.clear(activeBonePairs)
		if not model then
			return
		end
		local isR15 = model:FindFirstChild("UpperTorso") ~= nil
		local names = isR15 and R15_BONES or R6_BONES
		local links = isR15 and R15_LINKS or R6_LINKS
		local parts = {}
		for i = 1, #names do
			parts[i] = model:FindFirstChild(names[i])
		end
		for i = 1, #links do
			local a = parts[links[i][1]]
			local b = parts[links[i][2]]
			if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
				table.insert(activeBonePairs, { a, b })
			end
		end
	end

	local updateSkeletonProjection = LPH_NO_VIRTUALIZE(function()
		local st = Library.EspPreviewState
		if not st.Skeleton or #activeBonePairs == 0 or not viewport or not viewport.Parent then
			if skelWasVisible then
				skelWasVisible = false
				for i = 1, #skelLines do
					skelLines[i].Out.Visible = false
					skelLines[i].Fill.Visible = false
				end
			end
			return
		end
		local vs = viewport.AbsoluteSize
		if vs.X < 8 or vs.Y < 8 then
			return
		end
		skelWasVisible = true
		local camCF = cam.CFrame
		local tanHalfY = math.tan(math.rad(cam.FieldOfView) * 0.5)
		local aspect = vs.X / vs.Y
		local skCol = st.SkeletonColor or Color3.new(1, 1, 1)
		local skTrans = math.clamp(st.SkeletonTransparency or 0, 0, 1)
		local used = 0
		for i = 1, #activeBonePairs do
			local slot = skelLines[i]
			if slot then
				local pA = activeBonePairs[i][1].Position
				local pB = activeBonePairs[i][2].Position
				local lA = camCF:PointToObjectSpace(pA)
				local lB = camCF:PointToObjectSpace(pB)
				local dA = -lA.Z
				local dB = -lB.Z
				if dA > 0.05 and dB > 0.05 then
					used += 1
					local x1 = (0.5 + 0.5 * (lA.X / (dA * tanHalfY * aspect))) * vs.X
					local y1 = (0.5 - 0.5 * (lA.Y / (dA * tanHalfY))) * vs.Y
					local x2 = (0.5 + 0.5 * (lB.X / (dB * tanHalfY * aspect))) * vs.X
					local y2 = (0.5 - 0.5 * (lB.Y / (dB * tanHalfY))) * vs.Y
					local cx = (x1 + x2) * 0.5
					local cy = (y1 + y2) * 0.5
					local dx, dy = x2 - x1, y2 - y1
					local len = math.sqrt(dx * dx + dy * dy)
					local outLen = math.max(1, math.floor(len + 2.5))
					local fillLen = math.max(1, math.floor(len + 0.5))
					local ang = math.deg(math.atan2(dy, dx))
					if slot.LastCx == nil
						or math.abs(cx - slot.LastCx) >= 0.45
						or math.abs(cy - slot.LastCy) >= 0.45
						or outLen ~= slot.LastOutLen
						or math.abs(ang - slot.LastAng) >= 0.35 then
						slot.LastCx = cx
						slot.LastCy = cy
						slot.LastOutLen = outLen
						slot.LastAng = ang
						local pos = UDim2.fromOffset(cx, cy)
						slot.Out.Position = pos
						slot.Out.Size = UDim2.fromOffset(outLen, 3)
						slot.Out.Rotation = ang
						slot.Fill.Position = pos
						slot.Fill.Size = UDim2.fromOffset(fillLen, 1)
						slot.Fill.Rotation = ang
					end
					if slot.LastTrans ~= skTrans then
						slot.LastTrans = skTrans
						slot.Out.BackgroundTransparency = skTrans
						slot.Fill.BackgroundTransparency = skTrans
					end
					if slot.LastCol ~= skCol then
						slot.LastCol = skCol
						slot.Fill.BackgroundColor3 = skCol
					end
					if not slot.Out.Visible then
						slot.Out.Visible = true
						slot.Fill.Visible = true
					end
				end
			end
		end
		for i = used + 1, #skelLines do
			if skelLines[i].Out.Visible then
				skelLines[i].Out.Visible = false
				skelLines[i].Fill.Visible = false
			end
		end
	end)

	local updatePreviewCam = LPH_NO_VIRTUALIZE(function()
		if not cam or not cam.Parent then
			return
		end
		local cosP = math.cos(pitch)
		local dir = Vector3.new(math.sin(yaw) * cosP, math.sin(pitch), -math.cos(yaw) * cosP)
		cam.CFrame = CFrame.lookAt(rigCenter + dir * rigDist, rigCenter)
		if #skelLines > 0 then
			updateSkeletonProjection()
		end
	end)

	local function collectLivePairs(srcNode, dstNode, partLookup)
		local srcChildren = srcNode:GetChildren()
		local dstChildren = dstNode:GetChildren()
		local usedDst = {}
		local dstCursor = 1
		local dstCount = #dstChildren

		for i = 1, #srcChildren do
			local sc = srcChildren[i]
			if sc.Archivable and not isIgnoredPreviewClass(sc) then
				local sName = sc.Name
				local sClass = sc.ClassName
				local dc = nil

				if dstCursor <= dstCount and not usedDst[dstCursor] then
					local cand = dstChildren[dstCursor]
					if cand.Name == sName and cand.ClassName == sClass then
						dc = cand
						usedDst[dstCursor] = true
						dstCursor += 1
					end
				end

				if not dc then
					for j = 1, dstCount do
						if not usedDst[j] then
							local cand = dstChildren[j]
							if cand.Name == sName and cand.ClassName == sClass then
								dc = cand
								usedDst[j] = true
								if j >= dstCursor then
									dstCursor = j + 1
								end
								break
							end
						end
					end
				end

				if dc then
					if sc:IsA("BasePart") and dc:IsA("BasePart") then
						if not isExcludedPreviewPartName(sName) then
							local entry = {
								Src = sc,
								Dst = dc,
								LastTrans = sc.Transparency,
								AdornInline = nil,
								EdgeParts = nil,
								EdgeOffsets = nil,
							}
							table.insert(syncPairs, entry)
							partLookup[dc] = entry
						else
							dc.Transparency = 1
						end
					elseif sc:IsA("Bone") and dc:IsA("Bone") then
						table.insert(syncBonePairs, {
							Src = sc,
							Dst = dc,
						})
					end
					collectLivePairs(sc, dc, partLookup)
				end
			end
		end
	end

	local CORE_ADORN_LIMBS = {
		Head = true,
		Torso = true,
		UpperTorso = true,
		LowerTorso = true,
		["Left Arm"] = true,
		["Right Arm"] = true,
		["Left Leg"] = true,
		["Right Leg"] = true,
		LeftUpperArm = true,
		LeftLowerArm = true,
		RightUpperArm = true,
		RightLowerArm = true,
		LeftUpperLeg = true,
		LeftLowerLeg = true,
		RightUpperLeg = true,
		RightLowerLeg = true,
	}

	local MIRROR_LIMB_NAMES = {
		"Head",
		"Torso", "UpperTorso", "LowerTorso",
		"Left Arm", "Right Arm", "Left Leg", "Right Leg",
		"LeftUpperArm", "LeftLowerArm", "LeftHand",
		"RightUpperArm", "RightLowerArm", "RightHand",
		"LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
		"RightUpperLeg", "RightLowerLeg", "RightFoot",
	}

	local function resolveBodyRoot(charModel)
		if not charModel then
			return nil
		end
		return charModel:FindFirstChild("HumanoidRootPart")
			or charModel.PrimaryPart
			or charModel:FindFirstChild("Torso")
			or charModel:FindFirstChild("UpperTorso")
	end

	local function findPoseSourceLimb(poseChar, limbName)
		if not poseChar then
			return nil
		end
		local direct = poseChar:FindFirstChild(limbName)
		if direct and direct:IsA("BasePart") then
			return direct
		end
		local rec = poseChar:FindFirstChild(limbName, true)
		if rec and rec:IsA("BasePart") and not rec:FindFirstAncestorOfClass("Tool") then
			return rec
		end
		return nil
	end

	local function buildCrossRigSync(poseChar, model, partLookup, preAttachedByLimb)
		table.clear(syncPairs)
		table.clear(syncBonePairs)
		table.clear(attachedFollows)
		poseSourceChar = poseChar
		srcRoot = resolveBodyRoot(poseChar)

		local attachedByLimb = preAttachedByLimb
		if not attachedByLimb then
			attachedByLimb = {}
			-- Reuse already-computed relative offsets stored on model attribute/table if restoring
		end
		for limb, list in pairs(attachedByLimb) do
			attachedFollows[limb] = list
		end

		local dstByName = {}
		for i = 1, #MIRROR_LIMB_NAMES do
			local ln = MIRROR_LIMB_NAMES[i]
			local dp = model:FindFirstChild(ln)
			if not dp then
				local rec = model:FindFirstChild(ln, true)
				if rec and rec:IsA("BasePart") and not rec:FindFirstAncestorOfClass("Tool") then
					dp = rec
				end
			end
			if dp and dp:IsA("BasePart") and not isExcludedPreviewPartName(ln) then
				dstByName[ln] = dp
			end
		end

		for ln, dp in pairs(dstByName) do
			local sp = poseChar and findPoseSourceLimb(poseChar, ln) or nil
			local entry = {
				LimbName = ln,
				Src = sp,
				Dst = dp,
				SyncTrans = false,
				LastTrans = dp.Transparency,
				Attached = attachedByLimb[dp],
				AdornInline = nil,
				EdgeParts = nil,
				EdgeOffsets = nil,
			}
			table.insert(syncPairs, entry)
			if partLookup then
				partLookup[dp] = entry
			end
		end
	end

	local function rebindCrossRigPose(poseChar)
		poseSourceChar = poseChar
		srcRoot = resolveBodyRoot(poseChar)
		for i = 1, #syncPairs do
			local entry = syncPairs[i]
			local ln = entry.LimbName or (entry.Dst and entry.Dst.Name)
			entry.Src = (poseChar and ln) and findPoseSourceLimb(poseChar, ln) or nil
			entry.LastPos = nil
			entry.LastLook = nil
			entry.LastUp = nil
		end
	end

	local function saveActiveRigSlot(modeKey)
		if not previewModel then
			return
		end
		local pairsCopy = {}
		for i = 1, #syncPairs do pairsCopy[i] = syncPairs[i] end
		local boneSyncCopy = {}
		for i = 1, #syncBonePairs do boneSyncCopy[i] = syncBonePairs[i] end
		local attachedCopy = {}
		for k, v in pairs(attachedFollows) do attachedCopy[k] = v end
		local bonesCopy = {}
		for i = 1, #activeBonePairs do bonesCopy[i] = activeBonePairs[i] end
		local inlinesCopy = {}
		for i = 1, #adornInlines do inlinesCopy[i] = adornInlines[i] end
		local edgesCopy = {}
		for i = 1, #adornEdges do edgesCopy[i] = adornEdges[i] end
		local limbsCopy = {}
		for i = 1, #adornBodyLimbs do limbsCopy[i] = adornBodyLimbs[i] end

		previewModel.Parent = nil
		if adornFolder then
			adornFolder.Parent = nil
		end

		rigSlots[modeKey] = {
			Model = previewModel,
			LiveChar = trackedLiveChar,
			PoseSourceChar = poseSourceChar,
			FramedChar = framedChar,
			SrcRoot = srcRoot,
			LastValidBaseCF = lastValidBaseCF,
			SyncPairs = pairsCopy,
			SyncBonePairs = boneSyncCopy,
			AttachedFollows = attachedCopy,
			ActiveBonePairs = bonesCopy,
			AdornFolder = adornFolder,
			AdornInlines = inlinesCopy,
			AdornEdges = edgesCopy,
			AdornBuilt = adornBuilt,
			AdornBodyLimbs = limbsCopy,
			AdornPartLookup = adornPartLookup,
			RigCenter = rigCenter,
			RigDist = rigDist,
		}
	end

	local function restoreRigSlot(slot, modeKey)
		disconnectLiveCharConns()
		if previewModel and previewModel.Parent then
			previewModel.Parent = nil
		end
		if adornFolder and adornFolder.Parent then
			adornFolder.Parent = nil
		end
		activeRigMode = modeKey
		previewModel = slot.Model
		trackedLiveChar = slot.LiveChar
		poseSourceChar = slot.PoseSourceChar
		framedChar = slot.FramedChar
		srcRoot = slot.SrcRoot
		lastValidBaseCF = slot.LastValidBaseCF
		syncPairs = slot.SyncPairs
		syncBonePairs = slot.SyncBonePairs
		attachedFollows = slot.AttachedFollows or {}
		activeBonePairs = slot.ActiveBonePairs
		adornFolder = slot.AdornFolder
		adornInlines = slot.AdornInlines
		adornEdges = slot.AdornEdges
		adornBuilt = slot.AdornBuilt
		adornBodyLimbs = slot.AdornBodyLimbs
		adornPartLookup = slot.AdornPartLookup
		rigCenter = slot.RigCenter
		rigDist = slot.RigDist
		pendingModelRebuild = false
		if modeKey == "zombie" then
			local curPose = resolveSourceCharacter("player")
			if curPose ~= poseSourceChar then
				rebindCrossRigPose(curPose)
			end
		end
		if previewModel then
			previewModel.Parent = worldModel
		end
		if stepLivePose then
			stepLivePose(true)
		end
		updatePreviewCam()
		if shell and shell.RefreshEspOverlay then
			shell:RefreshEspOverlay()
		end
	end

	ensureAdornParts = function()
		if adornBuilt or not previewModel then
			return
		end
		adornBuilt = true
		if adornFolder then
			adornFolder:Destroy()
		end
		table.clear(adornInlines)
		table.clear(adornEdges)
		adornFolder = Instance.new("Folder")
		adornFolder.Name = "PreviewAdorn"
		local edgeThick = 0.036
		for _, limb in ipairs(adornBodyLimbs) do
			if limb and limb.Parent then
				local cf = limb.CFrame
				local sz = limb.Size
				local inl = Instance.new("Part")
				inl.Name = "AdornInline"
				inl.Size = sz + Vector3.new(0.03, 0.03, 0.03)
				inl.CFrame = cf
				inl.Material = Enum.Material.SmoothPlastic
				inl.TopSurface = Enum.SurfaceType.Smooth
				inl.BottomSurface = Enum.SurfaceType.Smooth
				inl.Anchored = true
				inl.CanCollide = false
				inl.CanTouch = false
				inl.CanQuery = false
				inl.CastShadow = false
				inl.Parent = adornFolder
				table.insert(adornInlines, inl)

				local pad = (limb.Name == "Head") and 0.14 or 0.10
				local bsz = sz + Vector3.new(pad, pad, pad)
				local hx, hy, hz = bsz.X * 0.5, bsz.Y * 0.5, bsz.Z * 0.5
				local edgeParts = {}
				local edgeOffsets = {}
				local function addEdge(edgeSize, offsetVec)
					local offCF = CFrame.new(offsetVec)
					local ep = Instance.new("Part")
					ep.Name = "AdornEdge"
					ep.Size = edgeSize
					ep.CFrame = cf * offCF
					ep.Material = Enum.Material.Neon
					ep.TopSurface = Enum.SurfaceType.Smooth
					ep.BottomSurface = Enum.SurfaceType.Smooth
					ep.Anchored = true
					ep.CanCollide = false
					ep.CanTouch = false
					ep.CanQuery = false
					ep.CastShadow = false
					ep.Parent = adornFolder
					table.insert(adornEdges, ep)
					table.insert(edgeParts, ep)
					table.insert(edgeOffsets, offCF)
				end
				local exSize = Vector3.new(bsz.X + edgeThick, edgeThick, edgeThick)
				local eySize = Vector3.new(edgeThick, bsz.Y + edgeThick, edgeThick)
				local ezSize = Vector3.new(edgeThick, edgeThick, bsz.Z + edgeThick)
				for _, sy in ipairs({ -hy, hy }) do
					for _, szSide in ipairs({ -hz, hz }) do
						addEdge(exSize, Vector3.new(0, sy, szSide))
					end
				end
				for _, sx in ipairs({ -hx, hx }) do
					for _, szSide in ipairs({ -hz, hz }) do
						addEdge(eySize, Vector3.new(sx, 0, szSide))
					end
				end
				for _, sx in ipairs({ -hx, hx }) do
					for _, sy in ipairs({ -hy, hy }) do
						addEdge(ezSize, Vector3.new(sx, sy, 0))
					end
				end

				local pairEntry = adornPartLookup[limb]
				if pairEntry then
					pairEntry.AdornInline = inl
					pairEntry.EdgeParts = edgeParts
					pairEntry.EdgeOffsets = edgeOffsets
				end
			end
		end
	end

	local function setRigModel(model, liveChar, forceReframe, preserveOtherSlots, destroyPrevCurrent)
		disconnectLiveCharConns()
		syncPairs = {}
		syncBonePairs = {}
		attachedFollows = {}
		activeBonePairs = {}
		adornInlines = {}
		adornEdges = {}
		adornBuilt = false
		adornBodyLimbs = {}
		adornPartLookup = {}
		pendingModelRebuild = false
		if previewModel then
			if (not preserveOtherSlots) or destroyPrevCurrent then
				pcall(function() previewModel:Destroy() end)
			elseif previewModel.Parent then
				previewModel.Parent = nil
			end
		end
		if adornFolder then
			if (not preserveOtherSlots) or destroyPrevCurrent then
				pcall(function() adornFolder:Destroy() end)
			elseif adornFolder.Parent then
				adornFolder.Parent = nil
			end
		end
		adornFolder = nil
		previewModel = model
		trackedLiveChar = liveChar
		poseSourceChar = nil
		srcRoot = nil
		lastValidBaseCF = nil

		local partLookup = adornPartLookup
		if liveChar and liveChar.Parent and (activeRigMode == "player" or activeRigMode == "local") then
			srcRoot = liveChar:FindFirstChild("HumanoidRootPart")
				or liveChar.PrimaryPart
				or liveChar:FindFirstChild("Torso")
				or liveChar:FindFirstChild("UpperTorso")
			collectLivePairs(liveChar, model, partLookup)

			local function queueRebuild()
				if not pendingModelRebuild then
					pendingModelRebuild = true
					pendingRebuildAt = os.clock()
				end
			end
			table.insert(liveCharConns, liveChar.DescendantAdded:Connect(function(desc)
				if isStructuralDescendant(desc, liveChar) then
					queueRebuild()
				end
			end))
			table.insert(liveCharConns, liveChar.DescendantRemoving:Connect(function(desc)
				if isStructuralDescendant(desc, liveChar) then
					queueRebuild()
				end
			end))
		end

		local needFraming = (liveChar == nil) or (liveChar ~= framedChar) or (forceReframe == true)
		local hrp = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
		local jointPairs = {}
		for _, desc in ipairs(model:GetDescendants()) do
			if desc:IsA("JointInstance") then
				if desc:IsA("Motor6D") and needFraming then
					desc.Transform = CFrame.identity
				end
				if desc.Part0 and desc.Part1 then
					table.insert(jointPairs, { desc.Part0, desc.Part1, desc.C0 * desc.C1:Inverse() })
				end
			elseif desc:IsA("WeldConstraint") and desc.Part0 and desc.Part1 then
				table.insert(jointPairs, { desc.Part0, desc.Part1, desc.Part0.CFrame:ToObjectSpace(desc.Part1.CFrame) })
			end
		end
		if needFraming then
			if hrp and hrp:IsA("BasePart") then
				model.PrimaryPart = hrp
				hrp.CFrame = CFrame.new(0, 0, 0)
			end
			if hrp then
				local placed = { [hrp] = true }
				local function solve()
					local progressed = true
					while progressed do
						progressed = false
						for _, j in ipairs(jointPairs) do
							local p0, p1, offset = j[1], j[2], j[3]
							if placed[p0] and not placed[p1] then
								p1.CFrame = p0.CFrame * offset
								placed[p1] = true
								progressed = true
							elseif placed[p1] and not placed[p0] then
								p0.CFrame = p1.CFrame * offset:Inverse()
								placed[p0] = true
								progressed = true
							end
						end
					end
				end
				solve()
				for _, acc in ipairs(model:GetChildren()) do
					local handle = acc:IsA("Accessory") and acc:FindFirstChild("Handle")
					local att = handle and not placed[handle] and handle:FindFirstChildOfClass("Attachment")
					if att then
						for _, limb in ipairs(model:GetChildren()) do
							local target = limb:IsA("BasePart") and placed[limb] and limb:FindFirstChild(att.Name)
							if target and target:IsA("Attachment") then
								handle.CFrame = limb.CFrame * target.CFrame * att.CFrame:Inverse()
								placed[handle] = true
								break
							end
						end
					end
				end
				solve()
			end
		elseif hrp and hrp:IsA("BasePart") then
			model.PrimaryPart = hrp
		end

		if activeRigMode == "zombie" then
			-- Map every cosmetic zombie overlay part (hair/clothes/vest/stain/etc.) to its driving body limb
			local coreSet = {}
			local limbList = {}
			for i = 1, #MIRROR_LIMB_NAMES do
				local ln = MIRROR_LIMB_NAMES[i]
				local lp = model:FindFirstChild(ln)
				if not lp then
					local rec = model:FindFirstChild(ln, true)
					if rec and rec:IsA("BasePart") and not rec:FindFirstAncestorOfClass("Tool") then
						lp = rec
					end
				end
				if lp and lp:IsA("BasePart") and not isExcludedPreviewPartName(ln) then
					coreSet[lp] = lp
					table.insert(limbList, lp)
				end
			end
			-- Propagate limb ownership across joints/welds (up to 6 hops) so multi-part accessories follow smoothly
			for _ = 1, 6 do
				local changed = false
				for _, j in ipairs(jointPairs) do
					local p0, p1 = j[1], j[2]
					if coreSet[p0] and not coreSet[p1] then
						coreSet[p1] = coreSet[p0]
						changed = true
					elseif coreSet[p1] and not coreSet[p0] then
						coreSet[p0] = coreSet[p1]
						changed = true
					end
				end
				if not changed then
					break
				end
			end
			-- Accessory Handle attachment fallback
			for _, acc in ipairs(model:GetChildren()) do
				local handle = acc:IsA("Accessory") and acc:FindFirstChild("Handle")
				local att = handle and not coreSet[handle] and handle:FindFirstChildOfClass("Attachment")
				if att then
					for _, lp in ipairs(limbList) do
						if lp:FindFirstChild(att.Name) then
							coreSet[handle] = lp
							break
						end
					end
				end
			end

			local preAttached = {}
			local defaultParent = model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or limbList[1]
			for _, desc in ipairs(model:GetDescendants()) do
				if desc:IsA("BasePart") and not coreSet[desc] or (coreSet[desc] and coreSet[desc] ~= desc) then
					if desc:IsA("BasePart") and desc ~= hrp and not isExcludedPreviewPartName(desc.Name) then
						local ownerLimb = coreSet[desc]
						if not ownerLimb and #limbList > 0 then
							local bestD = math.huge
							local dp = desc.Position
							for _, lp in ipairs(limbList) do
								local d = (lp.Position - dp).Magnitude
								if d < bestD then
									bestD = d
									ownerLimb = lp
								end
							end
						end
						ownerLimb = ownerLimb or defaultParent
						if ownerLimb and ownerLimb ~= desc then
							preAttached[ownerLimb] = preAttached[ownerLimb] or {}
							table.insert(preAttached[ownerLimb], {
								Dst = desc,
								RelCF = ownerLimb.CFrame:ToObjectSpace(desc.CFrame),
							})
						end
					end
				end
			end

			local poseSrc = resolveSourceCharacter("player")
			buildCrossRigSync(poseSrc, model, partLookup, preAttached)
		end

		for _, desc in ipairs(model:GetDescendants()) do
			if desc:IsA("Humanoid") then
				desc.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				desc.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
				desc.PlatformStand = true
				desc.AutoRotate = false
				pcall(function()
					desc.EvaluateStateMachine = false
				end)
			elseif isIgnoredPreviewClass(desc) then
				desc:Destroy()
			elseif desc:IsA("JointInstance") or desc:IsA("WeldConstraint") or desc:IsA("Constraint") then
				pcall(function()
					desc.Enabled = false
				end)
			elseif desc:IsA("BasePart") then
				desc.Anchored = true
				desc.CanCollide = false
				desc.CanTouch = false
				desc.CanQuery = false
				desc.CastShadow = false
				desc.LocalTransparencyModifier = 0
				if isExcludedPreviewPartName(desc.Name) then
					desc.Transparency = 1
				end
			end
		end

		model.Parent = worldModel
		buildBonePairs(model)
		if adornFolder and not preserveOtherSlots then
			adornFolder:Destroy()
		end
		adornFolder = nil
		for _, ch in ipairs(model:GetChildren()) do
			if ch:IsA("BasePart") and ch.Transparency < 0.98 and not isExcludedPreviewPartName(ch.Name) and CORE_ADORN_LIMBS[ch.Name] then
				table.insert(adornBodyLimbs, ch)
			end
		end
		if #adornBodyLimbs == 0 then
			for _, desc in ipairs(model:GetDescendants()) do
				if desc:IsA("BasePart") and desc.Transparency < 0.98 and not isExcludedPreviewPartName(desc.Name)
					and CORE_ADORN_LIMBS[desc.Name]
					and not desc:FindFirstAncestorOfClass("Accessory")
					and not desc:FindFirstAncestorOfClass("Accoutrement")
					and not desc:FindFirstAncestorOfClass("Tool") then
					table.insert(adornBodyLimbs, desc)
				end
			end
		end
		if #adornBodyLimbs == 0 then
			for _, ch in ipairs(model:GetChildren()) do
				if ch:IsA("BasePart") and ch.Transparency < 0.98 and not isExcludedPreviewPartName(ch.Name) then
					table.insert(adornBodyLimbs, ch)
				end
			end
		end
		local stNow = Library.EspPreviewState
		if stNow.Chams and adornFolder == nil then
			local cType = string.lower(tostring(stNow.ChamsType or "adornment"))
			if (cType:find("adornment", 1, true) ~= nil) or (cType:find("obfsc", 1, true) ~= nil) or (cType == "glow") or (cType == "wireframe") then
				ensureAdornParts()
			end
		end

		if needFraming then
			framedChar = liveChar
			local minX, minY, minZ = math.huge, math.huge, math.huge
			local maxX, maxY, maxZ = -math.huge, -math.huge, -math.huge
			local bMinX, bMinY, bMinZ = math.huge, math.huge, math.huge
			local bMaxX, bMaxY, bMaxZ = -math.huge, -math.huge, -math.huge
			local hasVis, hasBodyVis = false, false
			for _, desc in ipairs(model:GetDescendants()) do
				if desc:IsA("BasePart") and desc.Transparency < 0.98 and not isExcludedPreviewPartName(desc.Name) then
					hasVis = true
					local ln = string.lower(desc.Name)
					local cf = desc.CFrame
					local p = cf.Position
					local rX, rY, rZ = cf.RightVector * (desc.Size.X * 0.5), cf.UpVector * (desc.Size.Y * 0.5), cf.LookVector * (desc.Size.Z * 0.5)
					local ex = math.abs(rX.X) + math.abs(rY.X) + math.abs(rZ.X)
					local ey = math.abs(rX.Y) + math.abs(rY.Y) + math.abs(rZ.Y)
					local ez = math.abs(rX.Z) + math.abs(rY.Z) + math.abs(rZ.Z)
					if p.X - ex < minX then minX = p.X - ex end
					if p.Y - ey < minY then minY = p.Y - ey end
					if p.Z - ez < minZ then minZ = p.Z - ez end
					if p.X + ex > maxX then maxX = p.X + ex end
					if p.Y + ey > maxY then maxY = p.Y + ey end
					if p.Z + ez > maxZ then maxZ = p.Z + ez end
					if not desc:FindFirstAncestorOfClass("Tool") and not desc:FindFirstAncestorOfClass("Accessory") and not desc:FindFirstAncestorOfClass("Accoutrement") then
						if ln == "head" or string.find(ln, "torso", 1, true) or string.find(ln, "arm", 1, true) or string.find(ln, "hand", 1, true) or string.find(ln, "leg", 1, true) or string.find(ln, "foot", 1, true) then
							hasBodyVis = true
							if p.X - ex < bMinX then bMinX = p.X - ex end
							if p.Y - ey < bMinY then bMinY = p.Y - ey end
							if p.Z - ez < bMinZ then bMinZ = p.Z - ez end
							if p.X + ex > bMaxX then bMaxX = p.X + ex end
							if p.Y + ey > bMaxY then bMaxY = p.Y + ey end
							if p.Z + ez > bMaxZ then bMaxZ = p.Z + ez end
						end
					end
				end
			end
			if hasBodyVis then
				rigCenter = Vector3.new((bMinX + bMaxX) * 0.5, (bMinY + bMaxY) * 0.5, (bMinZ + bMaxZ) * 0.5)
				local vy = math.max(2, bMaxY - bMinY)
				local vx = math.max(1.5, bMaxX - bMinX)
				rigDist = math.clamp(math.max(vy * 2.45, vx * 3.0), 9.5, 19.0)
			elseif hasVis then
				rigCenter = Vector3.new((minX + maxX) * 0.5, (minY + maxY) * 0.5, (minZ + maxZ) * 0.5)
				local vy = math.max(2, maxY - minY)
				local vx = math.max(1.5, maxX - minX)
				rigDist = math.clamp(math.max(vy * 2.45, vx * 3.0), 9.5, 19.0)
			else
				local cf, sz = model:GetBoundingBox()
				rigCenter = cf.Position
				rigDist = math.clamp(math.max(sz.Y * 2.45, sz.X * 3.0, 12.0), 9.5, 19.0)
			end
		end

		if stepLivePose then
			stepLivePose(true)
		end
		updatePreviewCam()
		if shell and shell.RefreshEspOverlay then
			shell:RefreshEspOverlay()
		end
	end

	resolveSourceCharacter = function(modeOverride)
		local mKey = modeOverride or activeRigMode
		local modSrc = modeSources[mKey]
		if type(modSrc) == "function" then
			local ok, custom = pcall(modSrc)
			if ok and typeof(custom) == "Instance" and custom:IsA("Model") then
				return custom
			end
		elseif typeof(modSrc) == "Instance" and modSrc:IsA("Model") then
			return modSrc
		end
		if mKey == "zombie" then
			return nil
		end
		if type(Library.GetEspPreviewModel) == "function" then
			local ok, custom = pcall(Library.GetEspPreviewModel)
			if ok and typeof(custom) == "Instance" and custom:IsA("Model") then
				return custom
			end
		end
		local we = workspace:FindFirstChild("WORKSPACE_Entities")
		local plrsFolder = we and we:FindFirstChild("Players")
		local wsChar = plrsFolder and plrsFolder:FindFirstChild(LocalPlayer.Name)
		if wsChar and wsChar:IsA("Model") then
			return wsChar
		end
		if LocalPlayer.Character and LocalPlayer.Character:IsA("Model") then
			return LocalPlayer.Character
		end
		local directChar = workspace:FindFirstChild(LocalPlayer.Name)
		if directChar and directChar:IsA("Model") then
			return directChar
		end
		return nil
	end

	local function cloneModelSanitized(liveChar, modeKey)
		if not liveChar then
			return nil, nil
		end
		local flipped = {}
		if not liveChar.Archivable then
			table.insert(flipped, liveChar)
			liveChar.Archivable = true
		end
		for _, desc in ipairs(liveChar:GetDescendants()) do
			if not desc.Archivable and not isIgnoredPreviewClass(desc) then
				table.insert(flipped, desc)
				desc.Archivable = true
			end
		end
		local ok, cloned = pcall(function()
			return liveChar:Clone()
		end)
		for i = #flipped, 1, -1 do
			pcall(function()
				flipped[i].Archivable = false
			end)
		end
		if ok and cloned then
			if (modeKey or activeRigMode) ~= "local" and type(Library.SanitizePreviewClone) == "function" then
				pcall(Library.SanitizePreviewClone, cloned, liveChar, modeKey or activeRigMode)
			end
			local hrp = cloned:FindFirstChild("HumanoidRootPart") or cloned:FindFirstChild("Torso") or cloned:FindFirstChild("UpperTorso")
			if hrp and hrp:IsA("BasePart") then
				cloned.PrimaryPart = hrp
			end
			return cloned, liveChar
		end
		return nil, nil
	end

	local function cloneCurrentCharacter()
		return cloneModelSanitized(resolveSourceCharacter("player"), "player")
	end

	local lastModelRefreshAt = 0
	local modelRefreshQueued = false
	self._EspModelDirty = false

	function shell:NeedsCharacterRefresh()
		local modeKey = (activeRigMode == "local") and "local" or "player"
		local liveChar = resolveSourceCharacter(modeKey)
		if activeRigMode ~= modeKey then
			local slot = rigSlots[modeKey]
			return liveChar ~= nil and (not slot or slot.LiveChar ~= liveChar)
		end
		return liveChar ~= nil and liveChar ~= trackedLiveChar
	end

	function shell:RefreshRigModel(forceImmediate, forceReframe)
		if not viewport or not viewport.Parent then
			return false
		end
		if activeRigMode ~= "player" and activeRigMode ~= "local" then
			local oldPlayerSlot = rigSlots["player"]
			if oldPlayerSlot then
				if oldPlayerSlot.Model then pcall(function() oldPlayerSlot.Model:Destroy() end) end
				if oldPlayerSlot.AdornFolder then pcall(function() oldPlayerSlot.AdornFolder:Destroy() end) end
				rigSlots["player"] = nil
			end
			local oldLocalSlot = rigSlots["local"]
			if oldLocalSlot then
				if oldLocalSlot.Model then pcall(function() oldLocalSlot.Model:Destroy() end) end
				if oldLocalSlot.AdornFolder then pcall(function() oldLocalSlot.AdornFolder:Destroy() end) end
				rigSlots["local"] = nil
			end
			Library._EspModelDirty = true
			return false
		end
		if not shell.IsOpen and not forceImmediate then
			Library._EspModelDirty = true
			return false
		end
		local now = os.clock()
		if not forceImmediate and (now - lastModelRefreshAt) < 0.25 then
			if not modelRefreshQueued then
				modelRefreshQueued = true
				task.delay(0.28, function()
					modelRefreshQueued = false
					if viewport and viewport.Parent and (shell.IsOpen or Library._EspModelDirty) then
						shell:RefreshRigModel(true, forceReframe)
					end
				end)
			end
			return false
		end
		lastModelRefreshAt = now
		local modeKey = activeRigMode
		local c, liveChar = cloneModelSanitized(resolveSourceCharacter(modeKey), modeKey)
		if c then
			Library._EspModelDirty = false
			setRigModel(c, liveChar, forceReframe, true, true)
			return true
		end
		return false
	end

	stepLivePose = LPH_NO_VIRTUALIZE(function(force)
		if not viewport or not viewport.Parent then
			return
		end
		if not shell.IsOpen and not force then
			return
		end
		local isZombieMirror = (activeRigMode == "zombie")
		local isLocalMirror = (activeRigMode == "local")
		if activeRigMode ~= "player" and not isLocalMirror and not isZombieMirror and not force then
			return
		end
		local now = os.clock()
		if not force then
			-- Cap live pose sync at 60Hz max and delta-gate stationary limbs so idle GPU redraws stay 0
			if (now - lastPoseStepAt) < 0.016 then
				return
			end
			lastPoseStepAt = now
		end

		local liveChar
		if isZombieMirror then
			liveChar = poseSourceChar
			if not liveChar or not liveChar.Parent then
				local cand = resolveSourceCharacter("player")
				if cand and cand.Parent then
					rebindCrossRigPose(cand)
					liveChar = cand
				else
					return
				end
			elseif not force and (now - lastCharCheckAt) >= 0.35 then
				lastCharCheckAt = now
				local cand = resolveSourceCharacter("player")
				if cand and cand ~= liveChar then
					rebindCrossRigPose(cand)
					liveChar = cand
				end
			end
		else
			liveChar = trackedLiveChar
			if not liveChar or not liveChar.Parent then
				if activeRigMode == "player" or isLocalMirror then
					local cand = resolveSourceCharacter(activeRigMode)
					if cand and cand ~= trackedLiveChar then
						shell:RefreshRigModel(true, true)
					end
				end
				return
			end
			if activeRigMode ~= "player" and not isLocalMirror then
				return
			end
			if not force then
				if pendingModelRebuild and (now - pendingRebuildAt) >= 0.12 then
					pendingModelRebuild = false
					shell:RefreshRigModel(true, false)
					return
				end
				if (now - lastCharCheckAt) >= 0.35 then
					lastCharCheckAt = now
					local cand = resolveSourceCharacter(activeRigMode)
					if cand and cand ~= liveChar then
						shell:RefreshRigModel(true, true)
						return
					end
				end
			end
		end

		local root = srcRoot
		if not root or not root.Parent then
			root = resolveBodyRoot(liveChar)
			srcRoot = root
			if not root or not root.Parent then
				return
			end
		end

		local rootCF = root.CFrame
		local p = rootCF.Position
		local lv = rootCF.LookVector
		local fx, fz = lv.X, lv.Z
		local magSq = fx * fx + fz * fz
		local baseCF
		if magSq > 1e-4 then
			local invMag = 1 / math.sqrt(magSq)
			baseCF = CFrame.lookAt(p, p + Vector3.new(fx * invMag, 0, fz * invMag))
			lastValidBaseCF = baseCF
		elseif lastValidBaseCF then
			baseCF = lastValidBaseCF.Rotation + p
		else
			baseCF = CFrame.new(p)
		end
		local invBase = baseCF:Inverse()

		local st = Library.EspPreviewState
		local chamsActive = (st.Chams == true) and (adornFolder ~= nil) and (adornFolder.Parent == worldModel)
		local anyMoved = force == true
		local pairsArr = syncPairs
		for i = 1, #pairsArr do
			local entry = pairsArr[i]
			local sp = entry.Src
			local dp = entry.Dst
			if sp and sp.Parent and dp and dp.Parent then
				local relCF = invBase * sp.CFrame
				local lp = entry.LastPos
				local rp = relCF.Position
				local ll = entry.LastLook
				local lu = entry.LastUp
				local rl = relCF.LookVector
				local ru = relCF.UpVector
				local moved = force == true
					or not lp
					or math.abs(rp.X - lp.X) > 0.004
					or math.abs(rp.Y - lp.Y) > 0.004
					or math.abs(rp.Z - lp.Z) > 0.004
					or rl:Dot(ll) < 0.9997
					or ru:Dot(lu) < 0.9997
				if moved then
					anyMoved = true
					entry.LastPos = rp
					entry.LastLook = rl
					entry.LastUp = ru
					dp.CFrame = relCF

					local attList = entry.Attached
					if attList then
						for j = 1, #attList do
							local att = attList[j]
							local adst = att.Dst
							if adst and adst.Parent then
								adst.CFrame = relCF * att.RelCF
							end
						end
					end

					if chamsActive and entry.AdornInline then
						local inl = entry.AdornInline
						if inl.Parent then
							inl.CFrame = relCF
						end
						local eParts = entry.EdgeParts
						local eOffs = entry.EdgeOffsets
						if eParts and eOffs then
							for j = 1, #eParts do
								local ep = eParts[j]
								if ep.Parent then
									ep.CFrame = relCF * eOffs[j]
								end
							end
						end
					end
				end

				if entry.SyncTrans ~= false then
					local ovMap = (activeRigMode ~= "local") and Library.PreviewOrigTransMap or nil
					local tr = (ovMap and ovMap[sp]) or sp.Transparency
					if tr ~= entry.LastTrans then
						entry.LastTrans = tr
						dp.Transparency = tr
					end
				end
			elseif (not isZombieMirror) and not pendingModelRebuild then
				pendingModelRebuild = true
				pendingRebuildAt = os.clock()
			end
		end

		local bArr = syncBonePairs
		for i = 1, #bArr do
			local b = bArr[i]
			if b.Src.Parent and b.Dst.Parent then
				if b.Dst.Transform ~= b.Src.Transform then
					b.Dst.Transform = b.Src.Transform
					anyMoved = true
				end
			end
		end

		if anyMoved and st.Skeleton and #activeBonePairs > 0 then
			updateSkeletonProjection()
		end
	end)
	shell.StepLivePose = stepLivePose

	function shell:PrewarmMode(modeKey, sourceModel)
		if sourceModel then
			modeSources[modeKey] = sourceModel
		end
		if rigSlots[modeKey] or activeRigMode == modeKey then
			return true
		end
		local src = resolveSourceCharacter(modeKey)
		if not src then
			return false
		end
		local cloned, liveSrc = cloneModelSanitized(src, modeKey)
		if not cloned then
			return false
		end
		local prevMode = activeRigMode
		saveActiveRigSlot(prevMode)
		activeRigMode = modeKey
		previewModel = nil
		adornFolder = nil
		setRigModel(cloned, ((modeKey == "player" or modeKey == "local") and liveSrc or nil), true, true, false)
		saveActiveRigSlot(modeKey)
		local prevSlot = rigSlots[prevMode]
		if prevSlot then
			restoreRigSlot(prevSlot, prevMode)
		end
		return true
	end

	function shell:SetPreviewMode(modeKey, sourceModel, title, smooth)
		modeKey = tostring(modeKey or "player")
		if sourceModel then
			modeSources[modeKey] = sourceModel
		end
		if title then
			shell:SetPreviewTitle(title)
		end
		if activeRigMode == modeKey and previewModel then
			if shell.RefreshEspOverlay then
				shell:RefreshEspOverlay()
			end
			return true
		end

		transitionToken += 1
		local myTok = transitionToken
		local doSwap = function()
			if not viewport or not viewport.Parent or myTok ~= transitionToken then
				return
			end
			local prevMode = activeRigMode
			saveActiveRigSlot(prevMode)
			activeRigMode = modeKey
			Library.EspPreviewState.PreviewMode = modeKey
			local cached = rigSlots[modeKey]
			if cached and cached.Model then
				restoreRigSlot(cached, modeKey)
			else
				local src = resolveSourceCharacter(modeKey)
				local cloned, liveSrc
				if src then
					cloned, liveSrc = cloneModelSanitized(src, modeKey)
				end
				if cloned then
					setRigModel(cloned, ((modeKey == "player" or modeKey == "local") and liveSrc or nil), true, true)
				else
					setRigModel(buildFallbackRig(), nil, true, true)
				end
			end
		end

		if smooth ~= false and shell.IsOpen and viewport.Visible then
			task.spawn(function()
				Library:Tween(viewport, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					ImageTransparency = 0.72,
				})
				task.wait(0.055)
				if myTok ~= transitionToken or not viewport or not viewport.Parent then
					return
				end
				doSwap()
				Library:Tween(viewport, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					ImageTransparency = 0,
				})
			end)
		else
			doSwap()
			viewport.ImageTransparency = 0
		end
		return true
	end

	local hbPoseStep = LPH_NO_VIRTUALIZE(function()
		if not self.Unloaded and shell.IsOpen then
			stepLivePose(false)
		elseif hbPoseConn then
			hbPoseConn:Disconnect()
			hbPoseConn = nil
		end
	end)
	syncPreviewHeartbeat = function(want)
		if want and not self.Unloaded then
			if not hbPoseConn then
				hbPoseConn = self:AddConnection(RunService.Heartbeat, hbPoseStep)
			end
		elseif hbPoseConn then
			pcall(function() hbPoseConn:Disconnect() end)
			hbPoseConn = nil
		end
	end
	if shell.IsOpen then
		syncPreviewHeartbeat(true)
	end

	local initialLive, initialSource = cloneCurrentCharacter()
	if initialLive then
		setRigModel(initialLive, initialSource, true)
	else
		self._EspModelDirty = true
		setRigModel(buildFallbackRig(), nil, true)
		task.spawn(function()
			for _ = 1, 16 do
				task.wait(0.45)
				if not viewport or not viewport.Parent then
					return
				end
				local c, src = cloneCurrentCharacter()
				if c then
					Library._EspModelDirty = false
					setRigModel(c, src, true)
					return
				end
			end
		end)
	end

	self:AddConnection(LocalPlayer.CharacterAdded, function()
		self._EspModelDirty = true
		task.delay(0.35, function()
			if viewport and viewport.Parent and shell.IsOpen then
				shell:RefreshRigModel(true, true)
			end
		end)
	end)

	local weRoot = workspace:FindFirstChild("WORKSPACE_Entities")
	local wePlayers = weRoot and weRoot:FindFirstChild("Players")
	if wePlayers then
		self:AddConnection(wePlayers.ChildAdded, function(child)
			if child.Name == LocalPlayer.Name then
				self._EspModelDirty = true
				task.delay(0.35, function()
					if viewport and viewport.Parent and shell.IsOpen then
						shell:RefreshRigModel(true, true)
					end
				end)
			end
		end)
	end

	local overlay = self:Create("Frame", {
		Name = "EspOverlay",
		Position = UDim2.fromOffset(6, 14),
		Size = UDim2.new(1, -12, 1, -20),
		BackgroundTransparency = 1,
		ZIndex = 16,
	}, secOuter)

	local spinBtn = self:Create("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 19,
	}, overlay)

	spinBtn.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			resetAnimToken += 1
			spinning = true
			spinStart = self:GetMouseLocation()
			self:BeginDrag(function()
				if spinning then
					local cur = self:GetMouseLocation()
					local delta = cur - spinStart
					spinStart = cur
					yaw = yaw - delta.X * 0.015
					pitch = math.clamp(pitch + delta.Y * 0.01, -0.45, 0.45)
					updatePreviewCam()
				end
			end, function()
				spinning = false
			end)
		end
	end)

	local resetTextSize = math.max(10, (self.ThemeSettings.TextSize or 12) - 1)
	local resetTxtW = math.max(38, math.ceil(self:MeasureText("reset", resetTextSize).X) + 12)
	local resetOuter, resetInner, resetFill, resetGrad = self:CreateBox(shell.Header, {
		Name = "PreviewResetButton",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -6, 0.5, 0),
		Size = UDim2.fromOffset(resetTxtW, 16),
		TopKey = "tab top",
		BottomKey = "tab bottom",
		ZIndex = 16,
	})
	local resetHovering = false
	local resetLbl = self:Create("TextLabel", {
		Name = "Label",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "reset",
		TextSize = resetTextSize,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextYAlignment = Enum.TextYAlignment.Center,
		ZIndex = 17,
	}, resetFill)
	self:RegisterTheme(resetLbl, "TextColor3", function(t)
		return resetHovering and (t["active text"] or Color3.new(1, 1, 1)) or (t["body text"] or Color3.fromRGB(142, 142, 142))
	end)
	self:RegisterFontTarget(resetLbl)
	local resetBtn = self:Create("TextButton", {
		Name = "HitArea",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 18,
	}, resetOuter)
	table.insert(shell._HeaderControls, resetOuter)
	for _, obj in ipairs({ resetOuter, resetInner, resetFill, resetLbl, resetBtn }) do
		self:RegisterFade(shell, obj, "content")
	end
	self:BindTooltip(resetOuter, "refresh character snapshot & reset view")
	local function syncResetVisual(fast, pressed)
		local info = TweenInfo.new(fast and 0.08 or 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local targetBorder = pressed and self.Theme["accent"] or (resetHovering and self.Theme["inner border"]:Lerp(self.Theme["accent"], 0.45) or self.Theme["inner border"])
		local targetText = pressed and self.Theme["accent"] or (resetHovering and self.Theme["active text"] or self.Theme["body text"])
		local topCol = pressed and self.Theme["active tab top"]:Lerp(self.Theme["accent"], 0.22) or (resetHovering and self.Theme["tab top"]:Lerp(self.Theme["active tab top"], 0.55) or self.Theme["tab top"])
		local botCol = pressed and self.Theme["active tab bottom"]:Lerp(self.Theme["accent"], 0.15) or (resetHovering and self.Theme["tab bottom"]:Lerp(self.Theme["active tab bottom"], 0.55) or self.Theme["tab bottom"])
		self:Tween(resetInner, info, { BackgroundColor3 = targetBorder })
		self:Tween(resetLbl, info, { TextColor3 = targetText })
		resetGrad.Color = ColorSequence.new(topCol, botCol)
	end
	table.insert(self.ThemeRegistry, {
		Object = resetInner,
		Property = "BackgroundColor3",
		Key = function(t)
			return resetHovering and t["inner border"]:Lerp(t["accent"], 0.45) or t["inner border"]
		end,
	})
	syncResetVisual(true, false)
	local function resetPreviewViewAndSnapshot()
		spinning = false
		resetAnimToken += 1
		local myTok = resetAnimToken
		local startYaw = yaw
		local startPitch = pitch
		local targetYaw = 0
		local targetPitch = 0.06
		if not shell:RefreshRigModel(true, true) and (not previewModel or not previewModel.Parent) then
			setRigModel(buildFallbackRig(), nil, true)
		end
		if type(self.OnEspPreviewShown) == "function" then
			pcall(self.OnEspPreviewShown)
		elseif shell.RefreshEspOverlay then
			shell:RefreshEspOverlay()
		end
		local deltaYaw = ((targetYaw - startYaw + math.pi) % (2 * math.pi)) - math.pi
		local deltaPitch = targetPitch - startPitch
		if not shell.IsOpen or (math.abs(deltaYaw) < 0.002 and math.abs(deltaPitch) < 0.002) then
			yaw = targetYaw
			pitch = targetPitch
			updatePreviewCam()
			return
		end
		task.spawn(function()
			local t0 = os.clock()
			local dur = 0.22
			while resetAnimToken == myTok and viewport and viewport.Parent do
				local u = math.clamp((os.clock() - t0) / dur, 0, 1)
				local ease = 1 - (1 - u) * (1 - u)
				yaw = startYaw + deltaYaw * ease
				pitch = startPitch + deltaPitch * ease
				updatePreviewCam()
				if u >= 1 then
					break
				end
				RunService.RenderStepped:Wait()
			end
			if resetAnimToken == myTok then
				yaw = targetYaw
				pitch = targetPitch
				updatePreviewCam()
			end
		end)
	end
	shell.ResetPreview = resetPreviewViewAndSnapshot
	resetBtn.MouseEnter:Connect(function()
		resetHovering = true
		syncResetVisual(false, false)
	end)
	resetBtn.MouseLeave:Connect(function()
		resetHovering = false
		syncResetVisual(false, false)
	end)
	resetBtn.MouseButton1Down:Connect(function()
		syncResetVisual(true, true)
	end)
	resetBtn.MouseButton1Up:Connect(function()
		syncResetVisual(true, false)
	end)
	resetBtn.MouseButton1Click:Connect(function()
		syncResetVisual(true, true)
		task.delay(0.14, function()
			if resetInner and resetInner.Parent then
				syncResetVisual(false, false)
			end
		end)
		resetPreviewViewAndSnapshot()
	end)

	for i = 1, 15 do
		local sOut = self:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 16,
		}, overlay)
		local sFill = self:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 17,
		}, overlay)
		skelLines[i] = { Out = sOut, Fill = sFill }
	end
	viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateSkeletonProjection)
	task.defer(updateSkeletonProjection)

	local boxFrame = self:Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(76, 126),
		BackgroundTransparency = 1,
		ZIndex = 17,
	}, overlay)
	local boxOutline = self:Create("UIStroke", {
		Thickness = 2,
		Color = Color3.new(0, 0, 0),
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, boxFrame)
	local boxInnerFrame = self:Create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 18,
	}, boxFrame)
	local boxStroke = self:Create("UIStroke", {
		Thickness = 1,
		Color = self.EspPreviewState.BoxColor,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, boxInnerFrame)
	local boxFillFrame = self:Create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 16,
	}, boxInnerFrame)
	local boxFillGrad = self:Create("UIGradient", {
		Rotation = -90,
	}, boxFillFrame)

	local hpOuter = self:Create("Frame", {
		Position = UDim2.fromOffset(-7, -1),
		Size = UDim2.new(0, 4, 1, 2),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		ZIndex = 17,
	}, boxFrame)
	local hpFill = self:Create("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 1, 1, -1),
		Size = UDim2.new(1, -2, self.EspPreviewState.HealthPercent, -2),
		BackgroundColor3 = self.EspPreviewState.HealthBarColor,
		BorderSizePixel = 0,
		ZIndex = 18,
	}, hpOuter)
	local hpGrad = self:Create("UIGradient", {
		Rotation = -90,
		Enabled = false,
	}, hpFill)
	local hpTextLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(0, -12, 1 - self.EspPreviewState.HealthPercent, 0),
		Size = UDim2.fromOffset(38, 14),
		BackgroundTransparency = 1,
		Text = tostring(math.floor(self.EspPreviewState.HealthPercent * 100 + 0.5)),
		TextColor3 = self.EspPreviewState.HealthTextColor,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextStrokeTransparency = 0.25,
		TextStrokeColor3 = Color3.new(0, 0, 0),
		Visible = self.EspPreviewState.HealthText == true,
		ZIndex = 18,
	}, boxFrame)
	self:RegisterFontTarget(hpTextLbl)

	shell._HpOuter = hpOuter
	shell._HpFill = hpFill
	shell._HpGrad = hpGrad
	shell._HpTextLbl = hpTextLbl
	shell._BoxFillGrad = boxFillGrad
	shell._LiveHpPct = self.EspPreviewState.HealthPercent or 0.88
	shell._LastHpInt = -1
	shell._LastGradStep = 0
	shell._LastTextGradStep = 0

	local nameLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 0, -3),
		Size = UDim2.fromOffset(180, 14),
		BackgroundTransparency = 1,
		Text = self.EspPreviewState.PlayerName,
		TextSize = 12,
		TextStrokeTransparency = 0.25,
		TextStrokeColor3 = Color3.new(0, 0, 0),
		ZIndex = 18,
	}, boxFrame)
	self:RegisterFontTarget(nameLbl)

	local bountyLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.new(1, 5, 0, -1),
		Size = UDim2.fromOffset(72, 12),
		BackgroundTransparency = 1,
		Text = self.EspPreviewState.BountyText,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextSize = 12,
		TextStrokeTransparency = 0.25,
		TextStrokeColor3 = Color3.new(0, 0, 0),
		Visible = false,
		ZIndex = 18,
	}, boxFrame)
	self:RegisterFontTarget(bountyLbl)

	local flagsLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.new(1, 5, 0, 11),
		Size = UDim2.fromOffset(72, 12),
		BackgroundTransparency = 1,
		Text = self.EspPreviewState.FlagsText,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextSize = 12,
		TextStrokeTransparency = 0.25,
		TextStrokeColor3 = Color3.new(0, 0, 0),
		Visible = false,
		ZIndex = 18,
	}, boxFrame)
	self:RegisterFontTarget(flagsLbl)

	local toolLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 1, 2),
		Size = UDim2.fromOffset(160, 13),
		BackgroundTransparency = 1,
		Text = self.EspPreviewState.WeaponName,
		TextSize = 12,
		TextStrokeTransparency = 0.25,
		TextStrokeColor3 = Color3.new(0, 0, 0),
		ZIndex = 18,
	}, boxFrame)
	self:RegisterFontTarget(toolLbl)

	local distLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 1, 14),
		Size = UDim2.fromOffset(160, 13),
		BackgroundTransparency = 1,
		Text = self.EspPreviewState.DistanceText,
		TextSize = 12,
		TextStrokeTransparency = 0.25,
		TextStrokeColor3 = Color3.new(0, 0, 0),
		ZIndex = 18,
	}, boxFrame)
	self:RegisterFontTarget(distLbl)

	local function makeTextGrad(lbl)
		return self:Create("UIGradient", {
			Rotation = 0,
			Enabled = false,
		}, lbl)
	end
	shell._TextGrads = {
		{ Label = hpTextLbl, Grad = makeTextGrad(hpTextLbl), Fallback = function(s) return s.HealthTextColor or Color3.new(1, 1, 1) end },
		{ Label = nameLbl, Grad = makeTextGrad(nameLbl), Fallback = function(s) return s.NameColor end },
		{ Label = bountyLbl, Grad = makeTextGrad(bountyLbl), Fallback = function(s) return s.BountyColor or Color3.new(1, 1, 1) end },
		{ Label = flagsLbl, Grad = makeTextGrad(flagsLbl), Fallback = function(s) return s.FlagsColor or Color3.fromRGB(0, 255, 0) end },
		{ Label = toolLbl, Grad = makeTextGrad(toolLbl), Fallback = function(s) return s.ToolColor end },
		{ Label = distLbl, Grad = makeTextGrad(distLbl), Fallback = function(s) return s.DistanceColor end },
	}

	function shell:RefreshEspOverlay()
		local st = Library.EspPreviewState
		boxFrame.Visible = true
		Library:SetFadeBase(self, boxStroke, "Transparency", st.Box and 0 or 1)
		Library:SetFadeBase(self, boxOutline, "Transparency", st.Box and 0 or 1)
		boxStroke.Color = st.BoxColor

		local showFill = (st.Box and st.BoxFill) == true
		boxFillFrame.Visible = showFill
		if showFill then
			local c1 = st.BoxFillColor1 or Color3.new(1, 1, 1)
			local c2 = st.BoxFillColor2 or c1
			local t1 = math.clamp(st.BoxFillTrans1 ~= nil and st.BoxFillTrans1 or 0.5, 0, 1)
			local t2 = math.clamp(st.BoxFillTrans2 ~= nil and st.BoxFillTrans2 or 1.0, 0, 1)
			boxFillGrad.Color = ColorSequence.new(c1, c2)
			boxFillGrad.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, t1),
				NumberSequenceKeypoint.new(1, t2),
			})
			if not st.BoxFillSpin then
				boxFillGrad.Rotation = -90
			end
		end

		local thick = math.clamp(math.floor(st.HealthBarThickness or 2), 1, 10)
		local hOff = math.clamp(math.floor(st.HealthBarOffset or 5), 1, 20)
		hpOuter.Position = UDim2.fromOffset(-(hOff + thick + 1), -1)
		hpOuter.Size = UDim2.new(0, thick + 2, 1, 2)
		hpOuter.Visible = st.HealthBar

		local pct = math.clamp(self._LiveHpPct or st.HealthPercent or 0.88, 0.05, 1)
		local highC = st.HealthBarColor or Color3.fromRGB(95, 225, 115)
		local midC = st.HealthBarMidColor or Color3.fromRGB(255, 255, 0)
		local lowC = st.HealthBarLowColor or Color3.fromRGB(255, 55, 55)
		if st.HealthGradient then
			hpGrad.Enabled = true
			hpFill.BackgroundColor3 = Color3.new(1, 1, 1)
			if not st.HealthGradientAnim then
				hpGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, lowC),
					ColorSequenceKeypoint.new(0.5, midC),
					ColorSequenceKeypoint.new(1, highC),
				})
			end
		else
			hpGrad.Enabled = false
			hpFill.BackgroundColor3 = (pct < 0.5) and lowC:Lerp(midC, pct * 2) or midC:Lerp(highC, (pct - 0.5) * 2)
		end
		hpFill.Size = UDim2.new(1, -2, pct, -2)

		local ts = math.clamp(math.floor(st.TextSize or 12), 8, 20)
		local txtX = st.HealthBar and -(hOff + thick + 5) or -4
		hpTextLbl.TextSize = ts
		hpTextLbl.Visible = st.HealthText == true
		hpTextLbl.TextColor3 = st.HealthTextColor or Color3.new(1, 1, 1)
		hpTextLbl.Position = UDim2.new(0, txtX, 1 - pct, 0)
		nameLbl.TextSize = ts
		nameLbl.Visible = st.Name
		nameLbl.Text = st.PlayerName
		nameLbl.TextColor3 = st.NameColor

		bountyLbl.TextSize = ts
		bountyLbl.Visible = st.Bounty == true
		bountyLbl.Text = st.BountyText or "$2,500"
		bountyLbl.TextColor3 = st.BountyColor or Color3.new(1, 1, 1)

		flagsLbl.TextSize = ts
		flagsLbl.Visible = st.Flags == true
		flagsLbl.Text = st.FlagsText or "visible"
		flagsLbl.TextColor3 = st.FlagsColor or Color3.fromRGB(0, 255, 0)
		flagsLbl.Position = UDim2.new(1, 5, 0, st.Bounty and (ts + 1) or -1)

		toolLbl.TextSize = ts
		toolLbl.Visible = st.Tool
		toolLbl.Text = st.WeaponName
		toolLbl.TextColor3 = st.ToolColor
		toolLbl.Position = UDim2.new(0.5, 0, 1, 2)

		distLbl.TextSize = ts
		distLbl.Visible = st.Distance
		distLbl.Text = st.DistanceText
		distLbl.TextColor3 = st.DistanceColor
		distLbl.Position = UDim2.new(0.5, 0, 1, st.Tool and (ts + 3) or 2)

		local tgOn = st.TextGradient == true
		local tgC1 = st.TextGradColor1 or Color3.fromRGB(255, 255, 255)
		local tgC2 = st.TextGradColor2 or Color3.fromHex("8b93a4")
		local tgC3 = st.TextGradColor3 or Color3.fromRGB(255, 255, 255)
		local tgSeq = tgOn and ColorSequence.new({
			ColorSequenceKeypoint.new(0, tgC1),
			ColorSequenceKeypoint.new(0.5, tgC2),
			ColorSequenceKeypoint.new(1, tgC3),
		}) or nil
		for _, item in ipairs(shell._TextGrads) do
			local fName = st.FontName
			if (not fName or fName == "proggyclean") then
				if ProggyCleanFont then
					item.Label.FontFace = ProggyCleanFont
				else
					item.Label.Font = Enum.Font.Code
				end
			elseif fName == "ui" then
				item.Label.Font = Enum.Font.Gotham
			elseif fName == "system" then
				item.Label.Font = Enum.Font.SourceSansBold
			elseif fName == "plex" then
				item.Label.Font = Enum.Font.Code
			elseif fName == "monospace" then
				item.Label.Font = Enum.Font.RobotoMono
			elseif fName == "arcade" then
				item.Label.Font = Enum.Font.Arcade
			end
			if tgOn then
				item.Grad.Enabled = true
				if not st.TextGradRot then
					item.Grad.Color = tgSeq
				end
				item.Label.TextColor3 = Color3.new(1, 1, 1)
			else
				item.Grad.Enabled = false
				item.Label.TextColor3 = item.Fallback(st)
			end
		end

		if st.Chams then
			local cType = string.lower(tostring(st.ChamsType or "adornment"))
			local isAdorn = (cType:find("adornment", 1, true) ~= nil) or (cType:find("obfsc", 1, true) ~= nil) or (cType == "glow")
			local isWire = (cType == "wireframe")
			local cCol = st.ChamsColor or Color3.fromRGB(130, 141, 157)
			local cTr = math.clamp(st.ChamsTransparency ~= nil and st.ChamsTransparency or 0.45, 0, 0.96)
			local oCol = st.ChamsOutlineColor or Color3.new(1, 1, 1)
			local oTr = math.clamp(st.ChamsOutlineTransparency ~= nil and st.ChamsOutlineTransparency or 0, 0, 0.96)
			if isAdorn or isWire then
				if not adornBuilt then
					ensureAdornParts()
				end
				viewport.ImageColor3 = Color3.new(1, 1, 1)
				local wasAdornVisible = adornFolder and adornFolder.Parent == worldModel
				if adornFolder then
					adornFolder.Parent = worldModel
				end
				if not wasAdornVisible and stepLivePose then
					stepLivePose(true)
				end
				local inlTr = isWire and 1 or math.clamp(cTr * 0.85, 0.16, 0.85)
				for _, inl in ipairs(adornInlines) do
					inl.Color = cCol
					inl.Transparency = inlTr
				end
				local edgeTr = isWire and math.clamp(oTr, 0, 0.5) or ((st.ChamsGlowEnabled ~= false) and math.clamp(oTr * 0.6, 0, 0.65) or math.clamp(oTr, 0.15, 0.78))
				for _, ep in ipairs(adornEdges) do
					ep.Color = oCol
					ep.Transparency = edgeTr
				end
			else
				if adornFolder then
					adornFolder.Parent = nil
				end
				viewport.ImageColor3 = Color3.new(1, 1, 1):Lerp(cCol, 1 - math.clamp(cTr, 0, 0.9))
			end
		else
			if adornFolder then
				adornFolder.Parent = nil
			end
			viewport.ImageColor3 = Color3.new(1, 1, 1)
		end

		Library:SyncContainerFades(self, overlay)
		if self._Animating then
			self._FadeDirty = true
		end

		updateSkeletonProjection()
	end

	function shell:SyncPositionToMain(mainBasePos)
		local mSize = Library.MainWindow and Library.MainWindow.Size or Vector2.new(638, 632)
		self._BasePos = Vector2.new(mainBasePos.X + mSize.X + 8, mainBasePos.Y)
		if not self._Animating then
			self.Frame.Position = UDim2.fromOffset(self._BasePos.X, self._BasePos.Y)
		end
	end

	shell:RefreshEspOverlay()
	self.EspPreviewWindow = shell
	return shell
end

function Library:RefreshEspPreviewModel()
	self._EspModelDirty = true
	if self.EspPreviewWindow and self.EspPreviewWindow.RefreshRigModel then
		return self.EspPreviewWindow:RefreshRigModel(false)
	end
	return false
end

function Library:SetEspPreviewTitle(title)
	if not self.EspPreviewWindow then
		self.EspPreviewState.PreviewTitle = tostring(title or "player")
		return
	end
	if self.EspPreviewWindow.SetPreviewTitle then
		self.EspPreviewWindow:SetPreviewTitle(title)
	end
end

function Library:PrewarmEspPreviewMode(modeKey, sourceModel)
	if not self.EspPreviewWindow then
		return false
	end
	if self.EspPreviewWindow.PrewarmMode then
		return self.EspPreviewWindow:PrewarmMode(modeKey, sourceModel)
	end
	return false
end

function Library:SetEspPreviewMode(modeKey, sourceModel, title, smooth)
	self.EspPreviewState.PreviewMode = tostring(modeKey or "player")
	if title then
		self.EspPreviewState.PreviewTitle = tostring(title)
	end
	if not self.EspPreviewWindow then
		return false
	end
	if self.EspPreviewWindow.SetPreviewMode then
		return self.EspPreviewWindow:SetPreviewMode(modeKey, sourceModel, title, smooth)
	end
	return false
end

function Library:UpdateEspPreview(patch)
	if type(patch) == "table" then
		for k, v in pairs(patch) do
			self.EspPreviewState[k] = v
		end
	end
	if self.EspPreviewWindow then
		self.EspPreviewWindow:RefreshEspOverlay()
	end
end

function Library:SetEspPreviewVisible(state)
	if not self.EspPreviewWindow then
		self:CreateEspPreview()
	end
	if state and self.MainWindow then
		self.EspPreviewWindow:SyncPositionToMain(self.MainWindow._BasePos)
	end
	self.EspPreviewWindow:SetVisible(state)
	if state and self._EspModelDirty and self.EspPreviewWindow.RefreshRigModel then
		self.EspPreviewWindow:RefreshRigModel(true)
	end
	if state then
		task.defer(function()
			local win = self.EspPreviewWindow
			if win and win.IsOpen then
				if type(self.OnEspPreviewShown) == "function" then
					pcall(self.OnEspPreviewShown)
				end
				win:RefreshEspOverlay()
			end
		end)
	end
end

function Library:_PreparePreviewClone(sourceModel)
	if typeof(sourceModel) ~= "Instance" or not sourceModel:IsA("Model") then
		return nil, 8, 0
	end
	local savedArch = {}
	local function setArch(inst)
		savedArch[inst] = inst.Archivable
		inst.Archivable = true
		for _, ch in ipairs(inst:GetChildren()) do
			setArch(ch)
		end
	end
	pcall(setArch, sourceModel)
	local okClone, clone = pcall(sourceModel.Clone, sourceModel)
	for inst, prev in pairs(savedArch) do
		pcall(function() inst.Archivable = prev end)
	end
	if not okClone or not clone then
		return nil, 8, 0
	end
	local rootPart = clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("Torso") or clone:FindFirstChild("UpperTorso") or clone:FindFirstChild("Body") or clone.PrimaryPart
	local joints = {}
	for _, desc in ipairs(clone:GetDescendants()) do
		if desc:IsA("Humanoid") then
			desc.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
			desc.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
		elseif desc:IsA("JointInstance") then
			if desc.Part0 and desc.Part1 then
				local xf = desc:IsA("Motor6D") and desc.Transform or CFrame.identity
				table.insert(joints, { desc.Part0, desc.Part1, desc.C0 * xf * desc.C1:Inverse(), true })
			end
			desc:Destroy()
		elseif desc:IsA("WeldConstraint") then
			if desc.Part0 and desc.Part1 then
				table.insert(joints, { desc.Part0, desc.Part1, desc.Part0.CFrame:ToObjectSpace(desc.Part1.CFrame), false })
			end
			desc:Destroy()
		elseif desc:IsA("Script") or desc:IsA("LocalScript") or desc:IsA("ModuleScript")
			or desc:IsA("Sound") or desc:IsA("ParticleEmitter") or desc:IsA("Trail")
			or desc:IsA("Beam") or desc:IsA("BillboardGui") or desc:IsA("SurfaceGui")
			or desc:IsA("Highlight") or desc:IsA("ForceField") or desc:IsA("Animator") then
			desc:Destroy()
		end
	end
	if not rootPart then
		for _, desc in ipairs(clone:GetDescendants()) do
			if desc:IsA("BasePart") then
				rootPart = desc
				break
			end
		end
	end
	if rootPart and #joints > 0 then
		local placed = { [rootPart] = true }
		local progressed = true
		while progressed do
			progressed = false
			for _, j in ipairs(joints) do
				local p0, p1, offset, isMotor = j[1], j[2], j[3], j[4]
				if placed[p0] and not placed[p1] then
					if isMotor or (p1.Position - p0.Position).Magnitude > 40 then
						p1.CFrame = p0.CFrame * offset
					end
					placed[p1] = true
					progressed = true
				elseif placed[p1] and not placed[p0] then
					if isMotor or (p0.Position - p1.Position).Magnitude > 40 then
						p0.CFrame = p1.CFrame * offset:Inverse()
					end
					placed[p0] = true
					progressed = true
				end
			end
		end
	end
	local minX, minY, minZ = math.huge, math.huge, math.huge
	local maxX, maxY, maxZ = -math.huge, -math.huge, -math.huge
	local fallbackMin, fallbackMax
	local visCount = 0
	local parts = {}
	local anchorPart = clone:FindFirstChild("HumanoidRootPart") or clone.PrimaryPart or clone:FindFirstChild("Torso") or clone:FindFirstChild("UpperTorso")
	local anchorPos = (anchorPart and anchorPart:IsA("BasePart")) and anchorPart.Position or nil
	for _, desc in ipairs(clone:GetDescendants()) do
		if desc:IsA("BasePart") then
			desc.Anchored = true
			desc.CanCollide = false
			desc.CanTouch = false
			desc.CanQuery = false
			desc.CastShadow = false
			desc.LocalTransparencyModifier = 0
			parts[#parts + 1] = desc
			local ln = string.lower(desc.Name)
			local isUtil = (desc.Name == "HumanoidRootPart") or (string.find(ln, "hitbox", 1, true) ~= nil) or (string.find(ln, "collider", 1, true) ~= nil) or (string.find(ln, "kickbox", 1, true) ~= nil)
			local pSz = desc.Size
			local isOutlier = (pSz.X > 18 or pSz.Y > 18 or pSz.Z > 18) or (anchorPos ~= nil and (desc.Position - anchorPos).Magnitude > 14)
			if not isUtil and not isOutlier then
				local cf = desc.CFrame
				local px, py, pz, r00, r01, r02, r10, r11, r12, r20, r21, r22 = cf:GetComponents()
				local sz = desc.Size * 0.5
				local ex = math.abs(r00) * sz.X + math.abs(r01) * sz.Y + math.abs(r02) * sz.Z
				local ey = math.abs(r10) * sz.X + math.abs(r11) * sz.Y + math.abs(r12) * sz.Z
				local ez = math.abs(r20) * sz.X + math.abs(r21) * sz.Y + math.abs(r22) * sz.Z
				if desc.Transparency < 0.98 then
					visCount += 1
					if px - ex < minX then minX = px - ex end
					if py - ey < minY then minY = py - ey end
					if pz - ez < minZ then minZ = pz - ez end
					if px + ex > maxX then maxX = px + ex end
					if py + ey > maxY then maxY = py + ey end
					if pz + ez > maxZ then maxZ = pz + ez end
				elseif not fallbackMin then
					fallbackMin = Vector3.new(px - ex, py - ey, pz - ez)
					fallbackMax = Vector3.new(px + ex, py + ey, pz + ez)
				else
					fallbackMin = Vector3.new(math.min(fallbackMin.X, px - ex), math.min(fallbackMin.Y, py - ey), math.min(fallbackMin.Z, pz - ez))
					fallbackMax = Vector3.new(math.max(fallbackMax.X, px + ex), math.max(fallbackMax.Y, py + ey), math.max(fallbackMax.Z, pz + ez))
				end
			end
		end
	end
	if visCount == 0 then
		if fallbackMin then
			minX, minY, minZ = fallbackMin.X, fallbackMin.Y, fallbackMin.Z
			maxX, maxY, maxZ = fallbackMax.X, fallbackMax.Y, fallbackMax.Z
		else
			clone:Destroy()
			return nil, 8, 0
		end
	end
	local center = Vector3.new((minX + maxX) * 0.5, (minY + maxY) * 0.5, (minZ + maxZ) * 0.5)
	for i = 1, #parts do
		local p = parts[i]
		p.CFrame = p.CFrame - center
	end
	local ex, ey, ez = maxX - minX, maxY - minY, maxZ - minZ
	local halfDiag = math.sqrt(ex * ex + ey * ey + ez * ez) * 0.5
	local aspectBoost = (ey / math.max(1, math.max(ex, ez)) > 0.45) and 1.44 or 1.28
	local boundR = math.max(halfDiag, 1.25)
	local dist = (boundR / math.tan(math.rad(42) * 0.5)) * aspectBoost
	return clone, dist, visCount
end

function Library:MountPreviewModel(worldModel, cam, sourceModel)
	if not worldModel or not cam then
		return nil, 8
	end
	for _, ch in ipairs(worldModel:GetChildren()) do
		ch:Destroy()
	end
	local clone, dist = self:_PreparePreviewClone(sourceModel)
	if not clone then
		return nil, 8
	end
	clone.Parent = worldModel
	local pitch, yaw = 0.24, 0.65
	local cosP = math.cos(pitch)
	local dir = Vector3.new(math.sin(yaw) * cosP, math.sin(pitch), math.cos(yaw) * cosP)
	cam.CFrame = CFrame.lookAt(dir * dist, Vector3.zero)
	return clone, dist
end

function Library:_NotifyMetrics(title, desc, minW, extraW, minH)
	local ts = self.ThemeSettings.TextSize
	local maxTextW = 210
	local hasDesc = desc ~= nil and desc ~= ""
	local descBounds = hasDesc and self:MeasureText(desc, ts, maxTextW) or Vector2.new(0, 0)
	local titleBounds = self:MeasureText(title, ts, maxTextW)
	local tw, dh = math.ceil(descBounds.X), math.ceil(descBounds.Y)
	if hasDesc and tw >= maxTextW - 1 then
		-- wrapped: shrink to the widest actual line instead of the full wrap width
		local lo, hi = 40, maxTextW
		while hi - lo > 1 do
			local mid = math.floor((lo + hi) / 2)
			if self:MeasureText(desc, ts, mid).Y <= dh then
				hi = mid
			else
				lo = mid
			end
		end
		tw = hi
	end
	local padRight = extraW or 0
	local maxTotalW = 250 + padRight
	local width = math.clamp(math.max(tw + 16 + padRight, math.ceil(titleBounds.X) + 34 + padRight), math.max(110, minW or 0), maxTotalW)
	local height = math.max(hasDesc and (dh + 27) or 23, minH or 0)
	return width, height
end

function Library:RepositionNotifications()
	local vp = self:GetViewportSize()
	local side = string.lower(self.ThemeSettings.NotifySide or "bottom")
	local groups = { bottom = {}, right = {}, left = {} }
	for _, n in ipairs(self.Notifications) do
		if n.Active then
			local key = string.lower(n.Side or side)
			if not groups[key] then
				key = "bottom"
			end
			table.insert(groups[key], n)
		end
	end

	local function gapFor(count)
		if count >= 5 then
			return 2
		elseif count >= 2 then
			return 3
		end
		return 4
	end

	local yBottom = vp.Y - 14
	local gapB = gapFor(#groups.bottom)
	for i = #groups.bottom, 1, -1 do
		local n = groups.bottom[i]
		yBottom -= n.Height
		local targetPos = UDim2.fromOffset(math.floor((vp.X - n.Width) * 0.5), yBottom)
		n:MoveTo(targetPos)
		yBottom -= gapB
	end

	local yRight = math.max(12, GuiInset + 8)
	local gapR = gapFor(#groups.right)
	for _, n in ipairs(groups.right) do
		local targetPos = UDim2.fromOffset(vp.X - n.Width - 12, yRight)
		n:MoveTo(targetPos)
		yRight += n.Height + gapR
	end

	local yLeft = math.max(12, GuiInset + 8)
	local gapL = gapFor(#groups.left)
	for _, n in ipairs(groups.left) do
		local targetPos = UDim2.fromOffset(12, yLeft)
		n:MoveTo(targetPos)
		yLeft += n.Height + gapL
	end
end

function Library:Notify(arg1, arg2, arg3)
	self:InitRoot()
	local opts = {}
	if type(arg1) == "table" then
		opts = arg1
	else
		opts.Description = tostring(arg1 or "")
		opts.Duration = tonumber(arg2)
		opts.Title = arg3
	end

	local title = opts.Title or self.Name
	local desc = opts.Description or opts.Text or ""
	local duration = opts.Duration or self.ThemeSettings.NotifyDuration or 4
	local side = string.lower(opts.Side or self.ThemeSettings.NotifySide or "bottom")
	if side ~= "bottom" and side ~= "right" and side ~= "left" then
		side = "bottom"
	end

	local modelClone, modelDist
	if opts.Model then
		modelClone, modelDist = self:_PreparePreviewClone(opts.Model)
	end
	local vpSize = modelClone and 44 or 0
	local vpReserve = modelClone and (vpSize + 8) or 0
	local width, height = self:_NotifyMetrics(title, desc, modelClone and 200 or nil, vpReserve, modelClone and (vpSize + 12) or nil)

	local vp = self:GetViewportSize()
	local startPos
	if side == "right" then
		startPos = UDim2.fromOffset(vp.X + 42, math.max(16, GuiInset + 10))
	elseif side == "left" then
		startPos = UDim2.fromOffset(-width - 42, math.max(16, GuiInset + 10))
	else
		startPos = UDim2.fromOffset(math.floor((vp.X - width) * 0.5), vp.Y + 32)
	end

	local outer, inner, fill = self:CreateBox(self.NotifyLayer, {
		Name = "Notification",
		Position = startPos,
		Size = UDim2.fromOffset(width, height),
		TopKey = "container top",
		BottomKey = "container bottom",
		ZIndex = 72,
		ClipsDescendants = false,
	})

	local glowImg = self:Create("ImageLabel", {
		Image = "rbxassetid://18245826428",
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(10, 10, 60, 60),
		ImageTransparency = 0.78,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 24, 1, 24),
		Position = UDim2.new(0, -12, 0, -12),
		ZIndex = 71,
	}, outer)
	self:RegisterTheme(glowImg, "ImageColor3", "accent")

	local topAccent = self:Create("Frame", {
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 74,
	}, fill)
	local topAccentGrad = self:Create("UIGradient", { Rotation = 0 }, topAccent)
	self:RegisterGradient(topAccentGrad, "accent", function(t)
		return t["inner border"]:Lerp(t["accent"], 0.45)
	end)

	local _, iconMain, iconShadow = self:CreateLogoGlyph(fill, {
		Name = "NotifLogo",
		Position = UDim2.fromOffset(5, 3),
		Size = 13,
		TextSize = 12,
		Letter = "C",
		ZIndex = 73,
	})

	local titleLbl = self:Create("TextLabel", {
		Position = UDim2.fromOffset(21, 3),
		Size = UDim2.new(1, -(27 + vpReserve), 0, 13),
		BackgroundTransparency = 1,
		Text = title,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextSize = self.ThemeSettings.TextSize,
		ZIndex = 73,
	}, fill)
	self:RegisterTheme(titleLbl, "TextColor3", "accent")
	self:RegisterFontTarget(titleLbl)

	local lineBg = self:Create("Frame", {
		Position = UDim2.fromOffset(6, 18),
		Size = UDim2.new(1, -(12 + vpReserve), 0, 2),
		BorderSizePixel = 0,
		ZIndex = 73,
	}, fill)
	self:RegisterTheme(lineBg, "BackgroundColor3", "inner border")

	local lineFill = self:Create("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 74,
	}, lineBg)
	local progGrad = self:Create("UIGradient", { Rotation = 0 }, lineFill)
	self:RegisterGradient(progGrad, "accent", function(t)
		return t["accent"]:Lerp(t["shine"], 0.4)
	end)

	local bodyLbl = self:Create("TextLabel", {
		Position = UDim2.fromOffset(8, 23),
		Size = UDim2.new(1, -(16 + vpReserve), 1, -26),
		BackgroundTransparency = 1,
		Text = desc,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextSize = self.ThemeSettings.TextSize,
		ZIndex = 73,
	}, fill)
	self:RegisterTheme(bodyLbl, "TextColor3", "active text")
	self:RegisterFontTarget(bodyLbl)

	local vpOuter, vpInner, vpFill, vpTopLine, vpFrame, spinCam
	if modelClone then
		vpOuter, vpInner, vpFill = self:CreateBox(fill, {
			Name = "NotifModelWell",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -5, 0.5, 1),
			Size = UDim2.fromOffset(vpSize, vpSize),
			TopKey = "child top",
			BottomKey = "child bottom",
			ZIndex = 73,
		})
		vpTopLine = self:Create("Frame", {
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			ZIndex = 75,
		}, vpFill)
		local vpTopGrad = self:Create("UIGradient", { Rotation = 0 }, vpTopLine)
		self:RegisterGradient(vpTopGrad, "accent", function(t)
			return t["inner border"]:Lerp(t["accent"], 0.35)
		end)
		vpFrame = self:Create("ViewportFrame", {
			Name = "NotifViewport",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Ambient = Color3.fromRGB(222, 226, 234),
			LightColor = Color3.fromRGB(255, 255, 255),
			LightDirection = Vector3.new(-0.35, -0.75, -0.55),
			ZIndex = 74,
		}, vpFill)
		local wm = self:Create("WorldModel", {}, vpFrame)
		spinCam = self:Create("Camera", { FieldOfView = 42 }, vpFrame)
		vpFrame.CurrentCamera = spinCam
		modelClone.Parent = wm
		local cosP = math.cos(0.24)
		spinCam.CFrame = CFrame.lookAt(Vector3.new(math.sin(0.65) * cosP, math.sin(0.24), math.cos(0.65) * cosP) * modelDist, Vector3.zero)
	end

	local closeBtn = self:Create("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 75,
	}, fill)

	local notif = {
		Active = true,
		Side = side,
		Width = width,
		Height = height,
		Outer = outer,
		TitleLabel = titleLbl,
		BodyLabel = bodyLbl,
		LineFill = lineFill,
		_Duration = duration,
		_ExpireAt = os.clock() + duration,
		_ManualProgress = false,
		_ProgressTween = nil,
		_TargetPos = startPos,
		_VpReserve = vpReserve,
		_VpMinH = modelClone and (vpSize + 12) or nil,
		_SpinCam = spinCam,
		_SpinDist = modelDist,
		_SpinYaw = 0.65,
		_SpinPitch = 0.24,
	}

	local function ParseNotifPercent(str)
		if type(str) ~= "string" then
			return nil
		end
		local raw = string.match(str, "([%d%.]+)%%")
		if not raw then
			return nil
		end
		local num = tonumber(raw)
		if num then
			return math.clamp(num / 100, 0, 1)
		end
		return nil
	end

	function notif:SetProgress(pct)
		local v = tonumber(pct)
		if not v then
			return
		end
		if v > 1 then
			v = v / 100
		end
		v = math.clamp(v, 0, 1)
		self._ManualProgress = true
		if self._ProgressTween then
			pcall(function()
				self._ProgressTween:Cancel()
			end)
			self._ProgressTween = nil
		end
		if self.LineFill and self.LineFill.Parent then
			self.LineFill.Size = UDim2.fromScale(v, 1)
		end
	end

	function notif:Extend(extraSeconds)
		self._ExpireAt = os.clock() + (tonumber(extraSeconds) or self._Duration or 4)
	end

	function notif:ChangeDescription(newDesc)
		if not self.Active then
			return
		end
		newDesc = tostring(newDesc or "")
		if self.BodyLabel and self.BodyLabel.Parent then
			self.BodyLabel.Text = newDesc
		end
		local pct = ParseNotifPercent(newDesc)
		if pct ~= nil then
			self:SetProgress(pct)
			if pct >= 0.999 then
				self._ExpireAt = math.min(self._ExpireAt or (os.clock() + 0.85), os.clock() + 0.85)
			elseif (self._ExpireAt or 0) < os.clock() + 2 then
				self._ExpireAt = os.clock() + math.max(3, self._Duration or 4)
			end
		end
		local nw, nh = Library:_NotifyMetrics(self.TitleLabel and self.TitleLabel.Text or title, newDesc, self.Width, self._VpReserve, self._VpMinH)
		if nw ~= self.Width or math.abs(nh - self.Height) > 2 then
			self.Width = nw
			self.Height = nh
			if self.Outer and self.Outer.Parent then
				self.Outer.Size = UDim2.fromOffset(nw, nh)
			end
			Library:RepositionNotifications()
		end
	end

	function notif:ChangeText(newDesc)
		self:ChangeDescription(newDesc)
	end

	function notif:UpdateDescription(newDesc)
		self:ChangeDescription(newDesc)
	end

	function notif:SetDescription(newDesc)
		self:ChangeDescription(newDesc)
	end

	function notif:ChangeTitle(newTitle)
		if self.TitleLabel and self.TitleLabel.Parent then
			self.TitleLabel.Text = tostring(newTitle or "")
		end
	end

	local fadeTargets = {
		{ Obj = outer, Prop = "BackgroundTransparency", Base = 0 },
		{ Obj = inner, Prop = "BackgroundTransparency", Base = 0 },
		{ Obj = fill, Prop = "BackgroundTransparency", Base = 0 },
		{ Obj = glowImg, Prop = "ImageTransparency", Base = 0.78 },
		{ Obj = topAccent, Prop = "BackgroundTransparency", Base = 0 },
		{ Obj = iconMain, Prop = "TextTransparency", Base = 0 },
		{ Obj = iconShadow, Prop = "TextTransparency", Base = 0.45 },
		{ Obj = titleLbl, Prop = "TextTransparency", Base = 0 },
		{ Obj = lineBg, Prop = "BackgroundTransparency", Base = 0 },
		{ Obj = lineFill, Prop = "BackgroundTransparency", Base = 0 },
		{ Obj = bodyLbl, Prop = "TextTransparency", Base = 0 },
	}
	if vpOuter then
		table.insert(fadeTargets, { Obj = vpOuter, Prop = "BackgroundTransparency", Base = 0 })
		table.insert(fadeTargets, { Obj = vpInner, Prop = "BackgroundTransparency", Base = 0 })
		table.insert(fadeTargets, { Obj = vpFill, Prop = "BackgroundTransparency", Base = 0 })
		if vpTopLine then
			table.insert(fadeTargets, { Obj = vpTopLine, Prop = "BackgroundTransparency", Base = 0 })
		end
		table.insert(fadeTargets, { Obj = vpFrame, Prop = "ImageTransparency", Base = 0 })
	end

	closeBtn.MouseButton1Click:Connect(function()
		notif:Dismiss()
	end)

	local function applyNotifAlpha(a)
		for _, item in ipairs(fadeTargets) do
			if item.Obj and item.Obj.Parent then
				item.Obj[item.Prop] = math.clamp(1 - (1 - item.Base) * a, 0, 1)
			end
		end
	end

	applyNotifAlpha(0)

	function notif:MoveTo(pos)
		self._TargetPos = pos
		Library:Tween(self.Outer, TweenInfo.new(0.20, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
			Position = pos,
		})
	end

	function notif:Dismiss()
		if not self.Active then
			return
		end
		self.Active = false
		local exitPos
		local curVp = Library:GetViewportSize()
		if side == "right" then
			exitPos = UDim2.fromOffset(curVp.X + 42, self._TargetPos.Y.Offset)
		elseif side == "left" then
			exitPos = UDim2.fromOffset(-width - 42, self._TargetPos.Y.Offset)
		else
			exitPos = UDim2.fromOffset(self._TargetPos.X.Offset, curVp.Y + 32)
		end
		Library:Tween(outer, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Position = exitPos,
		})
		self._FadeMode = "out"
		self._FadeStart = os.clock()
		self._ApplyAlpha = applyNotifAlpha
		if not table.find(Library._NotifFades, self) then
			table.insert(Library._NotifFades, self)
		end
	end

	table.insert(self.Notifications, notif)
	self:RepositionNotifications()

	notif._FadeMode = "in"
	notif._FadeStart = os.clock()
	notif._ApplyAlpha = applyNotifAlpha
	table.insert(self._NotifFades, notif)

	local initPct = (not modelClone and opts.AutoProgress ~= true) and ParseNotifPercent(desc) or nil
	if initPct ~= nil then
		notif._ManualProgress = true
		lineFill.Size = UDim2.fromScale(initPct, 1)
	else
		notif._ProgressTween = self:Tween(lineFill, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
			Size = UDim2.fromScale(0, 1),
		})
	end

	task.spawn(function()
		while notif.Active and os.clock() < notif._ExpireAt do
			task.wait(0.25)
		end
		if notif.Active then
			notif:Dismiss()
		end
	end)

	return notif
end

function Library:UpdateNotification(notifObj, newDesc, newTitle, pct)
	local target = notifObj
	if not target and #self.Notifications > 0 then
		target = self.Notifications[#self.Notifications]
	end
	if not target then
		return nil
	end
	if newTitle ~= nil and target.ChangeTitle then
		target:ChangeTitle(newTitle)
	end
	if newDesc ~= nil and target.ChangeDescription then
		target:ChangeDescription(newDesc)
	end
	if pct ~= nil and target.SetProgress then
		target:SetProgress(pct)
	end
	return target
end

function Library:SetDeckVisible(state)
	self.ThemeSettings.DeckVisible = not not state
	if self.DeckGui then
		self.DeckGui.Enabled = self.ThemeSettings.DeckVisible
	end
	if self.Toggles and self.Toggles.WatermarkToggle and self.Toggles.WatermarkToggle.Value ~= self.ThemeSettings.DeckVisible then
		self.Toggles.WatermarkToggle:Set(self.ThemeSettings.DeckVisible, true)
	end
end

function Library:CreateDeck()
	if self.DeckFrame then
		return self.DeckFrame
	end

	local deckGui = self:Create("ScreenGui", {
		Name = "ColumbaDeckGui",
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 9999,
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		Enabled = self.ThemeSettings.DeckVisible,
	})
	ParentGuiSafe(deckGui)
	self.DeckGui = deckGui

	local topY = GuiInset > 0 and math.max(14, math.floor(GuiInset * 0.55)) or 10
	local outer = self:Create("Frame", {
		Name = "LibraryDeck",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, topY),
		Size = UDim2.fromOffset(0, 30),
		AutomaticSize = Enum.AutomaticSize.X,
		BorderSizePixel = 0,
		ZIndex = 1,
	}, deckGui)
	self:RegisterTheme(outer, "BackgroundColor3", "outer border")
	self:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 1),
		PaddingRight = UDim.new(0, 1),
		PaddingTop = UDim.new(0, 1),
		PaddingBottom = UDim.new(0, 1),
	}, outer)
	self.DeckFrame = outer

	local inner = self:Create("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BorderSizePixel = 0,
		ZIndex = 2,
	}, outer)
	self:RegisterTheme(inner, "BackgroundColor3", "inner border")
	self:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 1),
		PaddingRight = UDim.new(0, 1),
		PaddingTop = UDim.new(0, 1),
		PaddingBottom = UDim.new(0, 1),
	}, inner)

	local fill = self:Create("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 3,
	}, inner)
	local fillGrad = self:Create("UIGradient", { Rotation = 90 }, fill)
	self:RegisterGradient(fillGrad, "container top", "container bottom")

	local topLine = self:Create("Frame", {
		Position = UDim2.fromOffset(0, -1),
		Size = UDim2.new(1, 0, 0, 2),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 6,
	}, inner)
	local topGrad = self:Create("UIGradient", { Rotation = 0, Offset = Vector2.new(-1.5, 0) }, topLine)
	local function updateDeckShine()
		local acc = self.Theme["accent"]
		local shn = self.Theme["shine"]
		local mid = acc:Lerp(shn, 0.72)
		if self.ThemeSettings.AccentShine then
			local w = topLine.AbsoluteSize.X > 0 and topLine.AbsoluteSize.X or 480
			local halfW = math.clamp(42 / math.max(60, w), 0.04, 0.22)
			local innerW = halfW * 0.22
			topGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, acc),
				ColorSequenceKeypoint.new(0.5 - halfW, acc),
				ColorSequenceKeypoint.new(0.5 - innerW, mid),
				ColorSequenceKeypoint.new(0.5, shn),
				ColorSequenceKeypoint.new(0.5 + innerW, mid),
				ColorSequenceKeypoint.new(0.5 + halfW, acc),
				ColorSequenceKeypoint.new(1, acc),
			})
		else
			topGrad.Color = ColorSequence.new(acc, acc)
		end
	end
	updateDeckShine()
	topLine:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateDeckShine)
	table.insert(self.AccentLines, { Bar = topLine, Gradient = topGrad, Update = updateDeckShine })

	self:Create("UIPadding", {
		PaddingLeft = UDim.new(0, 7),
		PaddingRight = UDim.new(0, 7),
	}, fill)
	self:Create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, fill)

	local deckButtonBoxes = {}

	local deckHatAsset = self:ResolveSantaHatAsset()
	local deckHat = self:Create("ImageLabel", {
		Name = "DeckSantaHat",
		Position = UDim2.fromOffset(-10, -10),
		Size = UDim2.fromOffset(26, 19),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = deckHatAsset or "",
		ImageColor3 = Color3.new(1, 1, 1),
		ImageTransparency = 0,
		ScaleType = Enum.ScaleType.Fit,
		Active = false,
		Visible = (self.ThemeSettings.SantaHat == true) and (deckHatAsset ~= nil),
		ZIndex = 12,
	}, inner)
	self._DeckSantaHat = deckHat
	if self.ThemeSettings.SantaHat == true and deckHatAsset then
		self:RefreshSantaHatVisual(deckHat, nil)
	end

	self:CreateLogoGlyph(fill, {
		Name = "LogoSlot",
		Width = 20,
		Height = 20,
		TextSize = 18,
		Letter = "C",
		LayoutOrder = 1,
		ZIndex = 4,
	})

	local titleStr = self.Name
	self:CreateWavyTitle(fill, {
		Name = "DeckWaveTitle",
		Text = titleStr,
		TextSize = 12,
		LayoutOrder = 2,
		ZIndex = 4,
		IsVisible = function()
			return outer and outer.Parent and deckGui.Enabled
		end,
	})

	local function makeSlash(order)
		local s = self:Create("TextLabel", {
			Size = UDim2.fromOffset(8, 18),
			BackgroundTransparency = 1,
			Text = "\\",
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			LayoutOrder = order,
			ZIndex = 4,
		}, fill)
		self:RegisterTheme(s, "TextColor3", "separator")
		self:RegisterFontTarget(s)
		return s
	end

	makeSlash(3)

	local dateLbl = self:Create("TextLabel", {
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Text = os.date("%m/%d/%Y"),
		TextSize = 12,
		TextYAlignment = Enum.TextYAlignment.Center,
		LayoutOrder = 4,
		ZIndex = 4,
	}, fill)
	self:RegisterTheme(dateLbl, "TextColor3", "active text")
	self:RegisterFontTarget(dateLbl)

	makeSlash(5)

	local timeLbl = self:Create("TextLabel", {
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Text = os.date("%H:%M:%S"),
		TextSize = 12,
		TextYAlignment = Enum.TextYAlignment.Center,
		LayoutOrder = 6,
		ZIndex = 4,
	}, fill)
	self:RegisterTheme(timeLbl, "TextColor3", "active text")
	self:RegisterFontTarget(timeLbl)

	makeSlash(7)

	local deckButtons = {}
	local buttonDefs = {
		{ Id = "main", Label = "main" },
	}
	if not self._HideEspPreview then
		table.insert(buttonDefs, { Id = "esp preview", Label = "esp preview" })
	end
	table.insert(buttonDefs, { Id = "theme", Label = "theme" })
	table.insert(buttonDefs, { Id = "config", Label = "config" })
	if not self._HidePlayers then
		table.insert(buttonDefs, { Id = "players", Label = "players" })
	end
	if not self._HideModList then
		table.insert(buttonDefs, { Id = "mod list", Label = "mod list" })
	end
	if not self._HideCloud then
		table.insert(buttonDefs, { Id = "cloud", Label = "cloud" })
	end

	for idx, def in ipairs(buttonDefs) do
		local txtSize = self:MeasureText(def.Label, 12)
		local bW = math.max(36, math.ceil(txtSize.X) + 14)
		local bOuter, bInner, bFill, bGrad = self:CreateBox(fill, {
			Name = "DeckBtn_" .. def.Id,
			Size = UDim2.fromOffset(bW, 20),
			TopKey = "tab top",
			BottomKey = "tab bottom",
			LayoutOrder = 10 + idx,
			ZIndex = 4,
		})
		local bLbl = self:Create("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = def.Label,
			TextSize = 12,
			ZIndex = 5,
		}, bFill)
		self:RegisterFontTarget(bLbl)

		local bBtn = self:Create("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 6,
		}, bOuter)

		table.insert(deckButtonBoxes, bOuter)

		local entry = {
			Id = def.Id,
			Active = false,
			Hovering = false,
			Inner = bInner,
			Label = bLbl,
			Gradient = bGrad,
		}

		local function syncBtnStyle()
			local act = entry.Active
			local hov = entry.Hovering
			local targetBorder = act and Library.Theme["accent"] or (hov and Library.Theme["inner border"]:Lerp(Library.Theme["accent"], 0.4) or Library.Theme["inner border"])
			local targetText = act and Library.Theme["accent"] or (hov and Library.Theme["hover text"] or Library.Theme["body text"])
			local tTop = act and Library.Theme["active tab top"] or Library.Theme["tab top"]
			local tBot = act and Library.Theme["active tab bottom"] or Library.Theme["tab bottom"]
			Library:Tween(bInner, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = targetBorder,
			})
			Library:Tween(bLbl, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				TextColor3 = targetText,
			})
			bGrad.Color = ColorSequence.new(tTop, tBot)
		end

		entry.Sync = syncBtnStyle
		syncBtnStyle()

		table.insert(self.ThemeRegistry, {
			Object = bInner,
			Property = "BackgroundColor3",
			Key = function(t)
				return entry.Active and t["accent"] or t["inner border"]
			end,
		})
		table.insert(self.ThemeRegistry, {
			Object = bLbl,
			Property = "TextColor3",
			Key = function(t)
				return entry.Active and t["accent"] or t["body text"]
			end,
		})
		table.insert(self.GradientRegistry, {
			Gradient = bGrad,
			TopKey = function(t)
				return entry.Active and t["active tab top"] or t["tab top"]
			end,
			BottomKey = function(t)
				return entry.Active and t["active tab bottom"] or t["tab bottom"]
			end,
		})

		bBtn.MouseEnter:Connect(function()
			entry.Hovering = true
			syncBtnStyle()
		end)
		bBtn.MouseLeave:Connect(function()
			entry.Hovering = false
			syncBtnStyle()
		end)
		bBtn.MouseButton1Click:Connect(function()
			if def.Id == "main" and self.MainWindow then
				self.MainWindow:Toggle()
			elseif def.Id == "esp preview" then
				if not self.EspPreviewWindow then
					self:CreateEspPreview()
				end
				local want = not self.EspPreviewWindow.IsOpen
				self._EspPinned = want
				self:SetEspPreviewVisible(want)
			elseif def.Id == "theme" then
				if not self.ThemeWindow then
					self:CreateThemeWindow()
				end
				self.ThemeWindow:Toggle()
			elseif def.Id == "config" then
				if not self.ConfigWindow then
					self:CreateConfigWindow()
				end
				self.ConfigWindow:Toggle()
			elseif def.Id == "players" then
				if not self.PlayersWindow then
					self:CreatePlayersWindow()
				end
				self.PlayersWindow:Toggle()
			elseif def.Id == "mod list" then
				if not self.ModListWindow then
					self:CreateModListWindow()
				end
				self.ModListWindow:Toggle()
			elseif def.Id == "cloud" then
				if not self.CloudWindow then
					self:CreateCloudWindow()
				end
				self.CloudWindow:Toggle()
			end
		end)

		deckButtons[def.Id] = entry
	end

	function self.DeckSyncState(id, isActive)
		local entry = deckButtons[id]
		if entry then
			entry.Active = not not isActive
			entry.Sync()
		end
	end

	local dynamicDeckButtons = {}
	self._DeckDynamicPending = self._DeckDynamicPending or {}

	local function createDynamicDeckButton(id, opts)
		opts = opts or {}
		local labelStr = opts.Label or tostring(id)
		local txtSize = self:MeasureText(labelStr, 12)
		local bW = math.max(52, math.ceil(txtSize.X) + 22)

		local slot = self:Create("Frame", {
			Name = "DeckDynSlot_" .. tostring(id),
			Size = UDim2.fromOffset(0, 20),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Visible = false,
			LayoutOrder = opts.LayoutOrder or 20,
			ZIndex = 4,
		}, fill)

		local bOuter, bInner, bFill, bGrad = self:CreateBox(slot, {
			Name = "DeckBtn_" .. tostring(id),
			Position = UDim2.fromOffset(0, 7),
			Size = UDim2.fromOffset(bW, 20),
			TopKey = "tab top",
			BottomKey = "tab bottom",
			ZIndex = 4,
		})

		local dot = self:Create("Frame", {
			Name = "StatusDot",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 6, 0.5, 0),
			Size = UDim2.fromOffset(4, 4),
			BackgroundColor3 = self.Theme["accent"],
			BorderSizePixel = 0,
			ZIndex = 6,
		}, bFill)
		self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
		self:RegisterTheme(dot, "BackgroundColor3", "accent")

		local bLbl = self:Create("TextLabel", {
			Position = UDim2.fromOffset(14, 0),
			Size = UDim2.new(1, -18, 1, 0),
			BackgroundTransparency = 1,
			Text = labelStr,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = 12,
			ZIndex = 5,
		}, bFill)
		self:RegisterFontTarget(bLbl)

		local introBar = self:Create("Frame", {
			Name = "IntroSweep",
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.new(0, 0, 0, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 6,
		}, bFill)
		self:RegisterTheme(introBar, "BackgroundColor3", "accent")

		local bBtn = self:Create("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 7,
		}, bOuter)

		table.insert(deckButtonBoxes, bOuter)

		local entry = {
			Id = id,
			Active = false,
			Hovering = false,
			Shown = false,
			AnimEpoch = 0,
			Width = bW,
			Slot = slot,
			Outer = bOuter,
			Inner = bInner,
			Fill = bFill,
			Dot = dot,
			Label = bLbl,
			IntroBar = introBar,
			Gradient = bGrad,
			OnClick = opts.OnClick,
		}

		local function syncBtnStyle()
			local act = entry.Active
			local hov = entry.Hovering
			local targetBorder = act and Library.Theme["accent"] or (hov and Library.Theme["inner border"]:Lerp(Library.Theme["accent"], 0.4) or Library.Theme["inner border"])
			local targetText = act and Library.Theme["accent"] or (hov and Library.Theme["hover text"] or Library.Theme["body text"])
			local tTop = act and Library.Theme["active tab top"] or Library.Theme["tab top"]
			local tBot = act and Library.Theme["active tab bottom"] or Library.Theme["tab bottom"]
			Library:Tween(bInner, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundColor3 = targetBorder,
			})
			Library:Tween(bLbl, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				TextColor3 = targetText,
			})
			bGrad.Color = ColorSequence.new(tTop, tBot)
		end

		entry.Sync = syncBtnStyle
		syncBtnStyle()

		table.insert(self.ThemeRegistry, {
			Object = bInner,
			Property = "BackgroundColor3",
			Key = function(t)
				return entry.Active and t["accent"] or t["inner border"]
			end,
		})
		table.insert(self.ThemeRegistry, {
			Object = bLbl,
			Property = "TextColor3",
			Key = function(t)
				return entry.Active and t["accent"] or t["body text"]
			end,
		})
		table.insert(self.GradientRegistry, {
			Gradient = bGrad,
			TopKey = function(t)
				return entry.Active and t["active tab top"] or t["tab top"]
			end,
			BottomKey = function(t)
				return entry.Active and t["active tab bottom"] or t["tab bottom"]
			end,
		})

		bBtn.MouseEnter:Connect(function()
			entry.Hovering = true
			syncBtnStyle()
		end)
		bBtn.MouseLeave:Connect(function()
			entry.Hovering = false
			syncBtnStyle()
		end)
		bBtn.MouseButton1Click:Connect(function()
			if entry.OnClick then
				entry.OnClick()
			elseif id == "legendary" then
				if not self.LegendaryFinderWindow then
					self:CreateLegendaryFinderWindow()
				end
				if self.LegendaryFinderWindow then
					self.LegendaryFinderWindow:Toggle()
				end
			end
		end)

		deckButtons[id] = entry
		dynamicDeckButtons[id] = entry
		return entry
	end

	function self.SetDeckDynamicButton(id, visible, opts)
		local want = not not visible
		local entry = dynamicDeckButtons[id]
		if not entry then
			if not want then
				return
			end
			entry = createDynamicDeckButton(id, opts)
		elseif opts and opts.OnClick then
			entry.OnClick = opts.OnClick
		end
		if entry.Shown == want then
			return
		end
		entry.Shown = want
		entry.AnimEpoch += 1
		local ep = entry.AnimEpoch
		if want then
			entry.Slot.Visible = true
			entry.Slot.Size = UDim2.fromOffset(0, 20)
			entry.Outer.Position = UDim2.fromOffset(0, 7)
			entry.Outer.BackgroundTransparency = 1
			entry.Inner.BackgroundTransparency = 1
			entry.Fill.BackgroundTransparency = 1
			entry.Dot.BackgroundTransparency = 1
			entry.Label.TextTransparency = 1
			entry.Inner.BackgroundColor3 = self.Theme["accent"]
			entry.IntroBar.Size = UDim2.new(0, 0, 0, 1)
			entry.IntroBar.BackgroundTransparency = 0.05

			self:Tween(entry.Slot, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Size = UDim2.fromOffset(entry.Width, 20),
			})
			local fadeIn = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
			self:Tween(entry.Outer, fadeIn, { Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 0 })
			self:Tween(entry.Inner, fadeIn, { BackgroundTransparency = 0 })
			self:Tween(entry.Fill, fadeIn, { BackgroundTransparency = 0 })
			self:Tween(entry.Dot, fadeIn, { BackgroundTransparency = 0 })
			self:Tween(entry.Label, fadeIn, { TextTransparency = 0 })
			local sweep = self:Tween(entry.IntroBar, TweenInfo.new(0.30, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
				Size = UDim2.new(1, 0, 0, 1),
			})
			sweep.Completed:Connect(function()
				if entry.AnimEpoch ~= ep or not entry.Shown then
					return
				end
				self:Tween(entry.IntroBar, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					BackgroundTransparency = 1,
				})
				entry.Sync()
			end)
		else
			local fadeOut = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			self:Tween(entry.Outer, fadeOut, { Position = UDim2.fromOffset(0, 5), BackgroundTransparency = 1 })
			self:Tween(entry.Inner, fadeOut, { BackgroundTransparency = 1 })
			self:Tween(entry.Fill, fadeOut, { BackgroundTransparency = 1 })
			self:Tween(entry.Dot, fadeOut, { BackgroundTransparency = 1 })
			self:Tween(entry.Label, fadeOut, { TextTransparency = 1 })
			local collapse = self:Tween(entry.Slot, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
				Size = UDim2.fromOffset(0, 20),
			})
			collapse.Completed:Connect(function()
				if entry.AnimEpoch == ep and not entry.Shown then
					entry.Slot.Visible = false
				end
			end)
		end
	end

	for pendId, pendData in pairs(self._DeckDynamicPending) do
		if pendData and pendData.Visible then
			self.SetDeckDynamicButton(pendId, true, pendData.Opts)
		end
	end
	table.clear(self._DeckDynamicPending)

	local statsSlash = makeSlash(50)
	statsSlash.Visible = false
	local telemetryLbl = self:Create("TextLabel", {
		Size = UDim2.fromOffset(0, 18),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Text = "",
		TextSize = 12,
		TextYAlignment = Enum.TextYAlignment.Center,
		Visible = false,
		LayoutOrder = 51,
		ZIndex = 4,
	}, fill)
	self:RegisterTheme(telemetryLbl, "TextColor3", "body text")
	self:RegisterFontTarget(telemetryLbl)
	self.DeckTelemetrySlash = statsSlash
	self.DeckTelemetryLabel = telemetryLbl
	telemetryLbl:GetPropertyChangedSignal("Text"):Connect(function()
		local hasTxt = telemetryLbl.Text ~= ""
		telemetryLbl.Visible = hasTxt
		statsSlash.Visible = hasTxt
	end)

	local dragging = false
	local dragStart, startPos

	local function isOverDeckButton(screenPt)
		local origin = deckGui.AbsolutePosition
		for _, bBox in ipairs(deckButtonBoxes) do
			if bBox and bBox.Parent and bBox.Visible and bBox.AbsoluteSize.X > 2 then
				local pVis = true
				if bBox.Parent:IsA("GuiObject") and not bBox.Parent.Visible then
					pVis = false
				end
				if pVis then
					local bp = bBox.AbsolutePosition - origin
					local bs = bBox.AbsoluteSize
					if screenPt.X >= bp.X and screenPt.X <= bp.X + bs.X and screenPt.Y >= bp.Y and screenPt.Y <= bp.Y + bs.Y then
						return true
					end
				end
			end
		end
		return false
	end

	self:AddConnection(fill.InputBegan, function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then
			local mPos = UserInputService:GetMouseLocation()
			if isOverDeckButton(mPos) then
				return
			end
			dragging = true
			dragStart = mPos
			if outer.AnchorPoint.X ~= 0 then
				local screenPos = outer.AbsolutePosition - deckGui.AbsolutePosition
				local px = math.floor(screenPos.X)
				local py = math.floor(screenPos.Y)
				outer.AnchorPoint = Vector2.new(0, 0)
				outer.Position = UDim2.fromOffset(px, py)
				startPos = Vector2.new(px, py)
			else
				startPos = Vector2.new(outer.Position.X.Offset, outer.Position.Y.Offset)
			end
			self:BeginDrag(function()
				if dragging then
					local delta = UserInputService:GetMouseLocation() - dragStart
					outer.Position = UDim2.fromOffset(math.floor(startPos.X + delta.X), math.floor(startPos.Y + delta.Y))
				end
			end, function()
				dragging = false
			end)
		end
	end)

	local lastSec = ""
	task.spawn(function()
		while not self.Unloaded and outer and outer.Parent and deckGui and deckGui.Parent do
			if not deckGui.Enabled then
				deckGui:GetPropertyChangedSignal("Enabled"):Wait()
			else
				local sec = os.date("%H:%M:%S")
				if sec ~= lastSec then
					lastSec = sec
					timeLbl.Text = sec
					dateLbl.Text = os.date("%m/%d/%Y")
				end
				task.wait(0.25)
			end
		end
	end)

	if self.MainWindow then
		self.DeckSyncState("main", self.MainWindow.IsOpen)
	end

	return outer
end

function Library:ParseThemeTable(tbl)
	if type(tbl) ~= "table" then
		return nil
	end
	local parsed = {}
	local function parseCol(val)
		if typeof(val) == "Color3" then
			return val
		elseif type(val) == "string" then
			local ok, c = pcall(Color3.fromHex, val:gsub("#", ""))
			if ok and c then
				return c
			end
		end
		return nil
	end
	for _, key in ipairs(self.ColorKeys) do
		local c = parseCol(tbl[key])
		if c then
			parsed[key] = c
		end
	end
	if not next(parsed) then
		local acc = parseCol(tbl.AccentColor)
		local fontC = parseCol(tbl.FontColor)
		local mainC = parseCol(tbl.MainColor)
		local bgC = parseCol(tbl.BackgroundColor)
		local outC = parseCol(tbl.OutlineColor)
		if acc or fontC or mainC or bgC or outC then
			local def = self.Presets["columba (default)"]
			parsed["accent"] = acc or def["accent"]
			parsed["active text"] = fontC or def["active text"]
			parsed["body text"] = (fontC and bgC) and fontC:Lerp(bgC, 0.42) or def["body text"]
			parsed["hover text"] = (fontC and bgC) and fontC:Lerp(bgC, 0.16) or def["hover text"]
			parsed["separator"] = outC or def["separator"]
			parsed["outer border"] = def["outer border"]
			parsed["inner border"] = outC or def["inner border"]
			parsed["container top"] = mainC or def["container top"]
			parsed["container bottom"] = bgC or def["container bottom"]
			parsed["child top"] = (mainC and bgC) and mainC:Lerp(bgC, 0.35) or def["child top"]
			parsed["child bottom"] = bgC or def["child bottom"]
			parsed["tab top"] = mainC or def["tab top"]
			parsed["tab bottom"] = bgC or def["tab bottom"]
			parsed["active tab top"] = (mainC and acc) and mainC:Lerp(acc, 0.14) or def["active tab top"]
			parsed["active tab bottom"] = mainC or def["active tab bottom"]
			parsed["shine"] = def["shine"]
		end
	end
	if next(parsed) then
		for _, key in ipairs(self.ColorKeys) do
			if not parsed[key] then
				parsed[key] = self.Presets["columba (default)"][key]
			end
		end
		return parsed
	end
	return nil
end

function Library:LoadSavedThemes()
	local themesDir = self.Folder .. "/themes"
	FsMakeDir(themesDir)
	for _, fname in ipairs(FsList(themesDir)) do
		local tName = fname:match("^(.+)%.json$")
		if tName and tName ~= "" then
			local raw = FsRead(themesDir .. "/" .. fname)
			if raw then
				local ok, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
				if ok and type(decoded) == "table" then
					local parsed = self:ParseThemeTable(decoded.colors or decoded.Colors or decoded)
					if parsed then
						self.Presets[tName] = parsed
						self:ReadThemeGradient(tName, decoded)
						self:ReadThemeExtras(tName, decoded)
						if not table.find(self.PresetOrder, tName) then
							table.insert(self.PresetOrder, tName)
						end
					end
				end
			end
		end
	end
end

function Library:GetThemeList()
	local out = {}
	for _, fname in ipairs(FsList(self.Folder .. "/themes")) do
		local nm = fname:match("^(.+)%.json$")
		if nm and nm ~= "" then
			table.insert(out, nm)
		end
	end
	table.sort(out)
	return out
end

function Library:GetDefaultThemeName()
	local raw = FsRead(self.Folder .. "/themes/default.txt")
	if raw and raw ~= "" then
		local t = raw:gsub("^%s+", ""):gsub("%s+$", "")
		if t ~= "" then
			return t
		end
	end
	return "none"
end

function Library:SetDefaultTheme(name)
	FsMakeDir(self.Folder .. "/themes")
	FsWrite(self.Folder .. "/themes/default.txt", tostring(name or ""))
	return true
end

function Library:SaveTheme(name)
	name = tostring(name or ""):gsub("[%s/\\]+", "_")
	if name == "" then
		self:Notify({ Title = self.Name, Description = "enter a theme name", Duration = 2.5 })
		return nil
	end
	FsMakeDir(self.Folder .. "/themes")
	local S = self.ThemeSettings
	local data = {}
	for _, key in ipairs(self.ColorKeys) do
		data[key] = self.Theme[key]:ToHex()
	end
	data["title start"] = S.TitleGradColorA:ToHex()
	data["title end"] = S.TitleGradColorB:ToHex()
	data.font = self:GetFontName()
	data.snow = S.SnowEffect == true
	data.santaHat = S.SantaHat == true
	data.titleGradient = {
		enabled = S.TitleGradient == true,
		style = S.TitleGradStyle or "flow",
		speed = S.TitleGradSpeed or 1,
		spread = S.TitleGradSpread or 1,
		strength = S.TitleGradStrength or 1,
	}
	data.background = {
		enabled = S.BgEnabled ~= false,
		source = tostring(S.BgSource or ""),
		opacity = S.BgOpacity ~= nil and S.BgOpacity or 1,
		fit = S.BgFit or "cover",
		zoom = S.BgZoom or 1,
		offx = S.BgOffX or 0,
		offy = S.BgOffY or 0,
		rot = S.BgRotation or 0,
		tint = (S.BgTint or Color3.new(1, 1, 1)):ToHex(),
		darken = S.BgDarken ~= nil and S.BgDarken or 0.1,
		panel = S.BgPanelOpacity ~= nil and S.BgPanelOpacity or 0.3,
		control = S.BgControlOpacity ~= nil and S.BgControlOpacity or 0.65,
	}
	self:ReadThemeGradient(name, data)
	self:ReadThemeExtras(name, data)
	FsWrite(self.Folder .. "/themes/" .. name .. ".json", HttpService:JSONEncode(data))
	self.Presets[name] = {}
	for _, key in ipairs(self.ColorKeys) do
		self.Presets[name][key] = self.Theme[key]
	end
	if not table.find(self.PresetOrder, name) then
		table.insert(self.PresetOrder, name)
	end
	self.ThemeSettings.CurrentPreset = name
	self:Notify({ Title = self.Name, Description = "saved theme: " .. name, Duration = 2.5 })
	return name
end

function Library:LoadTheme(name)
	name = tostring(name or ""):gsub("[%s/\\]+", "_")
	if name == "" then
		return false
	end
	local raw = FsRead(self.Folder .. "/themes/" .. name .. ".json")
	if raw then
		local ok, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
		if ok and type(decoded) == "table" then
			local parsed = self:ParseThemeTable(decoded.colors or decoded.Colors or decoded)
			if parsed then
				self.Presets[name] = parsed
				self:ReadThemeGradient(name, decoded)
				self:ReadThemeExtras(name, decoded)
				if not table.find(self.PresetOrder, name) then
					table.insert(self.PresetOrder, name)
				end
				self:SetPreset(name)
				self:Notify({ Title = self.Name, Description = "loaded theme: " .. name, Duration = 2.5 })
				return true
			end
		end
	end
	self:Notify({ Title = self.Name, Description = "theme not found: " .. name, Duration = 2.5 })
	return false
end

function Library:DeleteTheme(name)
	name = tostring(name or ""):gsub("[%s/\\]+", "_")
	if name == "" then
		return false
	end
	FsDelete(self.Folder .. "/themes/" .. name .. ".json")
	local idx = table.find(self.PresetOrder, name)
	if idx and name ~= "columba (default)" and name ~= "christmas" then
		table.remove(self.PresetOrder, idx)
		self.Presets[name] = nil
		self.PresetGradients[name] = nil
		if self.PresetExtras then
			self.PresetExtras[name] = nil
		end
	end
	if self:GetDefaultThemeName() == name then
		self:SetDefaultTheme("")
	end
	self:Notify({ Title = self.Name, Description = "deleted theme: " .. name, Duration = 2.5 })
	return true
end

function Library:LoadDefaultTheme()
	self:LoadSavedThemes()
	local defRaw = FsRead(self.Folder .. "/themes/default.txt")
	if defRaw and defRaw ~= "" then
		local tName = defRaw:gsub("^%s+", ""):gsub("%s+$", "")
		if tName ~= "" and self.Presets[tName] then
			self:SetPreset(tName)
		end
	end
end

function Library:FetchGitHubThemes(url)
	url = tostring(url or self.GitHubThemeRepo or "")
	if url == "" then
		self:Notify({ Title = self.Name, Description = "enter a github themes url", Duration = 2.5 })
		return 0
	end
	if url:find("github.com/") and url:find("/blob/") then
		url = url:gsub("https://github.com/", "https://raw.githubusercontent.com/"):gsub("/blob/", "/")
	end
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if not ok or type(body) ~= "string" or body == "" then
		self:Notify({ Title = self.Name, Description = "failed to fetch github themes", Duration = 3 })
		return 0
	end
	local jOk, decoded = pcall(HttpService.JSONDecode, HttpService, body)
	if not jOk or type(decoded) ~= "table" then
		self:Notify({ Title = self.Name, Description = "invalid theme json format", Duration = 3 })
		return 0
	end

	local added = 0
	local single = self:ParseThemeTable(decoded)
	if single then
		local tName = tostring(decoded.name or decoded.Name or url:match("([^/]+)%.json$") or "github theme")
		self.Presets[tName] = single
		if not table.find(self.PresetOrder, tName) then
			table.insert(self.PresetOrder, tName)
		end
		self:SetPreset(tName)
		added = 1
	else
		for k, v in pairs(decoded) do
			if type(v) == "table" then
				local tName = type(k) == "string" and k or tostring(v.name or v.Name or ("theme_" .. tostring(k)))
				local colorsTbl = v.colors or v.Colors or v
				local p = self:ParseThemeTable(colorsTbl)
				if p then
					self.Presets[tName] = p
					if not table.find(self.PresetOrder, tName) then
						table.insert(self.PresetOrder, tName)
					end
					added += 1
				end
			end
		end
	end

	if self.RefreshThemePresetList then
		self.RefreshThemePresetList()
	end
	self:Notify({
		Title = self.Name,
		Description = added > 0 and ("loaded " .. tostring(added) .. " github theme(s)") or "no valid themes in json",
		Duration = 3,
	})
	return added
end

Library._BgDefaultB64 = table.concat({
	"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",
	"oDnjwZuyAb9jU3UEykZvcAzt+e4cmb59AZB//Z",
})

Library._B64Chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
function Library._Base64Decode(data)
	local B64Chars = Library._B64Chars
	data = data:gsub("[^%w%+/=]", "")
	local lookup = {}
	for i = 1, 64 do
		lookup[B64Chars:byte(i)] = i - 1
	end
	local out, n = {}, 0
	for i = 1, #data, 4 do
		local a, b, c, d = data:byte(i, i + 3)
		local va, vb = lookup[a], lookup[b]
		if not va or not vb then
			break
		end
		local vc, vd = c and lookup[c], d and lookup[d]
		local v = va * 262144 + vb * 4096 + (vc or 0) * 64 + (vd or 0)
		n += 1
		out[n] = string.char(math.floor(v / 65536) % 256)
		if vc then
			n += 1
			out[n] = string.char(math.floor(v / 256) % 256)
		end
		if vd then
			n += 1
			out[n] = string.char(v % 256)
		end
	end
	return table.concat(out)
end

Library._SantaHatB64 = table.concat({
	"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",
})

function Library:ResolveSantaHatAsset()
	if self._SantaHatAsset then
		return self._SantaHatAsset
	end
	local getAsset = getcustomasset or getsynasset
	if type(getAsset) ~= "function" or type(writefile) ~= "function" then
		return nil
	end
	local rootFolder = self.Folder or "columba.cc"
	local assetsDir = rootFolder .. "/assets"
	FsMakeDir(rootFolder)
	FsMakeDir(assetsDir)
	local path = assetsDir .. "/santa_hat_v2.png"
	local needWrite = not FsExists(path)
	if not needWrite then
		local existing = FsRead(path)
		if type(existing) ~= "string" or #existing ~= 4660 then
			needWrite = true
		end
	end
	if needWrite then
		local ok = pcall(writefile, path, Library._Base64Decode(Library._SantaHatB64))
		if not ok then
			return nil
		end
	end
	local ok, asset = pcall(getAsset, path)
	if ok and type(asset) == "string" and asset ~= "" then
		self._SantaHatAsset = asset
		if not self._SantaHatPreloaded then
			self._SantaHatPreloaded = true
			task.spawn(function()
				pcall(ContentProvider.PreloadAsync, ContentProvider, { asset })
			end)
		end
		return asset
	end
	return nil
end

function Library:ResolveBgAsset(src)
	src = tostring(src or "")
	src = src:gsub("^%s+", ""):gsub("%s+$", "")
	local getAsset = getcustomasset or getsynasset
	local low = string.lower(src)
	local folder = (self.Folder or "columba.cc") .. "/bg"
	if src == "" then
		return nil, nil
	end
	if src:match("^%d+$") then
		return "rbxassetid://" .. src
	end
	if low:find("^rbxassetid://") or low:find("^rbxthumb://") or low:find("^rbxasset://") or low:find("roblox%.com/asset") then
		return src
	end
	if type(getAsset) ~= "function" or type(writefile) ~= "function" then
		return nil, "executor has no getcustomasset/writefile"
	end
	FsMakeDir(self.Folder or "columba.cc")
	FsMakeDir(folder)
	if src == "" then
		return nil, nil
	end
	if low == "default" then
		local path = folder .. "/default.jpg"
		if not FsExists(path) then
			local ok = pcall(writefile, path, Library._Base64Decode(Library._BgDefaultB64))
			if not ok then
				return nil, "could not write default image"
			end
		end
		local ok, asset = pcall(getAsset, path)
		return ok and asset or nil, "could not load default image"
	end
	if low:find("^https?://") then
		local sum = 5381
		for i = 1, #src do
			sum = (sum * 33 + src:byte(i)) % 4294967296
		end
		local ext = low:match("%.(%a+)[%?#]") or low:match("%.(%a+)$") or "png"
		if ext ~= "png" and ext ~= "jpg" and ext ~= "jpeg" and ext ~= "webp" then
			ext = "png"
		end
		local path = folder .. "/u" .. tostring(sum) .. "." .. ext
		if not FsExists(path) then
			local ok, body = pcall(function()
				return game:HttpGet(src)
			end)
			if not ok or type(body) ~= "string" or #body < 32 then
				return nil, "download failed"
			end
			if not pcall(writefile, path, body) then
				return nil, "could not save image"
			end
		end
		local ok, asset = pcall(getAsset, path)
		return ok and asset or nil, "could not load image"
	end
	if FsExists(src) then
		local ok, asset = pcall(getAsset, src)
		return ok and asset or nil, "could not load file"
	end
	return nil, "unknown image source"
end

function Library:AttachBackground(shell, tabView)
	if not shell or not shell.Fill then
		return
	end
	self._BgTargets = self._BgTargets or {}
	local z = shell.Fill.ZIndex
	local holder = Instance.new("Frame")
	holder.Name = "BackgroundImage"
	holder.BackgroundTransparency = 1
	holder.BorderSizePixel = 0
	holder.Size = UDim2.fromScale(1, 1)
	holder.ClipsDescendants = true
	holder.ZIndex = z
	holder:SetAttribute("NoAutoFade", true)

	local img = Instance.new("ImageLabel")
	img.Name = "Image"
	img.AnchorPoint = Vector2.new(0.5, 0.5)
	img.BackgroundTransparency = 1
	img.BorderSizePixel = 0
	img.ScaleType = Enum.ScaleType.Crop
	img.ImageTransparency = 1 - (self.ThemeSettings.BgOpacity or 0.75)
	img.ZIndex = z
	img:SetAttribute("NoAutoFade", true)
	img.Parent = holder

	local dim = Instance.new("Frame")
	dim.Name = "Darken"
	dim.BackgroundColor3 = Color3.new(0, 0, 0)
	dim.BorderSizePixel = 0
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundTransparency = 1 - (self.ThemeSettings.BgDarken or 0)
	dim.ZIndex = z
	dim:SetAttribute("NoAutoFade", true)
	dim.Parent = holder

	holder.Parent = shell.Fill
	self:RegisterFade(shell, img, "bg")
	self:RegisterFade(shell, dim, "bg")

	local src = self.ThemeSettings.BgSource
	local cached = self._BgResolvedSrc == src and self._BgResolvedAsset or nil
	if cached then
		img.Image = cached
	end

	local target = {
		Shell = shell,
		Holder = holder,
		Image = img,
		Dim = dim,
		PagesFill = (tabView and tabView.PagesFill) or (shell and shell.WellFill),
		TabBar = tabView and tabView.TabBar,
	}
	table.insert(self._BgTargets, target)
	local function refreshLayout()
		if holder.Parent then
			self:LayoutBackground(target)
		end
	end
	holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(refreshLayout)
	holder:GetPropertyChangedSignal("Visible"):Connect(function()
		if holder.Visible then
			refreshLayout()
			task.defer(refreshLayout)
		end
	end)
	if shell.Frame then
		shell.Frame:GetPropertyChangedSignal("Visible"):Connect(function()
			if shell.Frame.Visible then
				refreshLayout()
				task.defer(refreshLayout)
			end
		end)
	end
	self:ApplyBackground(not cached, true)
	task.defer(function()
		if holder.Parent then
			self:ApplyBackground(false)
		end
	end)
end

function Library:LayoutBackground(t)
	local S = self.ThemeSettings
	local holder, img = t.Holder, t.Image
	if not holder or not holder.Parent or not img or not img.Parent then
		return
	end
	local aw, ah = holder.AbsoluteSize.X, holder.AbsoluteSize.Y
	if aw <= 0 or ah <= 0 then
		return
	end
	local rot = S.BgRotation or 0
	local th = math.rad(rot)
	local c, sn = math.abs(math.cos(th)), math.abs(math.sin(th))
	local ratio = ah / aw
	-- frame large enough that the rotated image still covers the whole window
	local fw = c + ratio * sn
	local fh = sn / ratio + c
	local zoom = math.max(0.2, S.BgZoom or 1)
	local fit = S.BgFit or "cover"
	if fit == "tile" then
		img.ScaleType = Enum.ScaleType.Tile
		local ts = math.max(16, math.floor(128 * zoom))
		img.TileSize = UDim2.fromOffset(ts, ts)
		img.Size = UDim2.fromScale(fw, fh)
	else
		if fit == "fit" then
			img.ScaleType = Enum.ScaleType.Fit
		elseif fit == "stretch" then
			img.ScaleType = Enum.ScaleType.Stretch
		else
			img.ScaleType = Enum.ScaleType.Crop
		end
		img.Size = UDim2.fromScale(fw * zoom, fh * zoom)
	end
	img.Position = UDim2.fromScale(0.5 + (S.BgOffX or 0) / 100, 0.5 + (S.BgOffY or 0) / 100)
	img.Rotation = rot
end

-- chain = { outermost frame, ..., content frame }. Each frame but the last is a solid
-- slab used as a 1px border; when see-through, a stroke on its child draws that line instead.
function Library:SetBoxSeeThrough(shell, content, depth, on)
	local child = content
	for _ = 1, depth do
		local border = child.Parent
		if not border then
			return
		end
		local stroke = child:FindFirstChild("SeeThroughStroke")
		if on and not stroke then
			stroke = Instance.new("UIStroke")
			stroke.Name = "SeeThroughStroke"
			stroke.Thickness = 1
			stroke.LineJoinMode = Enum.LineJoinMode.Miter
			stroke.Color = border.BackgroundColor3
			stroke.Transparency = 0
			local source = border
			source:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
				stroke.Color = source.BackgroundColor3
			end)
			stroke.Parent = child
			self:RegisterFade(shell, stroke, "bg")
		end
		if stroke then
			self:SetFadeBase(shell, stroke, "Transparency", on and 0 or 1)
			self:SetFadeBase(shell, border, "BackgroundTransparency", on and 1 or 0)
		end
		child = border
	end
end

function Library:ApplyBackground(reloadImage, silentLoad)
	local S = self.ThemeSettings
	local hasImage = tostring(S.BgSource or "") ~= ""
	local on = S.BgEnabled ~= false and hasImage
	local panelT = on and (1 - math.clamp(S.BgPanelOpacity or 0.3, 0, 1)) or 0
	local ctrlT = on and (1 - math.clamp(S.BgControlOpacity or 0.65, 0, 1)) or 0
	self._ControlTargetCache = self._ControlTargetCache or setmetatable({}, { __mode = "k" })
	local fills = self._ControlFills or {}
	for i = #fills, 1, -1 do
		local f = fills[i]
		if not f or not f.Parent then
			table.remove(fills, i)
		else
			local tgt = self._ControlTargetCache[f]
			if not tgt then
				for _, t in ipairs(self._BgTargets or {}) do
					if t.Shell and t.Shell.Fill and f:IsDescendantOf(t.Shell.Fill) then
						tgt = t
						break
					end
				end
				self._ControlTargetCache[f] = tgt or false
			end
			if tgt then
				self:SetFadeBase(tgt.Shell, f, "BackgroundTransparency", ctrlT)
				self:SetBoxSeeThrough(tgt.Shell, f, 2, ctrlT > 0)
			end
		end
	end
	for _, t in ipairs(self._BgTargets or {}) do
		if t.Holder and t.Holder.Parent then
			t.Holder.Visible = on
			self:SetFadeBase(t.Shell, t.Image, "ImageTransparency", 1 - math.clamp(S.BgOpacity or 0.75, 0, 1))
			self:SetFadeBase(t.Shell, t.Dim, "BackgroundTransparency", 1 - math.clamp(S.BgDarken or 0, 0, 1))
			t.Image.ImageColor3 = S.BgTint or Color3.new(1, 1, 1)
			if t.PagesFill and t.PagesFill.Parent then
				self:SetFadeBase(t.Shell, t.PagesFill, "BackgroundTransparency", panelT)
				self:SetBoxSeeThrough(t.Shell, t.PagesFill, 2, panelT > 0)
			end
			if t.TabBar and t.TabBar.Parent then
				self:SetFadeBase(t.Shell, t.TabBar, "BackgroundTransparency", panelT)
				self:SetBoxSeeThrough(t.Shell, t.TabBar, 3, panelT > 0)
			end
			self:LayoutBackground(t)
		end
	end
	if reloadImage and on then
		self:LoadBackgroundImage(silentLoad)
	end
end

function Library:LoadBackgroundImage(silent)
	local src = self.ThemeSettings.BgSource
	if src ~= self._BgResolvedSrc then
		self._BgResolvedSrc = nil
		self._BgResolvedAsset = nil
	end
	local token = (self._BgLoadToken or 0) + 1
	self._BgLoadToken = token
	task.spawn(function()
		local asset, err = self:ResolveBgAsset(src)
		if token ~= self._BgLoadToken then
			return
		end
		if not asset and not err then
			self._BgResolvedSrc = nil
			self._BgResolvedAsset = nil
			for _, t in ipairs(self._BgTargets or {}) do
				if t.Image and t.Image.Parent then
					t.Image.Image = ""
				end
			end
			return
		end
		if not asset then
			self._BgResolvedSrc = nil
			self._BgResolvedAsset = nil
			if not silent then
				self:Notify({ Title = self.Name, Description = "background: " .. tostring(err or "failed"), Duration = 3 })
			end
			return
		end
		self._BgResolvedSrc = src
		self._BgResolvedAsset = asset
		for _, t in ipairs(self._BgTargets or {}) do
			if t.Image and t.Image.Parent then
				t.Image.Image = asset
				self:LayoutBackground(t)
			end
		end
	end)
end

function Library:CreateThemeWindow()
	if self.ThemeWindow then
		return self.ThemeWindow
	end
	local vp = self:GetViewportSize()
	local shell = self:CreateWindowShell({
		Name = "ThemeManagerWindow",
		FitContent = true,
		Title = "theme",
		Size = Vector2.new(330, 480),
		Position = Vector2.new(math.max(16, math.floor(vp.X * 0.5 - 624)), math.max(58, GuiInset + 48)),
		DefaultOpen = false,
		Tabbed = true,
		Resizable = true,
		MinSize = Vector2.new(300, 320),
		ZIndex = 14,
		OnStateChanged = function(open)
			if self.DeckSyncState then
				self.DeckSyncState("theme", open)
			end
		end,
	})

	local tabView = self:CreateTabView(shell.Content, shell, { Columns = 1 })
	self:AttachBackground(shell, tabView)

	local colorsTab = tabView:AddTab("colors")
	local panelsTab = tabView:AddTab("panels")
	local effectsTab = tabView:AddTab("effects")
	local backdropTab = tabView:AddTab("backdrop")
	local themesTab = tabView:AddTab("themes")

	local colorsSec = colorsTab:Section({ Name = "colors" })
	colorsSec.Layout.Padding = UDim.new(0, 2)
	local colorPickers = {}
	for _, key in ipairs(self.ColorKeys) do
		local cp = colorsSec:ColorPicker({
			Name = key,
			Default = self.Theme[key],
			Callback = function(col)
				self:SetColor(key, col)
			end,
		})
		colorPickers[key] = cp
	end

	function self.SyncThemeColorPickers()
		for _, key in ipairs(self.ColorKeys) do
			if colorPickers[key] and self.Theme[key] then
				colorPickers[key]:Set(self.Theme[key], nil, true)
			end
		end
	end

	self:LoadSavedThemes()
	local themeList
	local presetDropdown = colorsSec:Dropdown({
		Name = "preset",
		Options = self.PresetOrder,
		Default = self.ThemeSettings.CurrentPreset,
		Callback = function(val)
			self:SetPreset(val)
		end,
	})

	function self.ResetDefaultTheme()
		presetDropdown:Set("christmas")
		self:SetPreset("christmas")
	end

	function self.RefreshThemePresetList()
		self:LoadSavedThemes()
		presetDropdown:Refresh(self.PresetOrder, true)
	end

	-- ---------- themes tab (same layout as the config dock) ----------
	local tsec = themesTab:Section({ Name = "Theme Configuration" })
	local defaultThemeLbl
	local function syncDefaultThemeLabel()
		if defaultThemeLbl then
			defaultThemeLbl:Set("default theme: " .. self:GetDefaultThemeName())
		end
	end
	local function listThemeNames()
		local out = self:GetThemeList()
		if #out == 0 then
			table.insert(out, "default")
		end
		return out
	end
	local function refreshThemeUi(selectName)
		self.RefreshThemePresetList()
		themeList:SetOptions(listThemeNames())
		if selectName then
			themeList:Set(selectName, true)
		end
		syncDefaultThemeLabel()
	end

	themeList = tsec:List({
		Name = "Themes",
		Options = listThemeNames(),
		Default = listThemeNames()[1] or "default",
		Height = 90,
	})
	local themeNameBox = tsec:Textbox({
		Name = "Theme Name",
		Placeholder = "name...",
		Callback = function()
		end,
	})

	tsec:Button({
		Name = "Save",
		Callback = function()
			local target = themeNameBox:Get()
			if target == "" then
				target = themeList:Get()
			end
			local saved = self:SaveTheme(target)
			if saved then
				refreshThemeUi(saved)
			end
		end,
	}):Button({
		Name = "Load",
		Callback = function()
			local target = themeList:Get()
			if target == "" then
				target = themeNameBox:Get()
			end
			if self:LoadTheme(target) then
				presetDropdown:Set(self.ThemeSettings.CurrentPreset, true)
			end
		end,
	})

	tsec:Button({
		Name = "Delete",
		Confirm = true,
		Callback = function()
			local target = themeList:Get()
			if self:DeleteTheme(target) then
				refreshThemeUi()
			end
		end,
	}):Button({
		Name = "Refresh",
		Callback = function()
			refreshThemeUi()
			self:Notify({ Title = self.Name, Description = "refreshed themes", Duration = 2 })
		end,
	})

	tsec:Button({
		Name = "Set As Auto Load",
		Callback = function()
			local target = themeList:Get()
			if target == "" then
				target = themeNameBox:Get()
			end
			if target == "default" and not table.find(self:GetThemeList(), "default") then
				local saved = self:SaveTheme("default")
				if saved then
					refreshThemeUi(saved)
					target = saved
				end
			end
			if table.find(self:GetThemeList(), target) and self:SetDefaultTheme(target) then
				syncDefaultThemeLabel()
				self:Notify({ Title = self.Name, Description = "auto-load theme: " .. target, Duration = 2.5 })
			end
		end,
	})

	tsec:Button({
		Name = "Remove Auto Load",
		Confirm = true,
		Callback = function()
			self:SetDefaultTheme("")
			syncDefaultThemeLabel()
			self:Notify({ Title = self.Name, Description = "theme auto-load cleared", Duration = 2.5 })
		end,
	})

	self.ApplyTheme = function(name)
		if self:LoadTheme(name) then
			presetDropdown:Set(self.ThemeSettings.CurrentPreset, true)
		end
	end

	self.SelectTheme = function(name)
		tabView:SelectTab(themesTab)
		themeList:SetOptions(listThemeNames())
		themeList:Set(name, true)
	end

	defaultThemeLbl = tsec:Label({
		Name = "default theme: " .. self:GetDefaultThemeName(),
		ColorKey = "body text",
	})

	local panelsSec = panelsTab:Section({ Name = "panels" })
	local fontDropdown = panelsSec:Dropdown({
		Name = "font",
		Options = { "ProggyClean", "Code", "RobotoMono", "Gotham", "SourceSans", "Ubuntu" },
		Default = self:GetFontName(),
		Callback = function(val)
			self:ApplyFontName(val)
			self:RefreshTheme()
		end,
	})
	panelsSec:Toggle({
		Name = "rainbow accent",
		Default = self.ThemeSettings.RainbowAccent,
		Callback = function(v)
			self.ThemeSettings.RainbowAccent = v
		end,
	})
	panelsSec:Slider({
		Name = "rainbow speed",
		Min = 0.05,
		Max = 1.5,
		Default = self.ThemeSettings.RainbowSpeed,
		Decimals = 2,
		Suffix = "x",
		Callback = function(v)
			self.ThemeSettings.RainbowSpeed = v
		end,
	})

	local effectsSec = effectsTab:Section({ Name = "effects" })
	effectsSec:Toggle({
		Name = "accent shine",
		Default = self.ThemeSettings.AccentShine,
		Callback = function(v)
			self.ThemeSettings.AccentShine = v
			self:RefreshTheme()
		end,
	})
	effectsSec:Slider({
		Name = "shine speed",
		Min = 0.2,
		Max = 4.0,
		Default = self.ThemeSettings.ShineSpeed,
		Decimals = 2,
		Suffix = "x",
		Callback = function(v)
			self.ThemeSettings.ShineSpeed = v
		end,
	})
	effectsSec:Slider({
		Name = "shine rate",
		Min = 1,
		Max = 20,
		Default = self.ThemeSettings.ShineRate,
		Decimals = 0,
		Suffix = "/min",
		Callback = function(v)
			self.ThemeSettings.ShineRate = v
		end,
	})
	effectsSec:Toggle({
		Name = "window glow",
		Default = self.ThemeSettings.GlowEnabled,
		Callback = function(v)
			self.ThemeSettings.GlowEnabled = v
			local glowActive = v and (self.ThemeSettings.GlowAmount or 0) > 0.001
			for _, win in ipairs(self.Windows) do
				if win.GlowImage then
					win.GlowImage.Visible = glowActive
					self:SetFadeBase(win, win.GlowImage, "ImageTransparency", glowActive and (1 - self.ThemeSettings.GlowAmount) or 1)
				end
			end
		end,
	})
	effectsSec:Slider({
		Name = "glow amount",
		Min = 5,
		Max = 80,
		Default = self.ThemeSettings.GlowAmount * 100,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			self.ThemeSettings.GlowAmount = v / 100
			if self.ThemeSettings.GlowEnabled then
				local glowActive = self.ThemeSettings.GlowAmount > 0.001
				for _, win in ipairs(self.Windows) do
					if win.GlowImage then
						win.GlowImage.Visible = glowActive
						self:SetFadeBase(win, win.GlowImage, "ImageTransparency", glowActive and (1 - self.ThemeSettings.GlowAmount) or 1)
					end
				end
			end
		end,
	})
	effectsSec:Slider({
		Name = "fade speed",
		Min = 0.4,
		Max = 2.5,
		Default = self.ThemeSettings.FadeSpeed,
		Decimals = 2,
		Suffix = "x",
		Callback = function(v)
			self.ThemeSettings.FadeSpeed = v
		end,
	})
	effectsSec:Toggle({
		Name = "wavy watermark",
		Default = self.ThemeSettings.WavyWatermark,
		Callback = function(v)
			self.ThemeSettings.WavyWatermark = v
		end,
	})
	effectsSec:Slider({
		Name = "wave speed",
		Min = 1,
		Max = 8,
		Default = self.ThemeSettings.WaveSpeed,
		Decimals = 1,
		Suffix = "x",
		Callback = function(v)
			self.ThemeSettings.WaveSpeed = v
		end,
	})
	local snowToggle = effectsSec:Toggle({
		Name = "christmas snow",
		Default = self.ThemeSettings.SnowEffect == true,
		Callback = function(v)
			self.ThemeSettings.SnowEffect = v
			if self.SyncHolidayDecor then
				self:SyncHolidayDecor()
			end
		end,
	})
	local santaHatToggle = effectsSec:Toggle({
		Name = "santa hat",
		Default = self.ThemeSettings.SantaHat == true,
		Callback = function(v)
			self.ThemeSettings.SantaHat = v
			if self.SyncHolidayDecor then
				self:SyncHolidayDecor()
			end
		end,
	})
	effectsSec:Slider({
		Name = "wave amplitude",
		Min = 0.5,
		Max = 4,
		Default = self.ThemeSettings.WaveAmplitude,
		Decimals = 1,
		Suffix = "px",
		Callback = function(v)
			self.ThemeSettings.WaveAmplitude = v
		end,
	})

	local titleGradSec = effectsTab:Section({ Name = "title gradient" })
	titleGradSec:Label({ Name = "tints the title / watermark text on any theme", ColorKey = "body text" })
	local titleGradToggle = titleGradSec:Toggle({
		Name = "enable gradient",
		Default = self.ThemeSettings.TitleGradient,
		Callback = function(v)
			self.ThemeSettings.TitleGradient = v
		end,
	})
	local titleGradDep = titleGradSec:DependencyBox()
	local titleGradStyleDrop = titleGradDep:Dropdown({
		Name = "style",
		Options = { "flow", "pulse", "static" },
		Default = self.ThemeSettings.TitleGradStyle,
		Callback = function(v)
			self.ThemeSettings.TitleGradStyle = v
		end,
	})
	local gradStartPicker = titleGradDep:ColorPicker({
		Name = "start color",
		Default = self.ThemeSettings.TitleGradColorA,
		Callback = function(c)
			self.ThemeSettings.TitleGradColorA = c
		end,
	})
	local gradEndPicker = titleGradDep:ColorPicker({
		Name = "end color",
		Default = self.ThemeSettings.TitleGradColorB,
		Callback = function(c)
			self.ThemeSettings.TitleGradColorB = c
		end,
	})
	function self.SyncTitleGradientPickers()
		gradStartPicker:Set(self.ThemeSettings.TitleGradColorA, nil, true)
		gradEndPicker:Set(self.ThemeSettings.TitleGradColorB, nil, true)
	end
	local titleGradSpeedSlider = titleGradDep:Slider({
		Name = "animation speed",
		Min = 0.1,
		Max = 4,
		Default = self.ThemeSettings.TitleGradSpeed,
		Decimals = 1,
		Suffix = "x",
		Callback = function(v)
			self.ThemeSettings.TitleGradSpeed = v
		end,
	})
	local titleGradSpreadSlider = titleGradDep:Slider({
		Name = "spread",
		Min = 0.25,
		Max = 3,
		Default = self.ThemeSettings.TitleGradSpread,
		Decimals = 2,
		Suffix = "x",
		Callback = function(v)
			self.ThemeSettings.TitleGradSpread = v
		end,
	})
	local titleGradStrengthSlider = titleGradDep:Slider({
		Name = "strength",
		Min = 0,
		Max = 100,
		Default = self.ThemeSettings.TitleGradStrength * 100,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			self.ThemeSettings.TitleGradStrength = v / 100
		end,
	})
	titleGradDep:SetupDependencies({ { titleGradToggle, true } })

	local bgSec = backdropTab:Section({ Name = "background image" })
	local S = self.ThemeSettings
	local bgToggle = bgSec:Toggle({
		Name = "background settings",
		Default = S.BgEnabled ~= false,
		Callback = function(v)
			S.BgEnabled = v
			self:ApplyBackground(true)
		end,
	})
	local bgDep = bgSec:DependencyBox()
	local bgCtl = {}
	bgCtl.source = bgDep:Textbox({
		Name = "image (id / url / file)",
		Default = S.BgSource or "",
		Placeholder = "blank = none, 'default' = built-in",
		Callback = function(v)
			S.BgSource = tostring(v or "")
			self:ApplyBackground(true)
		end,
	})
	bgCtl.opacity = bgDep:Slider({
		Name = "image opacity",
		Min = 0,
		Max = 100,
		Default = S.BgOpacity * 100,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			S.BgOpacity = v / 100
			self:ApplyBackground()
		end,
	})
	bgCtl.fit = bgDep:Dropdown({
		Name = "fit mode",
		Options = { "cover", "fit", "stretch", "tile" },
		Default = S.BgFit,
		Callback = function(v)
			S.BgFit = v
			self:ApplyBackground()
		end,
	})
	bgCtl.zoom = bgDep:Slider({
		Name = "zoom / tile size",
		Min = 0.5,
		Max = 3,
		Default = S.BgZoom,
		Decimals = 2,
		Suffix = "x",
		Callback = function(v)
			S.BgZoom = v
			self:ApplyBackground()
		end,
	})
	bgCtl.offx = bgDep:Slider({
		Name = "offset x",
		Min = -50,
		Max = 50,
		Default = S.BgOffX,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			S.BgOffX = v
			self:ApplyBackground()
		end,
	})
	bgCtl.offy = bgDep:Slider({
		Name = "offset y",
		Min = -50,
		Max = 50,
		Default = S.BgOffY,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			S.BgOffY = v
			self:ApplyBackground()
		end,
	})
	bgCtl.rot = bgDep:Slider({
		Name = "rotation",
		Min = 0,
		Max = 360,
		Default = S.BgRotation,
		Decimals = 0,
		Suffix = "\194\176",
		Callback = function(v)
			S.BgRotation = v
			self:ApplyBackground()
		end,
	})
	bgCtl.tint = bgDep:ColorPicker({
		Name = "image tint",
		Default = S.BgTint,
		Callback = function(c)
			S.BgTint = c
			self:ApplyBackground()
		end,
	})
	bgCtl.darken = bgDep:Slider({
		Name = "darken",
		Min = 0,
		Max = 90,
		Default = S.BgDarken * 100,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			S.BgDarken = v / 100
			self:ApplyBackground()
		end,
	})
	bgCtl.panel = bgDep:Slider({
		Name = "panel see-through",
		Min = 0,
		Max = 100,
		Default = (1 - S.BgPanelOpacity) * 100,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			S.BgPanelOpacity = 1 - v / 100
			self:ApplyBackground()
		end,
	})
	bgCtl.control = bgDep:Slider({
		Name = "control see-through",
		Min = 0,
		Max = 100,
		Default = (1 - S.BgControlOpacity) * 100,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			S.BgControlOpacity = 1 - v / 100
			self:ApplyBackground()
		end,
	})
	bgDep:Button({
		Name = "reset background",
		Callback = function()
			S.BgSource, S.BgOpacity, S.BgFit, S.BgZoom = "", 1, "cover", 1
			S.BgOffX, S.BgOffY, S.BgRotation = 0, 0, 0
			S.BgTint, S.BgDarken, S.BgPanelOpacity, S.BgControlOpacity = Color3.new(1, 1, 1), 0.1, 0.3, 0.65
			pcall(function()
				bgCtl.source:Set("", true)
				bgCtl.opacity:Set(100, true)
				bgCtl.fit:Set("cover", true)
				bgCtl.zoom:Set(1, true)
				bgCtl.offx:Set(0, true)
				bgCtl.offy:Set(0, true)
				bgCtl.rot:Set(0, true)
				bgCtl.tint:Set(Color3.new(1, 1, 1), nil, true)
				bgCtl.darken:Set(10, true)
				bgCtl.panel:Set(70, true)
				bgCtl.control:Set(35, true)
			end)
			self:ApplyBackground(true)
		end,
	})
	bgDep:SetupDependencies({ { bgToggle, true } })

	function self.SyncThemeSettingsUI()
		pcall(function()
			presetDropdown:Set(self.ThemeSettings.CurrentPreset, true)
			fontDropdown:Set(self:GetFontName(), true)
			titleGradToggle:Set(S.TitleGradient == true, true)
			titleGradStyleDrop:Set(S.TitleGradStyle or "flow", true)
			gradStartPicker:Set(S.TitleGradColorA, nil, true)
			gradEndPicker:Set(S.TitleGradColorB, nil, true)
			titleGradSpeedSlider:Set(S.TitleGradSpeed or 1, true)
			titleGradSpreadSlider:Set(S.TitleGradSpread or 1, true)
			titleGradStrengthSlider:Set(math.floor((S.TitleGradStrength or 1) * 100 + 0.5), true)
			bgToggle:Set(S.BgEnabled ~= false, true)
			bgCtl.source:Set(tostring(S.BgSource or ""), true)
			bgCtl.opacity:Set(math.floor((S.BgOpacity ~= nil and S.BgOpacity or 1) * 100 + 0.5), true)
			bgCtl.fit:Set(S.BgFit or "cover", true)
			bgCtl.zoom:Set(S.BgZoom or 1, true)
			bgCtl.offx:Set(S.BgOffX or 0, true)
			bgCtl.offy:Set(S.BgOffY or 0, true)
			bgCtl.rot:Set(S.BgRotation or 0, true)
			bgCtl.tint:Set(S.BgTint or Color3.new(1, 1, 1), nil, true)
			bgCtl.darken:Set(math.floor((S.BgDarken ~= nil and S.BgDarken or 0.1) * 100 + 0.5), true)
			bgCtl.panel:Set(math.floor((1 - (S.BgPanelOpacity ~= nil and S.BgPanelOpacity or 0.3)) * 100 + 0.5), true)
			bgCtl.control:Set(math.floor((1 - (S.BgControlOpacity ~= nil and S.BgControlOpacity or 0.65)) * 100 + 0.5), true)
			snowToggle:Set(S.SnowEffect == true, true)
			santaHatToggle:Set(S.SantaHat == true, true)
		end)
	end

	local backdropSec = backdropTab:Section({ Name = "backdrop" })
	backdropSec:Toggle({
		Name = "opening logo",
		Default = self.ThemeSettings.OpeningLogo,
		Callback = function(v)
			self.ThemeSettings.OpeningLogo = v
		end,
	})
	backdropSec:Toggle({
		Name = "deck / watermark",
		Default = self.ThemeSettings.DeckVisible,
		Callback = function(v)
			self:SetDeckVisible(v)
		end,
	})
	backdropSec:Toggle({
		Name = "keybind list",
		Default = self.ThemeSettings.KeybindListVisible,
		Callback = function(v)
			self:SetKeybindListVisible(v)
		end,
	})
	backdropSec:Toggle({
		Name = "mod list",
		Default = self.ThemeSettings.ModListVisible,
		Callback = function(v)
			self:SetModListVisible(v)
		end,
	})
	backdropSec:Toggle({
		Name = "menu blur",
		Default = self.ThemeSettings.MenuBlur,
		Callback = function(v)
			self.ThemeSettings.MenuBlur = v
		end,
	})
	backdropSec:Slider({
		Name = "blur size",
		Min = 2,
		Max = 24,
		Default = self.ThemeSettings.BlurSize,
		Decimals = 0,
		Suffix = "px",
		Callback = function(v)
			self.ThemeSettings.BlurSize = v
		end,
	})
	backdropSec:Toggle({
		Name = "backdrop dim",
		Default = self.ThemeSettings.BackdropDim,
		Callback = function(v)
			self.ThemeSettings.BackdropDim = v
		end,
	})
	backdropSec:Slider({
		Name = "dim opacity",
		Min = 10,
		Max = 80,
		Default = self.ThemeSettings.DimOpacity * 100,
		Decimals = 0,
		Suffix = "%",
		Callback = function(v)
			self.ThemeSettings.DimOpacity = v / 100
		end,
	})

	self.ThemeWindow = shell
	return shell
end

function Library:SerializeFlags()
	local objects = {}
	for flag, obj in pairs(self.FlagObjects) do
		if type(flag) == "string" and flag:sub(1, 1) ~= "_" and not self.IgnoreFlags[flag] then
			if obj.Type == "Toggle" then
				table.insert(objects, { type = "Toggle", idx = flag, value = obj.Value == true })
			elseif obj.Type == "Slider" then
				table.insert(objects, { type = "Slider", idx = flag, value = obj.Value })
			elseif obj.Type == "RangeSlider" then
				table.insert(objects, { type = "RangeSlider", idx = flag, value = obj.Value })
			elseif obj.Type == "Textbox" then
				table.insert(objects, { type = "Input", idx = flag, text = obj.Value })
			elseif obj.Type == "Dropdown" then
				if obj.Multi then
					table.insert(objects, { type = "Dropdown", idx = flag, multi = true, value = obj.Map or obj.Value })
				else
					table.insert(objects, { type = "Dropdown", idx = flag, value = obj.Value })
				end
			elseif obj.Type == "List" then
				table.insert(objects, { type = "List", idx = flag, value = obj.Value })
			elseif obj.Type == "ColorPicker" then
				table.insert(objects, { type = "ColorPicker", idx = flag, value = obj.Value:ToHex(), transparency = obj.Transparency or obj.Alpha or 0 })
			elseif obj.Type == "Keybind" then
				table.insert(objects, { type = "KeyPicker", idx = flag, key = obj.Value and obj.Value.Name or "None", mode = obj.Mode or "toggle" })
			end
		end
	end
	return HttpService:JSONEncode({ objects = objects })
end

function Library:DeserializeFlags(jsonStr)
	local ok, data = pcall(HttpService.JSONDecode, HttpService, jsonStr)
	if not ok or type(data) ~= "table" then
		return false
	end
	if type(data.objects) == "table" then
		local pendingKeybinds = {}
		for _, entry in ipairs(data.objects) do
			if type(entry) == "table" and type(entry.idx) == "string" then
				local obj = self.FlagObjects[entry.idx]
				if obj and not self.IgnoreFlags[entry.idx] then
					local t = entry.type
					if t == "KeyPicker" or t == "Keybind" then
						pendingKeybinds[#pendingKeybinds + 1] = { obj = obj, entry = entry }
					elseif t == "ColorPicker" then
						local hex = entry.color or entry.value or entry.Hex
						if type(hex) == "string" then
							local cOk, col = pcall(Color3.fromHex, hex:gsub("#", ""))
							if cOk and col then
								local trans = entry.transparency ~= nil and entry.transparency or (entry.alpha or 0)
								obj:Set(col, trans)
							end
						end
					elseif t == "Input" then
						obj:Set(entry.text ~= nil and entry.text or (entry.value or ""))
					elseif t == "Dropdown" then
						obj:Set(entry.value)
					elseif t == "Toggle" then
						obj:Set(entry.value == true)
					elseif entry.value ~= nil then
						obj:Set(entry.value)
					end
				end
			end
		end
		for _, kb in ipairs(pendingKeybinds) do
			local entry = kb.entry
			kb.obj:Set(entry.key or "None", entry.mode or "Toggle")
		end
		self:RefreshAllDependencies()
		return true
	end
	local pendingLegacyKeys = {}
	for flag, entry in pairs(data) do
		local obj = self.FlagObjects[flag]
		if obj and type(entry) == "table" and not self.IgnoreFlags[flag] then
			if entry.Type == "Keybind" or entry.Type == "KeyPicker" then
				pendingLegacyKeys[#pendingLegacyKeys + 1] = { obj = obj, entry = entry }
			elseif entry.Type == "ColorPicker" and (entry.Hex or entry.color) then
				local hex = entry.Hex or entry.color
				local cOk, col = pcall(Color3.fromHex, tostring(hex):gsub("#", ""))
				if cOk and col then
					obj:Set(col, entry.Alpha or entry.transparency or 0)
				end
			elseif entry.Value ~= nil then
				obj:Set(entry.Value)
			end
		end
	end
	for _, kb in ipairs(pendingLegacyKeys) do
		local entry = kb.entry
		kb.obj:Set(entry.Key or entry.key or "None", entry.Mode or entry.mode)
	end
	self:RefreshAllDependencies()
	return true
end

function Library:GetConfigList()
	local seen = {}
	local out = {}
	local primaryDir = self:GetConfigDir()
	for _, dir in ipairs({ primaryDir, self.Folder .. "/configs" }) do
		for _, fname in ipairs(FsList(dir)) do
			local nm = fname:match("^(.+)%.json$")
			if nm and nm ~= "" and not seen[nm] then
				seen[nm] = true
				table.insert(out, nm)
			end
		end
	end
	table.sort(out)
	return out
end

function Library:SaveConfig(name)
	name = tostring(name or ""):gsub("[%s/\\]+", "_")
	if name == "" then
		self:Notify({ Title = self.Name, Description = "enter a config name", Duration = 2.5 })
		return false
	end
	FsWrite(self:GetConfigDir() .. "/" .. name .. ".json", self:SerializeFlags())
	self:Notify({ Title = self.Name, Description = "saved config: " .. name, Duration = 2.5 })
	return true
end

function Library:LoadConfig(name)
	name = tostring(name or ""):gsub("[%s/\\]+", "_")
	if name == "" then
		return false
	end
	local raw = FsRead(self:GetConfigDir() .. "/" .. name .. ".json")
	if not raw then
		raw = FsRead(self.Folder .. "/configs/" .. name .. ".json")
	end
	if not raw then
		self:Notify({ Title = self.Name, Description = "config not found: " .. name, Duration = 2.5 })
		return false
	end
	if self:DeserializeFlags(raw) then
		self:Notify({ Title = self.Name, Description = "loaded config: " .. name, Duration = 2.5 })
		return true
	end
	return false
end

function Library:DeleteConfig(name)
	name = tostring(name or ""):gsub("[%s/\\]+", "_")
	if name == "" then
		return false
	end
	FsDelete(self:GetConfigDir() .. "/" .. name .. ".json")
	FsDelete(self.Folder .. "/configs/" .. name .. ".json")
	self:Notify({ Title = self.Name, Description = "deleted config: " .. name, Duration = 2.5 })
	return true
end

function Library:LoadAutoload()
	local raw = FsRead(self:GetAutoloadPath())
	if not raw or raw == "" then
		raw = FsRead(self.Folder .. "/configs/_autoload.txt")
	end
	if raw and raw ~= "" then
		local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
		if trimmed ~= "" and trimmed ~= "none" then
			self:LoadConfig(trimmed)
		end
	end
end

function Library:CreateConfigWindow()
	if self.ConfigWindow then
		return self.ConfigWindow
	end
	local vp = self:GetViewportSize()
	local shell = self:CreateWindowShell({
		Name = "ConfigManagerWindow",
		FitContent = true,
		Title = "config",
		Size = Vector2.new(274, 384),
		Position = Vector2.new(math.min(vp.X - 290, math.floor(vp.X * 0.5 + 328)), math.max(58, GuiInset + 48)),
		DefaultOpen = false,
		Tabbed = true,
		Resizable = true,
		MinSize = Vector2.new(240, 290),
		ZIndex = 14,
		OnStateChanged = function(open)
			if self.DeckSyncState then
				self.DeckSyncState("config", open)
			end
		end,
	})

	local tabView = self:CreateTabView(shell.Content, shell, { Columns = 1 })
	self:AttachBackground(shell, tabView)
	local cfgTab = tabView:AddTab("profiles")
	local sec = cfgTab:Section({ Name = "Configuration" })

	local function getAutoloadName()
		local raw = FsRead(self:GetAutoloadPath())
		if not raw or raw == "" then
			raw = FsRead(self.Folder .. "/configs/_autoload.txt")
		end
		if raw and raw ~= "" then
			local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
			if trimmed ~= "" then
				return trimmed
			end
		end
		return "none"
	end

	local defaultCfgLbl
	local function syncDefaultCfgLabel()
		if defaultCfgLbl then
			defaultCfgLbl:Set("default cfg: " .. getAutoloadName())
		end
	end

	local function listConfigNames()
		local out = self:GetConfigList()
		if #out == 0 then
			table.insert(out, "default")
		end
		return out
	end

	local configList = sec:List({
		Name = "Configs",
		Options = listConfigNames(),
		Default = listConfigNames()[1] or "default",
		Height = 90,
	})

	local cfgNameBox = sec:Textbox({
		Name = "Config Name",
		Placeholder = "name...",
		Callback = function()
		end,
	})

	sec:Button({
		Name = "Save",
		Callback = function()
			local target = cfgNameBox:Get()
			if target == "" then
				target = configList:Get()
			end
			if self:SaveConfig(target) then
				configList:SetOptions(listConfigNames())
				configList:Set(target, true)
			end
		end,
	}):Button({
		Name = "Load",
		Callback = function()
			local target = configList:Get()
			if target == "" then
				target = cfgNameBox:Get()
			end
			self:LoadConfig(target)
		end,
	})

	sec:Button({
		Name = "Overwrite Selected",
		Confirm = true,
		Callback = function()
			local target = configList:Get()
			if type(target) ~= "string" or target == "" then
				self:Notify({ Title = self.Name, Description = "select a config to overwrite", Duration = 2.5 })
				return
			end
			if self:SaveConfig(target) then
				configList:SetOptions(listConfigNames())
				configList:Set(target, true)
			end
		end,
	})

	sec:Button({
		Name = "Delete",
		Confirm = true,
		Callback = function()
			local target = configList:Get()
			if self:DeleteConfig(target) then
				if getAutoloadName() == target then
					FsWrite(self:GetAutoloadPath(), "")
					FsWrite(self.Folder .. "/configs/_autoload.txt", "")
				end
				configList:SetOptions(listConfigNames())
				syncDefaultCfgLabel()
			end
		end,
	}):Button({
		Name = "Refresh",
		Callback = function()
			configList:SetOptions(listConfigNames())
			syncDefaultCfgLabel()
			self:Notify({ Title = self.Name, Description = "refreshed configs", Duration = 2 })
		end,
	})

	sec:Button({
		Name = "Set As Auto Load",
		Callback = function()
			local target = configList:Get()
			if target ~= "" then
				FsWrite(self:GetAutoloadPath(), target)
				FsWrite(self.Folder .. "/configs/_autoload.txt", target)
				syncDefaultCfgLabel()
				self:Notify({ Title = self.Name, Description = "auto-load: " .. target, Duration = 2.5 })
			end
		end,
	})

	sec:Button({
		Name = "Remove Auto Load",
		Confirm = true,
		Callback = function()
			FsWrite(self:GetAutoloadPath(), "")
			FsWrite(self.Folder .. "/configs/_autoload.txt", "")
			syncDefaultCfgLabel()
			self:Notify({ Title = self.Name, Description = "auto-load cleared", Duration = 2.5 })
		end,
	})

	sec:Button({
		Name = "Test Notification",
		Callback = function()
			self:Notify({
				Title = self.Name,
				Description = "notification spot: " .. tostring(self.ThemeSettings.NotifySide),
				Duration = self.ThemeSettings.NotifyDuration,
			})
		end,
	})

	defaultCfgLbl = sec:Label({
		Name = "default cfg: " .. getAutoloadName(),
		ColorKey = "body text",
	})

	self.SelectConfig = function(name)
		configList:SetOptions(listConfigNames())
		configList:Set(name, true)
	end

	self.RefreshConfigWindow = function()
		configList:SetOptions(listConfigNames())
		syncDefaultCfgLabel()
	end

	self.ConfigWindow = shell
	return shell
end

function Library:RestoreCamera()
	local entities = workspace:FindFirstChild("WORKSPACE_Entities")
	local folder = entities and entities:FindFirstChild("Players")
	local char = folder and folder:FindFirstChild(LocalPlayer.Name) or LocalPlayer.Character
	local subject = char and (char:FindFirstChildOfClass("Humanoid") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head"))
	if subject and workspace.CurrentCamera then
		workspace.CurrentCamera.CameraSubject = subject
	end
end

function Library:SearchScore(query, tokens, title, detail)
	if title == query then
		return 1000
	end
	local at = title:find(query, 1, true)
	if at == 1 then
		return 900 - math.min(#title, 90)
	elseif at then
		return (title:sub(at - 1, at - 1):match("%W") and 800 or 700) - math.min(at, 90)
	end
	local hay = title .. " " .. detail
	local all = true
	for _, token in ipairs(tokens) do
		if not hay:find(token, 1, true) then
			all = false
			break
		end
	end
	if all then
		return title:find(tokens[1], 1, true) and 500 or 400
	end
	local compact = query:gsub("%s", "")
	if #compact < 3 then
		return nil
	end
	local position, start = 0, nil
	for char in compact:gmatch(".") do
		position = title:find(char, position + 1, true)
		if not position then
			return nil
		end
		start = start or position
	end
	local span = position - start + 1
	if span <= #compact * 2 then
		return 200 - span
	end
	return nil
end

function Library:MoveFades(objects, from, to)
	local moved = {}
	local anyInList = false
	local toList = to._FadeList
	local bgAlpha = to._BgAlpha or 1
	local wellAlpha = to._WellAlpha or bgAlpha
	local contentAlpha = to._ContentAlpha or 1
	local logoAlpha = to._LogoAlpha or 0
	for _, obj in ipairs(objects) do
		local record = from._FadeMap[obj]
		if record then
			from._FadeMap[obj] = nil
			to._FadeMap[obj] = record
			if record._ListIdx then
				moved[record] = true
				anyInList = true
				record._ListIdx = #toList + 1
				toList[record._ListIdx] = record
				local rc = record._RC
				local a = (rc == 1) and bgAlpha or ((rc == 2) and wellAlpha or ((rc == 3) and logoAlpha or contentAlpha))
				local ap, ab, al = record._AP, record._AB, record._AL
				for j = 1, record._AN do
					local base = ab[j]
					local val = (a >= 0.999) and base or ((a <= 0.001) and 1 or math.clamp(1 - (1 - base) * a, 0, 1))
					if al[j] == nil or math.abs(al[j] - val) > 0.0005 then
						al[j] = val
						obj[ap[j]] = val
					end
				end
			end
		else
			self:RegisterFade(to, obj, "content")
		end
	end
	if not anyInList then
		return
	end
	local list = from._FadeList
	local count, kept = #list, 0
	for i = 1, count do
		local record = list[i]
		if not moved[record] then
			kept += 1
			list[kept] = record
			record._ListIdx = kept
		end
	end
	for i = count, kept + 1, -1 do
		list[i] = nil
	end
end

function Library:BorrowRow(entry, shell, container, height)
	local row = entry.Row
	local source = entry.Host.Path.Tab.View.Shell
	local loan = { Row = row, Parent = row.Parent, Source = source, Objects = row:GetDescendants() }
	table.insert(loan.Objects, row)
	loan.Gap = self:Create("Frame", {
		Name = "Borrowed",
		Size = UDim2.new(row.Size.X.Scale, row.Size.X.Offset, 0, height),
		LayoutOrder = row.LayoutOrder,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Visible = row.Visible,
	})
	for _, obj in ipairs(loan.Objects) do
		self._Borrowed[obj] = nil
	end
	self:MoveFades(loan.Objects, source, shell)
	for _, obj in ipairs(loan.Objects) do
		self._Borrowed[obj] = shell
	end
	row.Parent = container
	loan.Gap.Parent = loan.Parent
	return loan
end

function Library:ReturnRow(loan, shell)
	for _, obj in ipairs(loan.Objects) do
		self._Borrowed[obj] = nil
	end
	local objects = loan.Row:GetDescendants()
	table.insert(objects, loan.Row)
	self:MoveFades(objects, shell, loan.Source)
	loan.Row.Parent = loan.Parent
	loan.Gap:Destroy()
end

function Library:BuildSearchIndex()
	local index = {}
	local scale = (self.ScaleObj and self.ScaleObj.Scale) or 1
	local function add(key, title, detail, height, fill)
		table.insert(index, fill)
		fill.Key = key
		fill.Title = title
		fill.Detail = detail
		fill.Height = height + 20
		fill.LowerTitle = string.lower(title)
		fill.LowerDetail = string.lower(detail)
	end

	for _, entry in ipairs(self._Features) do
		local path = entry.Host.Path
		local row = entry.Row
		if path and row.Parent and row.Visible then
			local title = entry.Name
			if entry.Kind == "button" then
				local names = {}
				for _, obj in ipairs(row:GetDescendants()) do
					if obj:IsA("TextLabel") and obj.Text ~= "" then
						table.insert(names, obj.Text)
					end
				end
				title = table.concat(names, " / ")
			elseif entry.Kind == "label" then
				local tray = entry.Obj and entry.Obj.RightTray
				title = (tray and tray:FindFirstChildWhichIsA("GuiObject")) and entry.Obj.Label.Text or ""
			end
			if title ~= "" then
				local shell = path.Tab.View.Shell
				local detail = path.Tab.Name .. " > " .. path.Name
				if shell ~= self.MainWindow then
					detail = tostring(shell.Title) .. " > " .. detail
				end
				local height = row.Size.Y.Offset
				if row.AutomaticSize == Enum.AutomaticSize.Y then
					height = math.max(height, math.ceil(row.AbsoluteSize.Y / scale), 13)
				end
				add(entry, title, detail, height, { Entry = entry, RowHeight = height })
			end
		end
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local spectateBtn
			add(plr, plr.Name .. " (" .. plr.DisplayName .. ")", "player", 17, {
				Build = function(section, close)
					spectateBtn = section:Button({
						Name = "spectate",
						Callback = function()
							if plr.Parent then
								self:CreatePlayersWindow()
								self.SpectatePlayer(plr)
								spectateBtn:SetText(self._SpectatingPlayer == plr and "unspectate" or "spectate")
							end
						end,
					})
					spectateBtn:AddButton("open in list", function()
						if plr.Parent then
							close()
							self:CreatePlayersWindow():SetVisible(true)
							self.SelectPlayerRow(plr)
						end
					end)
				end,
				Sync = function(view)
					if view.Spectate then
						view.Spectate:SetText(self._SpectatingPlayer == plr and "unspectate" or "spectate")
					end
				end,
				Button = function()
					return spectateBtn
				end,
			})
		end
	end

	local function addSaved(kind, name, load, open)
		add(kind .. ":" .. name, name, kind, 17, {
			Build = function(section, close)
				section:Button({
					Name = "load " .. kind,
					Callback = function()
						load(name)
					end,
				}):AddButton("open", function()
					close()
					open(name)
				end)
			end,
		})
	end
	for _, name in ipairs(self:GetConfigList()) do
		addSaved("config", name, function()
			self:LoadConfig(name)
		end, function()
			self:CreateConfigWindow():SetVisible(true)
			self.SelectConfig(name)
		end)
	end
	for _, name in ipairs(self:GetThemeList()) do
		addSaved("theme", name, function()
			self:CreateThemeWindow()
			self.ApplyTheme(name)
		end, function()
			self:CreateThemeWindow():SetVisible(true)
			self.SelectTheme(name)
		end)
	end
	return index
end

function Library:CreateResultList(shell, scroll, fader)
	local list = { Items = {}, Keys = {}, Views = {} }

	local function hide(view)
		view.Shown = false
		view.Group.Visible = false
		if view.Tween then
			view.Tween:Cancel()
			view.Tween = nil
		end
		if view.Loan then
			self:ReturnRow(view.Loan, shell)
			view.Loan = nil
		end
	end

	local function createView(data)
		local group = self:Create("Frame", {
			Size = UDim2.new(1, -4, 0, data.Height),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Visible = false,
		}, scroll)
		local header = self:Create("TextLabel", {
			Position = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -12, 0, 13),
			BackgroundTransparency = 1,
			Text = data.Entry and data.Detail or (data.Detail .. " > " .. data.Title),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextSize = 11,
		}, group)
		self:RegisterTheme(header, "TextColor3", "separator")
		self:RegisterFontTarget(header)
		local line = self:Create("Frame", {
			Position = UDim2.new(0, 6, 1, -1),
			Size = UDim2.new(1, -12, 0, 1),
			BorderSizePixel = 0,
		}, group)
		self:RegisterTheme(line, "BackgroundColor3", "inner border")
		local container = self:Create("Frame", {
			Position = UDim2.fromOffset(6, 14),
			Size = UDim2.new(1, -12, 0, data.Height - 20),
			BackgroundTransparency = 1,
		}, group)
		return { Group = group, Container = container, Shown = false }
	end

	local function show(data, changed)
		local view = list.Views[data.Key]
		if not view then
			view = createView(data)
			list.Views[data.Key] = view
		end
		local target = UDim2.fromOffset(0, data.Y)
		local group = view.Group
		if not group.Visible then
			if data.Entry then
				if not data.Entry.Row.Parent then
					return
				end
				view.Container.Size = UDim2.new(1, -12, 0, data.RowHeight)
				group.Size = UDim2.new(1, -4, 0, data.Height)
				view.Loan = self:BorrowRow(data.Entry, shell, view.Container, data.RowHeight)
			elseif not view.Built then
				view.Built = true
				local section = { Content = view.Container, _Order = 0 }
				function section:NextOrder()
					self._Order += 1
					return self._Order
				end
				self:AttachSectionMethods(section, shell)
				data.Build(section, function()
					shell:SetVisible(false)
				end)
				view.Spectate = data.Button and data.Button()
			end
			group.Position = target
			group.Visible = true
			view.Shown, view.Y = true, data.Y
		end
		if data.Sync then
			data.Sync(view)
		end
		if not view.Shown or view.Y ~= data.Y then
			view.Shown, view.Y = true, data.Y
			view.Tween = self:Tween(group, self:Ease(0.18), { Position = target })
		end
	end

	function list:Render(changed)
		local scale = (Library.ScaleObj and Library.ScaleObj.Scale) or 1
		local top = scroll.CanvasPosition.Y / scale
		local bottom = top + math.max(scroll.AbsoluteSize.Y / scale, 320)
		local wanted = {}
		for _, data in ipairs(self.Items) do
			if data.Y > bottom then
				break
			end
			if data.Y + data.Height >= top then
				wanted[data.Key] = data
			end
		end
		for key, view in pairs(self.Views) do
			if not wanted[key] then
				if view.Shown and (changed or self.Keys[key]) then
					hide(view)
				end
			end
		end
		for _, data in pairs(wanted) do
			show(data, changed)
		end
	end

	function list:SetItems(items)
		Library:CloseAllPopups()
		self.Items = items
		table.clear(self.Keys)
		local y = 0
		for _, data in ipairs(items) do
			data.Y = y
			y += data.Height + 2
			self.Keys[data.Key] = true
		end
		self.Busy = true
		scroll.CanvasSize = UDim2.fromOffset(0, y)
		scroll.CanvasPosition = Vector2.zero
		self.Busy = false
		self:Render(true)

		-- fade once, and only when the results actually differ (not on every keystroke)
		local keys = {}
		for i = 1, math.min(#items, 8) do
			keys[i] = items[i].Key
		end
		local old = self.TopKeys or {}
		local differs = #old ~= #keys
		for i, key in ipairs(keys) do
			differs = differs or old[i] ~= key
		end
		self.TopKeys = keys
		if differs and fader then
			if self.FadeTween then
				self.FadeTween:Cancel()
			end
			fader.GroupTransparency = 0.5
			self.FadeTween = Library:Tween(fader, Library:Ease(0.18), { GroupTransparency = 0 })
		end
	end

	function list:Clear()
		for _, view in pairs(self.Views) do
			hide(view)
		end
		self.TopKeys = nil
		self.Items = {}
		table.clear(self.Keys)
	end

	self:AddConnection(scroll:GetPropertyChangedSignal("CanvasPosition"), function()
		if not list.Busy and shell.IsOpen then
			self:CloseAllPopups()
			list:Render(false)
		end
	end)
	return list
end

function Library:CreateSearchWindow()
	local shell
	shell = self:CreateWindowShell({
		Name = "SearchWindow",
		Title = "search",
		Size = Vector2.new(410, 400),
		Position = Vector2.zero,
		DefaultOpen = false,
		Draggable = false,
		ZIndex = 60,
		OnClose = function()
			if shell and shell.IsOpen then
				shell:SetVisible(false)
			end
		end,
	})

	self:Create("TextButton", {
		Name = "ClickBlocker",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 0,
	}, shell.Frame)

	local _, inner, fill = self:CreateBox(shell.Content, {
		Position = UDim2.fromOffset(6, 6),
		Size = UDim2.new(1, -12, 0, 17),
		Control = true,
		TopKey = "child top",
		BottomKey = "child bottom",
		ClipsDescendants = true,
	})
	local box = self:Create("TextBox", {
		Position = UDim2.fromOffset(6, 0),
		Size = UDim2.new(1, -12, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "search features, players, configs, themes...",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextSize = self.ThemeSettings.TextSize,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
	}, fill)
	self:RegisterTheme(box, "TextColor3", "active text")
	self:RegisterTheme(box, "PlaceholderColor3", "separator")
	self:RegisterFontTarget(box)

	local _, _, listFill = self:CreateBox(shell.Content, {
		Position = UDim2.fromOffset(6, 29),
		Size = UDim2.new(1, -12, 1, -35),
		TopKey = "child top",
		BottomKey = "child bottom",
	})
	local fader = self:Create("CanvasGroup", {
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
	}, listFill)
	local scroll = self:Create("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		CanvasSize = UDim2.fromOffset(0, 0),
	}, fader)
	self:RegisterTheme(scroll, "ScrollBarImageColor3", "separator")

	local empty = self:Create("CanvasGroup", {
		Size = UDim2.new(1, -6, 1, -6),
		Position = UDim2.fromOffset(3, 3),
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		ZIndex = 0,
	}, listFill)
	local emptyText = self:Create("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "no results",
		TextSize = 12,
	}, empty)
	self:RegisterTheme(emptyText, "TextColor3", "separator")
	self:RegisterFontTarget(emptyText)

	local index = {}
	local list = self:CreateResultList(shell, scroll, fader)

	local function refresh()
		local query = string.lower(box.Text):gsub("^%s+", ""):gsub("%s+$", "")
		local results = index
		if query ~= "" then
			local tokens = string.split((query:gsub("%s+", " ")), " ")
			results = {}
			for order, data in ipairs(index) do
				local score = self:SearchScore(query, tokens, data.LowerTitle, data.LowerDetail)
				if score then
					data.Score, data.Order = score, order
					table.insert(results, data)
				end
			end
			table.sort(results, function(a, b)
				if a.Score ~= b.Score then
					return a.Score > b.Score
				end
				return a.Order < b.Order
			end)
		end
		list:SetItems(results)
		self:Tween(empty, self:Ease(0.2), { GroupTransparency = #results == 0 and 0 or 1 })
	end

	self:AddConnection(box:GetPropertyChangedSignal("Text"), refresh)
	self:AddConnection(box.Focused, function()
		self:Tween(inner, TweenInfo.new(0.12), { BackgroundColor3 = self.Theme["accent"] })
	end)
	self:AddConnection(box.FocusLost, function()
		self:Tween(inner, TweenInfo.new(0.12), { BackgroundColor3 = self.Theme["inner border"] })
	end)

	shell.Place = function()
		local main = self.MainWindow
		local position = main.Frame.Position
		local size = Vector2.new(shell.Size.X, math.min(400, main.Size.Y - 40))
		shell._BasePos = Vector2.new(position.X.Offset + math.floor((main.Size.X - size.X) * 0.5), position.Y.Offset + 32)
		shell.Frame.Position = UDim2.fromOffset(shell._BasePos.X, shell._BasePos.Y)
		shell.Frame.Size = UDim2.fromOffset(size.X, size.Y)
	end

	shell.Open = function()
		self:CloseAllPopups()
		if shell._ResetCloseTint then
			shell._ResetCloseTint()
		end
		shell.Place()
		list:Clear()
		index = self:BuildSearchIndex()
		if box.Text == "" then
			refresh()
		else
			box.Text = ""
		end
		shell:SetVisible(true)
		task.defer(function()
			if shell.IsOpen then
				box:CaptureFocus()
			end
		end)
	end

	shell.OnStateChanged = function(open)
		if not open then
			box:ReleaseFocus()
		end
	end

	shell.OnHidden = function()
		if shell._ResetCloseTint then
			shell._ResetCloseTint()
		end
		list:Clear()
	end

	self.SearchWindow = shell
	return shell
end

function Library:ToggleSearch()
	local shell = self.SearchWindow or self:CreateSearchWindow()
	if shell.IsOpen then
		shell:SetVisible(false)
	else
		shell.Open()
	end
end

function Library:GetPlayerRelation(player)
	if not player then
		return "neutral"
	end
	return self.PlayerRelations[player.UserId] or "neutral"
end

function Library:CreatePlayersWindow()
	if self.PlayersWindow then
		return self.PlayersWindow
	end
	local vp = self:GetViewportSize()
	local shell = self:CreateWindowShell({
		Name = "PlayerListWindow",
		FitContent = true,
		Title = "players",
		Size = Vector2.new(290, 386),
		Position = Vector2.new(math.min(vp.X - 306, math.floor(vp.X * 0.5 + 328)), math.max(58, GuiInset + 48)),
		DefaultOpen = false,
		Tabbed = true,
		Resizable = true,
		MinSize = Vector2.new(250, 300),
		ZIndex = 14,
		OnStateChanged = function(open)
			if self.DeckSyncState then
				self.DeckSyncState("players", open)
			end
		end,
	})

	local tabView = self:CreateTabView(shell.Content, shell, { Columns = 1 })
	self:AttachBackground(shell, tabView)
	local pTab = tabView:AddTab("player list")
	local sec = pTab:Section({ Name = "Players" })

	local selectedPlayer = nil
	local searchQuery = ""
	local refreshPlayers

	local searchBox = sec:Textbox({
		Name = "Search",
		Placeholder = "username...",
		Callback = function(v)
			searchQuery = v
			if refreshPlayers then
				refreshPlayers()
			end
		end,
	})

	local _, _, listFill = self:CreateBox(sec.Content, {
		Name = "PlayersScrollBox",
		Size = UDim2.new(1, 0, 0, 174),
		Control = true,
		TopKey = "child top",
		BottomKey = "child bottom",
		LayoutOrder = sec:NextOrder(),
	})

	local scroll = self:Create("ScrollingFrame", {
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.fromOffset(0, 0),
	}, listFill)
	self:RegisterTheme(scroll, "ScrollBarImageColor3", "separator")
	self:Create("UIListLayout", {
		Padding = UDim.new(0, 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, scroll)

	local rows = {}
	refreshPlayers = function()
		local list = Players:GetPlayers()
		table.sort(list, function(a, b)
			return string.lower(a.Name) < string.lower(b.Name)
		end)
		local present = {}
		local query = string.lower(searchQuery)
		for order, plr in ipairs(list) do
			present[plr] = true
			local row = rows[plr]
			if not row then
				local fadeRow = self:CreateFadeRow(scroll, 21, order)
				local rowBtn = self:Create("TextButton", {
					Size = UDim2.new(1, 0, 0, 19),
					BackgroundColor3 = self.Theme["active tab top"],
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Text = "",
					AutoButtonColor = false,
				}, fadeRow.Root)
				self:RegisterFade(shell, rowBtn, "content")

				local bar = self:Create("Frame", {
					Position = UDim2.fromOffset(0, 2),
					Size = UDim2.new(0, 2, 1, -4),
					BorderSizePixel = 0,
				}, rowBtn)
				self:RegisterTheme(bar, "BackgroundColor3", "accent")

				local nameTxt = self:Create("TextLabel", {
					Position = UDim2.fromOffset(7, 0),
					Size = UDim2.new(1, -76, 1, 0),
					BackgroundTransparency = 1,
					Text = plr.Name,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextSize = self.ThemeSettings.TextSize,
				}, rowBtn)
				self:RegisterFontTarget(nameTxt)

				local badgeTxt = self:Create("TextLabel", {
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -6, 0, 0),
					Size = UDim2.fromOffset(64, 19),
					BackgroundTransparency = 1,
					TextXAlignment = Enum.TextXAlignment.Right,
					TextSize = 11,
				}, rowBtn)
				self:RegisterFontTarget(badgeTxt)

				rowBtn.MouseButton1Click:Connect(function()
					selectedPlayer = plr
					refreshPlayers()
				end)

				row = fadeRow
				row.Button, row.Name, row.Badge, row.Bar = rowBtn, nameTxt, badgeTxt, bar
				rows[plr] = row
			end

			local isSel = (selectedPlayer == plr)
			local rel = (plr == LocalPlayer) and "you" or self:GetPlayerRelation(plr)
			local badgeCol = self.Theme["separator"]
			if rel == "priority" then
				local prioOpt = self.Options["OverwritePriorityCP"]
				badgeCol = (prioOpt and prioOpt.Value) or Color3.fromRGB(235, 95, 95)
			elseif rel == "whitelist" then
				local frOpt = self.Options["OverwriteFriendlyCP"]
				badgeCol = (frOpt and frOpt.Value) or Color3.fromRGB(95, 220, 130)
			elseif rel == "you" then
				badgeCol = self.Theme["accent"]
			end

			row.Root.LayoutOrder = order
			row.Button.BackgroundColor3 = self.Theme["active tab top"]
			row.Name.TextColor3 = isSel and self.Theme["accent"] or self.Theme["active text"]
			row.Badge.Text = rel
			row.Badge.TextColor3 = badgeCol
			row.Bar.Visible = isSel
			self:SetFadeBase(shell, row.Button, "BackgroundTransparency", isSel and 0.55 or 1)

			local matchText = string.lower(plr.Name .. " " .. plr.DisplayName)
			self:SetRowShown(row, query == "" or matchText:find(query, 1, true) ~= nil)
		end
		for plr, row in pairs(rows) do
			if not present[plr] then
				rows[plr] = nil
				row.Dead = true
				self:SetRowShown(row, false)
			end
		end
	end

	self.SelectPlayerRow = function(plr)
		selectedPlayer = plr
		searchBox:Set("", true)
		searchQuery = ""
		refreshPlayers()
	end

	sec:Button({
		Name = "Priority",
		Callback = function()
			if not selectedPlayer or selectedPlayer == LocalPlayer then
				return
			end
			local cur = self:GetPlayerRelation(selectedPlayer)
			local nextRel = (cur == "priority") and "neutral" or "priority"
			self.PlayerRelations[selectedPlayer.UserId] = nextRel
			self.Priorities[selectedPlayer.Name] = (nextRel == "priority") and true or nil
			self.Friendlies[selectedPlayer.Name] = (nextRel == "whitelist") and true or nil
			refreshPlayers()
			if self.OnPlayerAction then
				task.spawn(self.OnPlayerAction, "relation", selectedPlayer, nextRel)
			end
		end,
	}):Button({
		Name = "Whitelist",
		Callback = function()
			if not selectedPlayer or selectedPlayer == LocalPlayer then
				return
			end
			local cur = self:GetPlayerRelation(selectedPlayer)
			local nextRel = (cur == "whitelist") and "neutral" or "whitelist"
			self.PlayerRelations[selectedPlayer.UserId] = nextRel
			self.Friendlies[selectedPlayer.Name] = (nextRel == "whitelist") and true or nil
			self.Priorities[selectedPlayer.Name] = (nextRel == "priority") and true or nil
			refreshPlayers()
			if self.OnPlayerAction then
				task.spawn(self.OnPlayerAction, "relation", selectedPlayer, nextRel)
			end
		end,
	})

	local spectateRow
	local function stopSpectating(silent)
		if not self._SpectatingPlayer then
			return
		end
		local prev = self._SpectatingPlayer
		self._SpectatingPlayer = nil
		self:RestoreCamera()
		if self._SpectateButtons then
			for _, sb in ipairs(self._SpectateButtons) do
				sb:SetText("Spectate")
			end
		elseif spectateRow then
			spectateRow:SetText("Spectate")
		end
		if self.OnPlayerAction then
			task.spawn(self.OnPlayerAction, "unspectate", prev)
		end
		if not silent then
			self:Notify({ Title = self.Name, Description = "stopped spectating", Duration = 2.2 })
		end
	end

	local function toggleSpectate()
		if self._SpectatingPlayer then
			stopSpectating(false)
			return
		end
		if not selectedPlayer or selectedPlayer == LocalPlayer then
			self:Notify({ Title = self.Name, Description = "select a player to spectate", Duration = 2.2 })
			return
		end
		self._SpectatingPlayer = selectedPlayer
		if self._SpectateButtons then
			for _, sb in ipairs(self._SpectateButtons) do
				sb:SetText("Unspectate")
			end
		else
			spectateRow:SetText("Unspectate")
		end
		self:Notify({ Title = self.Name, Description = "spectating: " .. selectedPlayer.Name, Duration = 2.2 })
		if self.OnPlayerAction then
			task.spawn(self.OnPlayerAction, "spectate", selectedPlayer)
		end
	end

	self.SpectatePlayer = function(plr)
		local same = self._SpectatingPlayer == plr
		stopSpectating(not same)
		if not same then
			selectedPlayer = plr
			refreshPlayers()
			toggleSpectate()
		end
	end

	spectateRow = sec:Button({
		Name = "Spectate",
		Callback = toggleSpectate,
	}):Button({
		Name = "Copy UserID",
		Callback = function()
			if selectedPlayer then
				if type(setclipboard) == "function" then
					pcall(setclipboard, tostring(selectedPlayer.UserId))
				end
				self:Notify({ Title = self.Name, Description = "copied id: " .. tostring(selectedPlayer.UserId), Duration = 2.5 })
			end
		end,
	})

	self._SpectateButtons = self._SpectateButtons or {}
	table.insert(self._SpectateButtons, spectateRow)
	if self._SpectatingPlayer then
		spectateRow:SetText("Unspectate")
	end

	self:AddConnection(Players.PlayerAdded, refreshPlayers)
	self:AddConnection(Players.PlayerRemoving, function(plr)
		if self._SpectatingPlayer == plr then
			stopSpectating(false)
		end
		if selectedPlayer == plr then
			selectedPlayer = nil
		end
		refreshPlayers()
	end)

	self.RefreshPlayersWindow = refreshPlayers
	refreshPlayers()
	self.PlayersWindow = shell
	return shell
end

function Library:AddModerator(entry, roleOverride)
	local item
	if typeof(entry) == "Instance" and entry:IsA("Player") then
		item = {
			Player = entry,
			Name = entry.Name,
			DisplayName = entry.DisplayName,
			UserId = entry.UserId,
			Role = tostring(roleOverride or "mod"),
		}
	elseif type(entry) == "table" then
		local plr = entry.Player
		item = {
			Player = plr,
			Name = tostring(entry.Name or (plr and plr.Name) or "unknown"),
			DisplayName = tostring(entry.DisplayName or (plr and plr.DisplayName) or entry.Name or ""),
			UserId = tonumber(entry.UserId or (plr and plr.UserId)) or 0,
			Role = tostring(roleOverride or entry.Role or "mod"),
		}
	else
		return nil
	end
	local lowerName = string.lower(item.Name)
	for i, existing in ipairs(self.Moderators) do
		if (item.UserId ~= 0 and existing.UserId == item.UserId) or string.lower(existing.Name) == lowerName then
			self.Moderators[i] = item
			if self.RefreshModList then
				self.RefreshModList()
			end
			return item
		end
	end
	table.insert(self.Moderators, item)
	if self.RefreshModList then
		self.RefreshModList()
	end
	return item
end

function Library:RemoveModerator(target)
	local targetId = nil
	local targetName = nil
	if typeof(target) == "Instance" and target:IsA("Player") then
		targetId = target.UserId
		targetName = string.lower(target.Name)
	elseif type(target) == "number" then
		targetId = target
	elseif type(target) == "string" then
		targetName = string.lower(target)
	end
	local changed = false
	for i = #self.Moderators, 1, -1 do
		local m = self.Moderators[i]
		if (targetId and m.UserId == targetId) or (targetName and string.lower(m.Name) == targetName) then
			table.remove(self.Moderators, i)
			changed = true
		end
	end
	if changed and self.RefreshModList then
		self.RefreshModList()
	end
	return changed
end

function Library:ClearModerators()
	table.clear(self.Moderators)
	if self.RefreshModList then
		self.RefreshModList()
	end
end

function Library:SetModerators(list)
	table.clear(self.Moderators)
	for _, entry in ipairs(list or {}) do
		self:AddModerator(entry)
	end
	if self.RefreshModList then
		self.RefreshModList()
	end
end

function Library:CreateModListWindow()
	if self.ModListWindow then
		return self.ModListWindow
	end
	self:InitRoot()

	local width = 186
	local shell = self:CreateWindowShell({
		Name = "ModListWindow",
		Title = "moderators",
		Size = Vector2.new(width, 72),
		Position = Vector2.new(16, math.max(204, GuiInset + 204)),
		DefaultOpen = self.ThemeSettings.ModListVisible,
		ZIndex = 15,
		OnStateChanged = function(open)
			self.ThemeSettings.ModListVisible = open
			if self.DeckSyncState then
				self.DeckSyncState("mod list", open)
			end
		end,
	})

	local listHolder = self:Create("Frame", {
		Position = UDim2.fromOffset(7, 5),
		Size = UDim2.new(1, -14, 1, -10),
		BackgroundTransparency = 1,
		ZIndex = 17,
	}, shell.Content)

	self:Create("UIListLayout", {
		Padding = UDim.new(0, 2),
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, listHolder)

	local function refreshMods()
		if not listHolder or not listHolder.Parent then
			return
		end
		for _, ch in ipairs(listHolder:GetChildren()) do
			if ch:IsA("GuiObject") then
				ch:Destroy()
			end
		end

		local count = 0
		for _, mod in ipairs(self.Moderators) do
			count += 1
			local row = self:Create("Frame", {
				Size = UDim2.new(1, 0, 0, 15),
				BackgroundTransparency = 1,
				LayoutOrder = count,
				ZIndex = 18,
			}, listHolder)

			local nameLbl = self:Create("TextLabel", {
				Size = UDim2.new(1, -56, 1, 0),
				BackgroundTransparency = 1,
				Text = tostring(mod.Name or "unknown"),
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextSize = self.ThemeSettings.TextSize,
				TextColor3 = self.Theme["active text"],
				ZIndex = 18,
			}, row)
			self:RegisterFontTarget(nameLbl)

			local roleStr = tostring(mod.Role or "mod")
			local roleLower = string.lower(roleStr)
			local roleCol = self.Theme["accent"]
			if roleLower:find("holder") then
				roleCol = Color3.fromRGB(255, 255, 50)
			elseif roleLower:find("co%-founder") or roleLower:find("owner") or roleLower:find("admin") then
				roleCol = Color3.fromRGB(255, 100, 100)
			elseif roleLower:find("dev") then
				roleCol = Color3.fromRGB(255, 150, 150)
			elseif roleLower:find("contrib") or roleLower:find("helper") then
				roleCol = Color3.fromRGB(150, 255, 150)
			elseif roleLower:find("tester") or roleLower:find("mod") or roleLower:find("staff") then
				roleCol = Color3.fromRGB(150, 150, 255)
			end

			local roleLbl = self:Create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.fromScale(1, 0),
				Size = UDim2.new(0, 54, 1, 0),
				BackgroundTransparency = 1,
				Text = roleStr,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextSize = self.ThemeSettings.TextSize,
				TextColor3 = roleCol,
				ZIndex = 18,
			}, row)
			self:RegisterFontTarget(roleLbl)
		end

		if count == 0 then
			local emptyLbl = self:Create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 15),
				BackgroundTransparency = 1,
				Text = "no moderators",
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = self.ThemeSettings.TextSize,
				TextColor3 = self.Theme["separator"],
				ZIndex = 18,
			}, listHolder)
			self:RegisterFontTarget(emptyLbl)
			count = 1
		end

		local newH = count * 17 + 55
		shell.Size = Vector2.new(width, newH)
		shell.Frame.Size = UDim2.fromOffset(width, newH)
	end

	self.RefreshModList = refreshMods

	table.insert(self.ThemeRegistry, {
		Object = shell.Frame,
		Property = "BorderSizePixel",
		Key = function()
			refreshMods()
			return 0
		end,
	})

	refreshMods()
	if self.DeckSyncState then
		self.DeckSyncState("mod list", shell.IsOpen)
	end
	self.ModListWindow = shell
	return shell
end

function Library:SetModListVisible(state)
	self.ThemeSettings.ModListVisible = not not state
	if self.ModListWindow then
		self.ModListWindow:SetVisible(self.ThemeSettings.ModListVisible)
	end
end

function Library:BuildFinderStatsCard(parent, shell, zBase)
	zBase = zBase or 17
	local root = self:Create("Frame", {
		Name = "FinderStatsBody",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, 164),
		BackgroundTransparency = 1,
		ZIndex = zBase,
	}, parent)

	local statusOuter, statusInner, statusFill = self:CreateBox(root, {
		Name = "StatusBanner",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, 24),
		TopKey = "child top",
		BottomKey = "child bottom",
		ZIndex = zBase + 1,
	})
	self:RegisterFade(shell, statusOuter, "well")
	self:RegisterFade(shell, statusInner, "well")
	self:RegisterFade(shell, statusFill, "well")

	local statusDot = self:Create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 7, 0.5, 0),
		Size = UDim2.fromOffset(5, 5),
		BackgroundColor3 = self.Theme["accent"],
		BorderSizePixel = 0,
		ZIndex = zBase + 3,
	}, statusFill)
	self:Create("UICorner", { CornerRadius = UDim.new(1, 0) }, statusDot)
	self:RegisterTheme(statusDot, "BackgroundColor3", "accent")
	self:RegisterFade(shell, statusDot, "content")

	local statusLbl = self:Create("TextLabel", {
		Position = UDim2.fromOffset(17, 0),
		Size = UDim2.new(1, -24, 1, 0),
		BackgroundTransparency = 1,
		Text = "idle",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextSize = self.ThemeSettings.TextSize,
		ZIndex = zBase + 2,
	}, statusFill)
	self:RegisterTheme(statusLbl, "TextColor3", "active text")
	self:RegisterFontTarget(statusLbl)
	self:RegisterFade(shell, statusLbl, "content")

	local kpiRow = self:Create("Frame", {
		Name = "KpiStrip",
		Position = UDim2.fromOffset(0, 30),
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundTransparency = 1,
		ZIndex = zBase + 1,
	}, root)

	local function makeKpiCard(idx, titleTxt, defaultVal, valThemeKey)
		local colW = (1 / 3)
		local leftOff = (idx == 1) and 0 or ((idx == 2) and 2 or 4)
		local cardOuter, cardInner, cardFill = self:CreateBox(kpiRow, {
			Name = "Kpi_" .. titleTxt,
			Position = UDim2.new(colW * (idx - 1), leftOff, 0, 0),
			Size = UDim2.new(colW, -4, 1, 0),
			TopKey = "tab top",
			BottomKey = "tab bottom",
			ZIndex = zBase + 1,
		})
		self:RegisterFade(shell, cardOuter, "well")
		self:RegisterFade(shell, cardInner, "well")
		self:RegisterFade(shell, cardFill, "well")

		local kTitle = self:Create("TextLabel", {
			Position = UDim2.fromOffset(0, 3),
			Size = UDim2.new(1, 0, 0, 11),
			BackgroundTransparency = 1,
			Text = titleTxt,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = math.max(9, self.ThemeSettings.TextSize - 2),
			ZIndex = zBase + 2,
		}, cardFill)
		self:RegisterTheme(kTitle, "TextColor3", "body text")
		self:RegisterFontTarget(kTitle)
		self:RegisterFade(shell, kTitle, "content")

		local kVal = self:Create("TextLabel", {
			Position = UDim2.fromOffset(0, 15),
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = defaultVal,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = self.ThemeSettings.TextSize + 1,
			ZIndex = zBase + 2,
		}, cardFill)
		self:RegisterTheme(kVal, "TextColor3", valThemeKey or "active text")
		self:RegisterFontTarget(kVal)
		self:RegisterFade(shell, kVal, "content")
		return kVal
	end

	local hopsValLbl = makeKpiCard(1, "hops", "0", "accent")
	local foundValLbl = makeKpiCard(2, "found", "0", "active text")
	local elapsedValLbl = makeKpiCard(3, "elapsed", "00:00:00", "active text")

	local detailOuter, detailInner, detailFill = self:CreateBox(root, {
		Name = "DetailWell",
		Position = UDim2.fromOffset(0, 74),
		Size = UDim2.new(1, 0, 0, 58),
		TopKey = "child top",
		BottomKey = "child bottom",
		ZIndex = zBase + 1,
	})
	self:RegisterFade(shell, detailOuter, "well")
	self:RegisterFade(shell, detailInner, "well")
	self:RegisterFade(shell, detailFill, "well")

	local function makeDetailRow(yOff, keyTxt, initVal)
		local kLbl = self:Create("TextLabel", {
			Position = UDim2.fromOffset(7, yOff),
			Size = UDim2.fromOffset(66, 15),
			BackgroundTransparency = 1,
			Text = keyTxt,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = self.ThemeSettings.TextSize,
			ZIndex = zBase + 2,
		}, detailFill)
		self:RegisterTheme(kLbl, "TextColor3", "body text")
		self:RegisterFontTarget(kLbl)
		self:RegisterFade(shell, kLbl, "content")

		local vLbl = self:Create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -7, 0, yOff),
			Size = UDim2.new(1, -78, 0, 15),
			BackgroundTransparency = 1,
			Text = initVal,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextSize = self.ThemeSettings.TextSize,
			ZIndex = zBase + 2,
		}, detailFill)
		self:RegisterTheme(vLbl, "TextColor3", "active text")
		self:RegisterFontTarget(vLbl)
		self:RegisterFade(shell, vLbl, "content")
		return vLbl, kLbl
	end

	local rateValLbl = makeDetailRow(4, "hop rate", "0.0 / hr")
	local serverValLbl = makeDetailRow(20, "server", "0 players")
	local filterValLbl, filterKeyLbl = makeDetailRow(36, "species", "bear, bison, gator")

	local targetOuter, targetInner, targetFill = self:CreateBox(root, {
		Name = "TargetWell",
		Position = UDim2.fromOffset(0, 138),
		Size = UDim2.new(1, 0, 0, 26),
		TopKey = "tab top",
		BottomKey = "tab bottom",
		ZIndex = zBase + 1,
	})
	self:RegisterFade(shell, targetOuter, "well")
	self:RegisterFade(shell, targetInner, "well")
	self:RegisterFade(shell, targetFill, "well")

	local targetStripe = self:Create("Frame", {
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(0, 2, 1, 0),
		BorderSizePixel = 0,
		ZIndex = zBase + 2,
	}, targetFill)
	self:RegisterTheme(targetStripe, "BackgroundColor3", "accent")
	self:RegisterFade(shell, targetStripe, "content")

	local targetKeyLbl = self:Create("TextLabel", {
		Position = UDim2.fromOffset(8, 0),
		Size = UDim2.new(0, 42, 1, 0),
		BackgroundTransparency = 1,
		Text = "target",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextSize = self.ThemeSettings.TextSize,
		ZIndex = zBase + 2,
	}, targetFill)
	self:RegisterTheme(targetKeyLbl, "TextColor3", "body text")
	self:RegisterFontTarget(targetKeyLbl)
	self:RegisterFade(shell, targetKeyLbl, "content")

	local targetValLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -7, 0, 0),
		Size = UDim2.new(1, -56, 1, 0),
		BackgroundTransparency = 1,
		Text = "none in server",
		TextXAlignment = Enum.TextXAlignment.Right,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextSize = self.ThemeSettings.TextSize,
		ZIndex = zBase + 2,
	}, targetFill)
	self:RegisterTheme(targetValLbl, "TextColor3", "separator")
	self:RegisterFontTarget(targetValLbl)
	self:RegisterFade(shell, targetValLbl, "content")

	return {
		FilterKey = filterKeyLbl,
		TargetKey = targetKeyLbl,
		Status = statusLbl,
		Hops = hopsValLbl,
		Found = foundValLbl,
		Elapsed = elapsedValLbl,
		Rate = rateValLbl,
		Server = serverValLbl,
		Filter = filterValLbl,
		Target = targetValLbl,
		Cache = {},
	}
end

function Library:CreateLegendaryFinderWindow(opts)
	opts = opts or {}
	self:InitRoot()

	local width, height = 256, 223
	local vp = self:GetViewportSize()
	local minY = math.max(52, GuiInset + 48)
	local startPos = opts.Position
	if typeof(startPos) == "Vector2" then
		startPos = Vector2.new(
			math.clamp(math.floor(startPos.X + 0.5), 6, math.max(6, vp.X - width - 6)),
			math.clamp(math.floor(startPos.Y + 0.5), 6, math.max(6, vp.Y - height - 6))
		)
	else
		local defaultY = math.clamp(math.floor((vp.Y - height) * 0.5) + 34, minY, math.max(minY, vp.Y - height - 16))
		startPos = Vector2.new(16, defaultY)
	end

	if self.LegendaryFinderWindow and self.LegendaryFinderWindow.Frame and self.LegendaryFinderWindow.Frame.Parent then
		local existing = self.LegendaryFinderWindow
		if opts.OnMoved then
			existing._UserOnMoved = opts.OnMoved
		end
		if opts.OnStateChanged then
			existing._UserOnStateChanged = opts.OnStateChanged
		end
		if typeof(opts.Position) == "Vector2" then
			existing._BasePos = startPos
			existing.Frame.Position = UDim2.fromOffset(startPos.X, startPos.Y)
		end
		return existing
	end

	local shell
	shell = self:CreateWindowShell({
		Name = "LegendaryFinderWindow",
		Title = "finder tracker",
		RightText = "active",
		Size = Vector2.new(width, height),
		Position = startPos,
		DefaultOpen = opts.DefaultOpen ~= false,
		SlideOffset = 6,
		ZIndex = 16,
		OnMoved = function(pos)
			if shell and shell._UserOnMoved then
				pcall(shell._UserOnMoved, pos)
			end
		end,
		OnDragStart = function()
			local dt = self._FinderTrackerDock
			if dt and not dt.IsDocked() then
				dt.SetSnapPreview(dt.IsInSnapZone(shell._BasePos), true)
			end
		end,
		OnDragStep = function(pos)
			local dt = self._FinderTrackerDock
			if dt and not dt.IsDocked() then
				local inZone = dt.IsInSnapZone(pos)
				dt.SetSnapPreview(inZone, true)
				if shell._FinderParts and shell._FinderParts.RightTitle then
					shell._FinderParts.RightTitle.Text = inZone and "snap" or (shell._FinderParts.Cache.badge or "active")
				end
			end
		end,
		OnDragEnd = function(finalPos)
			local dt = self._FinderTrackerDock
			if dt then
				local inZone = (not dt.IsDocked()) and dt.IsInSnapZone(finalPos)
				dt.SetSnapPreview(false, false)
				if inZone then
					dt:SetDocked(true, false)
					return
				end
			end
			if shell._FinderParts and shell._FinderParts.RightTitle then
				shell._FinderParts.RightTitle.Text = shell._FinderParts.Cache.badge or "active"
			end
		end,
		OnStateChanged = function(open)
			if self.DeckSyncState then
				self.DeckSyncState("legendary", open)
			end
			if shell and shell._UserOnStateChanged then
				pcall(shell._UserOnStateChanged, open)
			end
		end,
	})
	shell._UserOnMoved = opts.OnMoved
	shell._UserOnStateChanged = opts.OnStateChanged

	local holder = self:Create("Frame", {
		Name = "FinderBodyMargin",
		Position = UDim2.fromOffset(7, 7),
		Size = UDim2.new(1, -14, 1, -14),
		BackgroundTransparency = 1,
		ZIndex = 17,
	}, shell.Content)

	local parts = self:BuildFinderStatsCard(holder, shell, 17)
	local hdrFrame = shell.Fill and shell.Fill:FindFirstChild("Header")
	parts.RightTitle = hdrFrame and hdrFrame:FindFirstChild("RightTitle")
	parts.Title = hdrFrame and hdrFrame:FindFirstChild("Title")
	shell._FinderParts = parts

	self._FinderStatViews = self._FinderStatViews or {}
	table.insert(self._FinderStatViews, parts)

	self.LegendaryFinderWindow = shell
	if self._LastFinderStatsData then
		self:UpdateLegendaryFinderStats(self._LastFinderStatsData)
	end
	if self.DeckSyncState then
		self.DeckSyncState("legendary", shell.IsOpen)
	end
	return shell
end

function Library:SetFinderTrackerDocked(docked, silent)
	if self._FinderTrackerDock and self._FinderTrackerDock.SetDocked then
		self._FinderTrackerDock:SetDocked(docked, silent)
	end
end

function Library:SetLegendaryFinderActive(active, opts)
	local want = not not active
	opts = opts or {}
	local hasDockBtn = opts.ShowDockButton ~= false and want
	if want then
		local shell = self:CreateLegendaryFinderWindow({
			Position = opts.Position,
			DefaultOpen = false,
			OnMoved = opts.OnMoved,
			OnStateChanged = opts.OnStateChanged,
		})
		if hasDockBtn then
			if self.SetDeckDynamicButton then
				self.SetDeckDynamicButton("legendary", true, {
					Label = opts.Label or "finder",
					LayoutOrder = 20,
					OnClick = function()
						if self.OnFinderDeckButtonClick then
							self.OnFinderDeckButtonClick()
						elseif self.LegendaryFinderWindow then
							self.LegendaryFinderWindow:Toggle()
						end
					end,
				})
			else
				self._DeckDynamicPending = self._DeckDynamicPending or {}
				self._DeckDynamicPending["legendary"] = {
					Visible = true,
					Opts = {
						Label = opts.Label or "finder",
						LayoutOrder = 20,
						OnClick = function()
							if self.OnFinderDeckButtonClick then
								self.OnFinderDeckButtonClick()
							elseif self.LegendaryFinderWindow then
								self.LegendaryFinderWindow:Toggle()
							end
						end,
					},
				}
			end
		elseif self.SetDeckDynamicButton then
			self.SetDeckDynamicButton("legendary", false)
		elseif self._DeckDynamicPending then
			self._DeckDynamicPending["legendary"] = nil
		end
		local wantOpen = (opts.Open ~= false)
		if shell then
			shell:SetVisible(wantOpen)
		end
		if self.DeckSyncState then
			self.DeckSyncState("legendary", wantOpen)
		end
	else
		if self.LegendaryFinderWindow then
			self.LegendaryFinderWindow:SetVisible(false)
		end
		if self.SetDeckDynamicButton then
			self.SetDeckDynamicButton("legendary", false)
		elseif self._DeckDynamicPending then
			self._DeckDynamicPending["legendary"] = nil
		end
	end
end

function Library:UpdateLegendaryFinderStats(data)
	if type(data) ~= "table" then
		return
	end
	self._LastFinderStatsData = data
	local views = self._FinderStatViews
	if not views then
		return
	end
	for idx = #views, 1, -1 do
		local p = views[idx]
		if not (p and p.Status and p.Status.Parent) then
			table.remove(views, idx)
		else
			local c = p.Cache
			local function setText(lbl, key, val)
				if not lbl or val == nil then
					return
				end
				local s = tostring(val)
				if c[key] ~= s then
					c[key] = s
					lbl.Text = s
				end
			end
			setText(p.Status, "status", data.Status)
			setText(p.Hops, "hops", data.Hops)
			setText(p.Found, "found", data.Found)
			setText(p.Elapsed, "elapsed", data.Elapsed)
			setText(p.Rate, "rate", data.Rate)
			setText(p.Server, "server", data.Server)
			setText(p.Filter, "filter", data.Filter)
			setText(p.Target, "target", data.Target)
			setText(p.RightTitle, "badge", data.Badge)
			if type(p.SetTitle) == "function" and data.Title ~= nil then
				local s = tostring(data.Title)
				if c.title ~= s then
					c.title = s
					p.SetTitle(s)
				end
			else
				setText(p.Title, "title", data.Title)
			end
			setText(p.FilterKey, "filterKey", data.FilterKey)
			setText(p.TargetKey, "targetKey", data.TargetKey)
			if data.HasTarget ~= nil and c.hasTarget ~= data.HasTarget then
				c.hasTarget = data.HasTarget
				p.Target.TextColor3 = data.HasTarget and self.Theme["accent"] or self.Theme["separator"]
			end
		end
	end
end

function Library:BuildRagebotHudCard(parent, shell, zBase)
	zBase = zBase or 17
	local root = self:Create("Frame", {
		Name = "RbHudCard",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = zBase,
	}, parent)

	local vpOuter, vpInner, vpFill = self:CreateBox(root, {
		Name = "RbPreviewWell",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(94, 128),
		TopKey = "child top",
		BottomKey = "child bottom",
		ClipsDescendants = true,
		ZIndex = zBase + 1,
	})
	self:RegisterFade(shell, vpOuter, "well")
	self:RegisterFade(shell, vpInner, "well")
	self:RegisterFade(shell, vpFill, "well")

	local vpTopLine = self:Create("Frame", {
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = zBase + 3,
	}, vpFill)
	local vpTopGrad = self:Create("UIGradient", { Rotation = 0 }, vpTopLine)
	self:RegisterGradient(vpTopGrad, "accent", function(t)
		return t["inner border"]:Lerp(t["accent"], 0.45)
	end)
	self:RegisterFade(shell, vpTopLine, "content")

	local vpFrame = self:Create("ViewportFrame", {
		Name = "TargetModelViewport",
		Position = UDim2.fromOffset(0, 1),
		Size = UDim2.new(1, 0, 1, -1),
		ClipsDescendants = true,
		BackgroundTransparency = 1,
		Ambient = Color3.fromRGB(220, 224, 234),
		LightColor = Color3.fromRGB(255, 255, 255),
		LightDirection = Vector3.new(-0.35, -0.75, -0.55),
		ZIndex = zBase + 2,
	}, vpFill)
	local worldModel = self:Create("WorldModel", { Name = "TargetWorld" }, vpFrame)
	local cam = self:Create("Camera", { FieldOfView = 42 }, vpFrame)
	vpFrame.CurrentCamera = cam

	local emptyLbl = self:Create("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "no target",
		TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
		ZIndex = zBase + 4,
	}, vpFill)
	self:RegisterTheme(emptyLbl, "TextColor3", "separator")
	self:RegisterFontTarget(emptyLbl)
	self:RegisterFade(shell, emptyLbl, "content")

	local rightCol = self:Create("Frame", {
		Name = "RbTelemetryCol",
		Position = UDim2.fromOffset(100, 0),
		Size = UDim2.new(1, -100, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = zBase,
	}, root)

	local idOuter, idInner, idFill = self:CreateBox(rightCol, {
		Name = "IdentityWell",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, 40),
		TopKey = "tab top",
		BottomKey = "tab bottom",
		ClipsDescendants = true,
		ZIndex = zBase + 1,
	})
	self:RegisterFade(shell, idOuter, "well")
	self:RegisterFade(shell, idInner, "well")
	self:RegisterFade(shell, idFill, "well")

	local idStripe = self:Create("Frame", {
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(0, 2, 1, 0),
		BorderSizePixel = 0,
		ZIndex = zBase + 2,
	}, idFill)
	self:RegisterTheme(idStripe, "BackgroundColor3", "accent")
	self:RegisterFade(shell, idStripe, "content")

	local nameLbl = self:Create("TextLabel", {
		Position = UDim2.fromOffset(7, 3),
		Size = UDim2.new(1, -58, 0, 14),
		BackgroundTransparency = 1,
		Text = "scanning...",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextSize = self.ThemeSettings.TextSize,
		ZIndex = zBase + 2,
	}, idFill)
	self:RegisterTheme(nameLbl, "TextColor3", "active text")
	self:RegisterFontTarget(nameLbl)
	self:RegisterFade(shell, nameLbl, "content")

	local distLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -6, 0, 3),
		Size = UDim2.fromOffset(46, 14),
		BackgroundTransparency = 1,
		Text = "--",
		TextXAlignment = Enum.TextXAlignment.Right,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
		ZIndex = zBase + 2,
	}, idFill)
	self:RegisterTheme(distLbl, "TextColor3", "body text")
	self:RegisterFontTarget(distLbl)
	self:RegisterFade(shell, distLbl, "content")

	local hpTextLbl = self:Create("TextLabel", {
		Position = UDim2.fromOffset(7, 17),
		Size = UDim2.new(1, -13, 0, 11),
		BackgroundTransparency = 1,
		Text = "hp -- / --",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
		ZIndex = zBase + 2,
	}, idFill)
	self:RegisterTheme(hpTextLbl, "TextColor3", "body text")
	self:RegisterFontTarget(hpTextLbl)
	self:RegisterFade(shell, hpTextLbl, "content")

	local hpBarBg = self:Create("Frame", {
		Position = UDim2.fromOffset(7, 30),
		Size = UDim2.new(1, -13, 0, 3),
		BorderSizePixel = 0,
		ZIndex = zBase + 2,
	}, idFill)
	self:RegisterTheme(hpBarBg, "BackgroundColor3", "inner border")
	self:RegisterFade(shell, hpBarBg, "content")

	local hpBarFill = self:Create("Frame", {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Color3.fromRGB(98, 222, 136),
		BorderSizePixel = 0,
		ZIndex = zBase + 3,
	}, hpBarBg)
	self:RegisterFade(shell, hpBarFill, "content")

	local detOuter, detInner, detFill = self:CreateBox(rightCol, {
		Name = "DetailWell",
		Position = UDim2.fromOffset(0, 45),
		Size = UDim2.new(1, 0, 0, 56),
		TopKey = "child top",
		BottomKey = "child bottom",
		ClipsDescendants = true,
		ZIndex = zBase + 1,
	})
	self:RegisterFade(shell, detOuter, "well")
	self:RegisterFade(shell, detInner, "well")
	self:RegisterFade(shell, detFill, "well")

	local function makeRow(yOff, keyTxt, initVal)
		local kLbl = self:Create("TextLabel", {
			Position = UDim2.fromOffset(7, yOff),
			Size = UDim2.fromOffset(48, 15),
			BackgroundTransparency = 1,
			Text = keyTxt,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
			ZIndex = zBase + 2,
		}, detFill)
		self:RegisterTheme(kLbl, "TextColor3", "body text")
		self:RegisterFontTarget(kLbl)
		self:RegisterFade(shell, kLbl, "content")

		local vLbl = self:Create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -6, 0, yOff),
			Size = UDim2.new(1, -62, 0, 15),
			BackgroundTransparency = 1,
			Text = initVal,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
			ZIndex = zBase + 2,
		}, detFill)
		self:RegisterTheme(vLbl, "TextColor3", "active text")
		self:RegisterFontTarget(vLbl)
		self:RegisterFade(shell, vLbl, "content")
		return vLbl
	end

	local wepValLbl = makeRow(2, "weapon", "none")
	local hitboxValLbl = makeRow(18, "hitbox", "none")
	local originValLbl = makeRow(34, "origin", "idle")

	local stOuter, stInner, stFill = self:CreateBox(rightCol, {
		Name = "StatusWell",
		Position = UDim2.fromOffset(0, 106),
		Size = UDim2.new(1, 0, 0, 22),
		TopKey = "tab top",
		BottomKey = "tab bottom",
		ClipsDescendants = true,
		ZIndex = zBase + 1,
	})
	self:RegisterFade(shell, stOuter, "well")
	self:RegisterFade(shell, stInner, "well")
	self:RegisterFade(shell, stFill, "well")

	local stKeyLbl = self:Create("TextLabel", {
		Position = UDim2.fromOffset(7, 0),
		Size = UDim2.new(0, 52, 1, 0),
		BackgroundTransparency = 1,
		Text = "thinking",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
		ZIndex = zBase + 2,
	}, stFill)
	self:RegisterTheme(stKeyLbl, "TextColor3", "body text")
	self:RegisterFontTarget(stKeyLbl)
	self:RegisterFade(shell, stKeyLbl, "content")

	local stValLbl = self:Create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -6, 0, 0),
		Size = UDim2.new(1, -66, 1, 0),
		BackgroundTransparency = 1,
		Text = "idle",
		TextXAlignment = Enum.TextXAlignment.Right,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextSize = math.max(10, self.ThemeSettings.TextSize - 1),
		ZIndex = zBase + 2,
	}, stFill)
	self:RegisterTheme(stValLbl, "TextColor3", "accent")
	self:RegisterFontTarget(stValLbl)
	self:RegisterFade(shell, stValLbl, "content")

	return {
		Viewport = vpFrame,
		WorldModel = worldModel,
		Camera = cam,
		EmptyLabel = emptyLbl,
		Name = nameLbl,
		Distance = distLbl,
		HealthText = hpTextLbl,
		HealthFill = hpBarFill,
		Weapon = wepValLbl,
		Hitbox = hitboxValLbl,
		Origin = originValLbl,
		Status = stValLbl,
		_ModelRef = nil,
		_EquipSig = nil,
		_CamDist = 6.5,
		_SpinYaw = 0.45,
		_HasModel = false,
		Cache = {},
	}
end

function Library:CreateRagebotHudWindow(opts)
	opts = opts or {}
	self:InitRoot()

	local width, height = 294, 189
	local vp = self:GetViewportSize()
	local minY = math.max(52, GuiInset + 48)
	local startPos = opts.Position
	if typeof(startPos) == "Vector2" then
		startPos = Vector2.new(
			math.clamp(math.floor(startPos.X + 0.5), 6, math.max(6, vp.X - width - 6)),
			math.clamp(math.floor(startPos.Y + 0.5), 6, math.max(6, vp.Y - height - 6))
		)
	else
		local defaultX = math.clamp(vp.X - width - 20, 12, math.max(12, vp.X - width - 12))
		local defaultY = math.clamp(math.floor((vp.Y - height) * 0.5) - 40, minY, math.max(minY, vp.Y - height - 16))
		startPos = Vector2.new(defaultX, defaultY)
	end

	if self.RagebotHudWindow and self.RagebotHudWindow.Frame and self.RagebotHudWindow.Frame.Parent then
		local existing = self.RagebotHudWindow
		if opts.OnMoved then existing._UserOnMoved = opts.OnMoved end
		if opts.OnStateChanged then existing._UserOnStateChanged = opts.OnStateChanged end
		if typeof(opts.Position) == "Vector2" then
			existing._BasePos = startPos
			existing.Frame.Position = UDim2.fromOffset(startPos.X, startPos.Y)
		end
		return existing
	end

	local shell
	shell = self:CreateWindowShell({
		Name = "RagebotHudWindow",
		Title = "ragebot target",
		RightText = "idle",
		Size = Vector2.new(width, height),
		Position = startPos,
		DefaultOpen = opts.DefaultOpen ~= false,
		SlideOffset = 6,
		ZIndex = 16,
		OnMoved = function(pos)
			if shell and shell._UserOnMoved then
				pcall(shell._UserOnMoved, pos)
			end
		end,
		OnStateChanged = function(open)
			if self.DeckSyncState then
				self.DeckSyncState("rbot_hud", open)
			end
			if shell and shell._UserOnStateChanged then
				pcall(shell._UserOnStateChanged, open)
			end
		end,
	})
	shell._UserOnMoved = opts.OnMoved
	shell._UserOnStateChanged = opts.OnStateChanged

	local holder = self:Create("Frame", {
		Name = "RbHudBodyMargin",
		Position = UDim2.fromOffset(7, 7),
		Size = UDim2.new(1, -14, 1, -14),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 17,
	}, shell.Content)

	local parts = self:BuildRagebotHudCard(holder, shell, 17)
	local hdrFrame = shell.Fill and shell.Fill:FindFirstChild("Header")
	parts.RightTitle = hdrFrame and hdrFrame:FindFirstChild("RightTitle")
	parts.Title = hdrFrame and hdrFrame:FindFirstChild("Title")
	shell._RbHudParts = parts

	self:AddConnection(RunService.RenderStepped, function(dt)
		if self.Unloaded or not shell.IsOpen or not parts._HasModel or not parts.Camera or not parts.Camera.Parent then
			return
		end
		parts._SpinYaw = (parts._SpinYaw + math.min(dt, 0.05) * 0.72) % (math.pi * 2)
		local pitch = 0.22
		local cosP = math.cos(pitch)
		local dir = Vector3.new(math.sin(parts._SpinYaw) * cosP, math.sin(pitch), math.cos(parts._SpinYaw) * cosP)
		parts.Camera.CFrame = CFrame.lookAt(dir * (parts._CamDist or 6.5), Vector3.zero)
	end)

	self.RagebotHudWindow = shell
	if self._LastRagebotHudData then
		self:UpdateRagebotHud(self._LastRagebotHudData)
	end
	if self.DeckSyncState then
		self.DeckSyncState("rbot_hud", shell.IsOpen)
	end
	return shell
end

function Library:SetRagebotHudActive(active, opts)
	local want = not not active
	opts = opts or {}
	if want then
		local shell = self:CreateRagebotHudWindow({
			Position = opts.Position,
			DefaultOpen = false,
			OnMoved = opts.OnMoved,
			OnStateChanged = opts.OnStateChanged,
		})
		if self.SetDeckDynamicButton then
			self.SetDeckDynamicButton("rbot_hud", true, {
				Label = "target",
				LayoutOrder = 22,
				OnClick = function()
					if self.RagebotHudWindow then
						self.RagebotHudWindow:Toggle()
					end
				end,
			})
		end
		local wantOpen = (opts.Open ~= false)
		if shell then
			shell:SetVisible(wantOpen)
		end
		if self.DeckSyncState then
			self.DeckSyncState("rbot_hud", wantOpen)
		end
	else
		if self.RagebotHudWindow then
			self.RagebotHudWindow:SetVisible(false)
		end
		if self.SetDeckDynamicButton then
			self.SetDeckDynamicButton("rbot_hud", false)
		elseif self._DeckDynamicPending then
			self._DeckDynamicPending["rbot_hud"] = nil
		end
	end
end

function Library:UpdateRagebotHud(data)
	if type(data) ~= "table" then
		return
	end
	self._LastRagebotHudData = data
	local shell = self.RagebotHudWindow
	local p = shell and shell._RbHudParts
	if not (p and p.Name and p.Name.Parent) then
		return
	end
	local c = p.Cache
	local function setText(lbl, key, val)
		if not lbl or val == nil then return end
		local s = tostring(val)
		if c[key] ~= s then
			c[key] = s
			lbl.Text = s
		end
	end

	setText(p.Name, "name", data.Name or "none")
	setText(p.Distance, "dist", data.Distance or "--")
	setText(p.HealthText, "hpText", data.HealthText or "hp -- / --")
	setText(p.Weapon, "weapon", data.Weapon or "none")
	setText(p.Hitbox, "hitbox", data.Hitbox or "none")
	setText(p.Origin, "origin", data.Origin or "idle")
	setText(p.Status, "status", data.Status or "idle")
	setText(p.RightTitle, "badge", data.Badge or data.Status or "idle")

	local statusCol = data.StatusColor
	if statusCol == nil then
		local sk = string.lower(tostring(data.Status or "idle"))
		if sk:find("no ", 1, true) or sk:find("dead", 1, true) or sk:find("block", 1, true) or sk:find("occlud", 1, true) or sk:find("out", 1, true) or sk:find("disable", 1, true) then
			statusCol = Color3.fromRGB(240, 96, 96)
		elseif sk:find("fire", 1, true) or sk:find("lock", 1, true) or sk:find("direct", 1, true) or sk:find("peek", 1, true) or sk:find("wall", 1, true) then
			statusCol = Color3.fromRGB(115, 240, 145)
		elseif sk:find("wait", 1, true) or sk:find("reload", 1, true) or sk:find("chance", 1, true) or sk:find("busy", 1, true) then
			statusCol = Color3.fromRGB(240, 196, 86)
		else
			statusCol = self.Theme["body text"]
		end
	end
	if c.stCol ~= statusCol then
		c.stCol = statusCol
		p.Status.TextColor3 = statusCol
	end

	if data.HealthFrac ~= nil then
		local frac = math.clamp(tonumber(data.HealthFrac) or 0, 0, 1)
		if c.hpFrac == nil or math.abs(c.hpFrac - frac) > 0.005 then
			c.hpFrac = frac
			self:Tween(p.HealthFill, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.fromScale(frac, 1),
			})
			local barCol
			if frac > 0.5 then
				barCol = Color3.fromRGB(242, 196, 72):Lerp(Color3.fromRGB(92, 224, 134), (frac - 0.5) * 2)
			else
				barCol = Color3.fromRGB(235, 78, 78):Lerp(Color3.fromRGB(242, 196, 72), frac * 2)
			end
			p.HealthFill.BackgroundColor3 = barCol
		end
	end

	local wantModel = data.Model
	local equipSig = tostring(data.EquipSig or data.Weapon or "")
	local nowClone = os.clock()
	if typeof(wantModel) ~= "Instance" or not wantModel.Parent then
		if p._HasModel or p._ModelRef ~= nil then
			p._HasModel = false
			p._ModelRef = nil
			p._EquipSig = nil
			p._LastModelCloneAt = 0
			for _, ch in ipairs(p.WorldModel:GetChildren()) do
				ch:Destroy()
			end
			p.EmptyLabel.Visible = true
		end
	elseif p._ModelRef ~= wantModel or (p._EquipSig ~= equipSig and (nowClone - (p._LastModelCloneAt or 0)) >= 0.45) then
		p._ModelRef = wantModel
		p._EquipSig = equipSig
		p._LastModelCloneAt = nowClone
		if p.WorldModel and p.Camera then
			local clone, dist = self:MountPreviewModel(p.WorldModel, p.Camera, wantModel)
			if clone then
				p._CamDist = math.max(dist or 6.5, 2.5)
				p._HasModel = true
				p.EmptyLabel.Visible = false
			else
				p._HasModel = false
				p.EmptyLabel.Visible = true
			end
		end
	end
end

local function ParseHexSafe(hexStr, fallback)
	if type(hexStr) ~= "string" then
		return fallback
	end
	local clean = hexStr:gsub("#", ""):gsub("%s+", "")
	if #clean == 6 then
		local ok, col = pcall(Color3.fromHex, clean)
		if ok and col then
			return col
		end
	end
	return fallback
end

function Library:HttpGetRaw(url)
	local reqFn = request or http_request or (syn and syn.request) or (http and http.request)
	if type(reqFn) == "function" then
		local ok, res = pcall(reqFn, { Url = url, Method = "GET" })
		if ok and type(res) == "table" and (res.StatusCode == 200 or res.Success == true) and type(res.Body) == "string" then
			return true, res.Body
		end
	end
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and type(body) == "string" then
		return true, body
	end
	return false, nil
end

function Library:LoadCloudAvatar(cfgId, avatarPath, imgLbl, fallbackLbl, updatedAt)
	if not cfgId or cfgId == "" or not avatarPath or avatarPath == "" then
		return
	end
	local safeId = tostring(cfgId):gsub("[^%w_%-]", "")
	if safeId == "" then
		return
	end
	local cacheKey = safeId .. "_" .. tostring(updatedAt or 0)
	local cached = self._CloudAvatarCache[cacheKey]
	if cached then
		if imgLbl and imgLbl.Parent then
			imgLbl.Image = cached
			imgLbl.Visible = true
		end
		if fallbackLbl and fallbackLbl.Parent then
			fallbackLbl.Visible = false
		end
		return
	end
	local getAsset = getcustomasset or getsynasset
	if type(getAsset) ~= "function" or type(writefile) ~= "function" then
		return
	end
	task.spawn(function()
		local filePath = self.Folder .. "/avatars/" .. cacheKey .. ".png"
		if not FsExists(filePath) then
			local base = tostring(self.CloudApiUrl or ""):gsub("/+$", "")
			if base == "" then
				return
			end
			local url = avatarPath:sub(1, 4) == "http" and avatarPath or (base .. avatarPath)
			local ok, rawBytes = self:HttpGetRaw(url)
			if not ok or not rawBytes or #rawBytes < 32 then
				return
			end
			pcall(writefile, filePath, rawBytes)
		end
		local okAsset, assetUrl = pcall(getAsset, filePath)
		if okAsset and type(assetUrl) == "string" and assetUrl ~= "" then
			self._CloudAvatarCache[cacheKey] = assetUrl
			if imgLbl and imgLbl.Parent then
				imgLbl.Image = assetUrl
				imgLbl.Visible = true
			end
			if fallbackLbl and fallbackLbl.Parent then
				fallbackLbl.Visible = false
			end
		end
	end)
end

function Library:FetchCloudConfigs(silent)
	local base = tostring(self.CloudApiUrl or ""):gsub("/+$", "")
	if base == "" then
		if not silent then
			self:Notify({ Title = self.Name, Description = "cloud api url not set", Duration = 2.5 })
		end
		return
	end
	if self._CloudFetching then
		return
	end
	self._CloudFetching = true
	self._CloudLastFetchAt = os.clock()
	task.spawn(function()
		local url = base .. "/api/v1/cloud/configs?t=" .. tostring(os.time())
		local ok, raw = self:HttpGetRaw(url)
		self._CloudFetching = false
		if not ok or not raw then
			if not silent then
				self:Notify({ Title = self.Name, Description = "failed to reach cloud api", Duration = 2.5 })
			end
			return
		end
		local okDec, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
		if not okDec or type(decoded) ~= "table" or not decoded.ok or type(decoded.configs) ~= "table" then
			if not silent then
				self:Notify({ Title = self.Name, Description = "invalid cloud response", Duration = 2.5 })
			end
			return
		end
		local rev = tonumber(decoded.revision) or 0
		local list = {}
		for _, c in ipairs(decoded.configs) do
			if type(c) == "table" then
				table.insert(list, {
					Id = tostring(c.id or ""),
					Name = tostring(c.title or "config"),
					Title = tostring(c.title or "config"),
					Category = tostring(c.category or "rage / blatant"),
					Accent = tostring(c.accent or "#8b93a4"),
					Author = tostring(c.author_name or "unknown"),
					AuthorDisplay = tostring(c.author_display or c.author_name or "unknown"),
					AuthorId = tostring(c.author_id or ""),
					AvatarPath = tostring(c.avatar_path or ""),
					HasAvatar = c.has_avatar == true,
					Downloads = tonumber(c.downloads) or 0,
					CreatedAt = tonumber(c.created_at) or 0,
					UpdatedAt = tonumber(c.updated_at or c.created_at) or 0,
				})
			end
		end
		local changed = (self._CloudRevision ~= rev) or (#self.CloudConfigs ~= #list)
		self._CloudRevision = rev
		self.CloudConfigs = list
		if changed or not silent then
			if self.RefreshCloudList then
				self.RefreshCloudList()
			end
		end
		if not silent then
			local n = #list
			self:Notify({
				Title = self.Name,
				Description = n == 0 and "no configs on cloud yet" or ("synced " .. tostring(n) .. " cloud config" .. (n == 1 and "" or "s")),
				Duration = 2.2,
			})
		end
	end)
end

function Library:LoadCloudConfig(item)
	if not item then
		return
	end
	local title = tostring(item.Title or item.Name or "config")
	if item.Data then
		local rawData = type(item.Data) == "table" and HttpService:JSONEncode(item.Data) or tostring(item.Data)
		if self:DeserializeFlags(rawData) then
			self:Notify({ Title = self.Name, Description = "loaded cloud config: " .. title, Duration = 2.5 })
		end
		return
	end
	if item.Callback then
		task.spawn(item.Callback)
		return
	end
	local base = tostring(self.CloudApiUrl or ""):gsub("/+$", "")
	if base == "" or not item.Id or item.Id == "" then
		return
	end
	task.spawn(function()
		local url = base .. "/api/v1/cloud/configs/" .. tostring(item.Id) .. "?t=" .. tostring(os.time())
		local ok, raw = self:HttpGetRaw(url)
		if not ok or not raw then
			self:Notify({ Title = self.Name, Description = "failed to download: " .. title, Duration = 2.5 })
			return
		end
		local okDec, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
		if not okDec or type(decoded) ~= "table" or not decoded.ok or decoded.data == nil then
			self:Notify({ Title = self.Name, Description = "invalid cloud config data", Duration = 2.5 })
			return
		end
		local jsonPayload = type(decoded.data) == "table" and HttpService:JSONEncode(decoded.data) or tostring(decoded.data)
		if self:DeserializeFlags(jsonPayload) then
			item.Downloads = (tonumber(item.Downloads) or 0) + 1
			self:Notify({ Title = self.Name, Description = "loaded cloud config: " .. title, Duration = 2.5 })
		else
			self:Notify({ Title = self.Name, Description = "failed to apply: " .. title, Duration = 2.5 })
		end
	end)
end

function Library:CreateCloudWindow()
	if self.CloudWindow then
		return self.CloudWindow
	end
	local vp = self:GetViewportSize()
	local shell = self:CreateWindowShell({
		Name = "CloudWindow",
		FitContent = true,
		Title = "cloud",
		Size = Vector2.new(334, 416),
		Position = Vector2.new(math.min(vp.X - 348, math.floor(vp.X * 0.5 + 328)), math.max(58, GuiInset + 48)),
		DefaultOpen = false,
		Tabbed = true,
		Resizable = true,
		MinSize = Vector2.new(292, 310),
		ZIndex = 14,
		OnStateChanged = function(open)
			if self.DeckSyncState then
				self.DeckSyncState("cloud", open)
			end
			if open then
				if (os.clock() - (self._CloudLastFetchAt or 0)) >= 3 then
					self:FetchCloudConfigs(true)
				end
				if not self._CloudPollRunning then
					self._CloudPollRunning = true
					task.spawn(function()
						while not self.Unloaded and self.CloudWindow and self.CloudWindow.IsOpen do
							task.wait(15)
							if not self.Unloaded and self.CloudWindow and self.CloudWindow.IsOpen then
								self:FetchCloudConfigs(true)
							end
						end
						self._CloudPollRunning = false
					end)
				end
			end
		end,
	})

	local tabView = self:CreateTabView(shell.Content, shell, { Columns = 1 })
	self:AttachBackground(shell, tabView)
	local cloudTab = tabView:AddTab("cloud configs")
	local sec = cloudTab:Section({ Name = "Cloud" })

	local selectedCategory = "all"
	local query = ""

	sec:Dropdown({
		Name = "Category",
		Options = { "all", "rage / blatant", "legit / closet cheating", "farming / bank" },
		Default = "all",
		Callback = function(v)
			selectedCategory = string.lower(tostring(v or "all"))
			if self.RefreshCloudList then
				self.RefreshCloudList()
			end
		end,
	})

	sec:Textbox({
		Name = "Search",
		Placeholder = "search title, author, or category...",
		Callback = function(v)
			query = v
			if self.RefreshCloudList then
				self.RefreshCloudList()
			end
		end,
	})

	local _, _, listFill = self:CreateBox(sec.Content, {
		Name = "CloudListFrame",
		Size = UDim2.new(1, 0, 0, 208),
		Control = true,
		TopKey = "child top",
		BottomKey = "child bottom",
		LayoutOrder = sec:NextOrder(),
	})

	local scroll = self:Create("ScrollingFrame", {
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.fromOffset(0, 0),
	}, listFill)
	self:RegisterTheme(scroll, "ScrollBarImageColor3", "separator")
	self:Create("UIListLayout", {
		Padding = UDim.new(0, 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, scroll)

	local cards, emptyItem, builtFor = {}, nil, nil
	local function refreshCloud()
		if builtFor ~= self.CloudConfigs then
			for _, card in pairs(cards) do
				card.Root:Destroy()
			end
			table.clear(cards)
			builtFor = self.CloudConfigs
		end
		local visibleCount = 0
		local qLower = string.lower(query)
		for idx, item in ipairs(self.CloudConfigs) do
			local title = tostring(item.Title or item.Name or "config")
			local author = tostring(item.Author or "columba")
			local cat = tostring(item.Category or "rage / blatant")
			local catMatch = (selectedCategory == "all") or (string.lower(cat) == selectedCategory)
			local hay = string.lower(title .. " " .. author .. " " .. cat)
			local match = catMatch and (qLower == "" or hay:find(qLower, 1, true) ~= nil)
			if match then
				visibleCount += 1
			end
			if match and not cards[item] then
				local postAccent = ParseHexSafe(item.Accent, self.Theme["accent"])

				cards[item] = self:CreateFadeRow(scroll, 56, idx)
				local _, cInner, cFill = self:CreateBox(cards[item].Root, {
					Size = UDim2.new(1, 0, 0, 52),
					TopKey = "tab top",
					BottomKey = "tab bottom",
					LayoutOrder = idx,
				})
				cInner.BackgroundColor3 = self.Theme["inner border"]:Lerp(postAccent, 0.35)

				self:Create("Frame", {
					Position = UDim2.fromOffset(0, 0),
					Size = UDim2.new(0, 2, 1, 0),
					BackgroundColor3 = postAccent,
					BorderSizePixel = 0,
					ZIndex = 6,
				}, cFill)

				local pfpOuter = self:Create("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 7, 0.5, 0),
					Size = UDim2.fromOffset(36, 36),
					BorderSizePixel = 0,
					ZIndex = 5,
				}, cFill)
				self:RegisterTheme(pfpOuter, "BackgroundColor3", "outer border")

				local pfpInner = self:Create("Frame", {
					Position = UDim2.fromOffset(1, 1),
					Size = UDim2.new(1, -2, 1, -2),
					BackgroundColor3 = postAccent,
					BorderSizePixel = 0,
					ZIndex = 5,
				}, pfpOuter)

				local pfpFill = self:Create("Frame", {
					Position = UDim2.fromOffset(1, 1),
					Size = UDim2.new(1, -2, 1, -2),
					BorderSizePixel = 0,
					ClipsDescendants = true,
					ZIndex = 5,
				}, pfpInner)
				self:RegisterTheme(pfpFill, "BackgroundColor3", "child bottom")

				local pfpFallback = self:Create("TextLabel", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Text = string.upper(author:sub(1, 1)),
					TextColor3 = postAccent,
					TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Center,
					TextYAlignment = Enum.TextYAlignment.Center,
					ZIndex = 6,
				}, pfpFill)
				self:RegisterFontTarget(pfpFallback)

				local pfpImg = self:Create("ImageLabel", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Image = "",
					ScaleType = Enum.ScaleType.Crop,
					Visible = false,
					ZIndex = 7,
				}, pfpFill)

				if item.HasAvatar and item.Id and item.Id ~= "" and item.AvatarPath and item.AvatarPath ~= "" then
					self:LoadCloudAvatar(item.Id, item.AvatarPath, pfpImg, pfpFallback, item.UpdatedAt)
				end

				local nameLbl = self:Create("TextLabel", {
					Position = UDim2.fromOffset(49, 4),
					Size = UDim2.new(1, -104, 0, 14),
					BackgroundTransparency = 1,
					Text = title,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextSize = 12,
					ZIndex = 5,
				}, cFill)
				self:RegisterTheme(nameLbl, "TextColor3", "active text")
				self:RegisterFontTarget(nameLbl)

				local authorLbl = self:Create("TextLabel", {
					Position = UDim2.fromOffset(49, 18),
					Size = UDim2.new(1, -104, 0, 13),
					BackgroundTransparency = 1,
					Text = "@" .. author,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextSize = 11,
					ZIndex = 5,
				}, cFill)
				self:RegisterTheme(authorLbl, "TextColor3", "body text")
				self:RegisterFontTarget(authorLbl)

				local catLbl = self:Create("TextLabel", {
					Position = UDim2.fromOffset(49, 32),
					Size = UDim2.new(1, -104, 0, 13),
					BackgroundTransparency = 1,
					Text = cat,
					TextColor3 = postAccent,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextYAlignment = Enum.TextYAlignment.Center,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextSize = 11,
					ZIndex = 5,
				}, cFill)
				self:RegisterFontTarget(catLbl)

				local lOuter, lInner, lFill, lGrad = self:CreateBox(cFill, {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -6, 0.5, 0),
					Size = UDim2.fromOffset(46, 20),
					TopKey = "child top",
					BottomKey = "child bottom",
					ZIndex = 5,
				})
				lInner.BackgroundColor3 = self.Theme["inner border"]:Lerp(postAccent, 0.45)

				local lLbl = self:Create("TextLabel", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Text = "load",
					TextColor3 = postAccent,
					TextSize = 12,
					ZIndex = 6,
				}, lFill)
				self:RegisterFontTarget(lLbl)

				local lBtn = self:Create("TextButton", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 7,
				}, lOuter)

				local lHover = false
				local function syncLoadStyle(st)
					lHover = st
					self:Tween(lInner, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						BackgroundColor3 = st and postAccent or self.Theme["inner border"]:Lerp(postAccent, 0.45),
					})
					self:Tween(lLbl, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						TextColor3 = st and self.Theme["active text"] or postAccent,
					})
					lGrad.Color = ColorSequence.new(
						st and self.Theme["active tab top"]:Lerp(postAccent, 0.16) or self.Theme["child top"],
						st and self.Theme["active tab bottom"]:Lerp(postAccent, 0.08) or self.Theme["child bottom"]
					)
				end

				lBtn.MouseEnter:Connect(function()
					syncLoadStyle(true)
				end)
				lBtn.MouseLeave:Connect(function()
					syncLoadStyle(false)
				end)
				lBtn.MouseButton1Down:Connect(function()
					lInner.BackgroundColor3 = postAccent
					lGrad.Color = ColorSequence.new(
						self.Theme["active tab top"]:Lerp(postAccent, 0.28),
						self.Theme["active tab bottom"]:Lerp(postAccent, 0.18)
					)
				end)
				lBtn.MouseButton1Up:Connect(function()
					syncLoadStyle(lHover)
				end)
				lBtn.MouseButton1Click:Connect(function()
					self:LoadCloudConfig(item)
				end)
			end
			if cards[item] then
				self:SetRowShown(cards[item], match)
			end
		end

		if not emptyItem then
			emptyItem = self:CreateFadeRow(scroll, 194, 1000000)
			local emptyLbl = self:Create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 194),
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = 12,
			}, emptyItem.Root)
			self:RegisterTheme(emptyLbl, "TextColor3", "separator")
			self:RegisterFontTarget(emptyLbl)
			emptyItem.Label = emptyLbl
		end
		emptyItem.Label.Text = #self.CloudConfigs == 0 and "no cloud configs available" or "no matching configs"
		self:SetRowShown(emptyItem, visibleCount == 0)
	end

	sec:Button({
		Name = "Refresh",
		Callback = function()
			self:FetchCloudConfigs(false)
		end,
	})

	self.RefreshCloudList = refreshCloud
	refreshCloud()
	self.CloudWindow = shell
	return shell
end

function Library:SetCloudConfigs(list)
	self.CloudConfigs = list or {}
	if self.RefreshCloudList then
		self.RefreshCloudList()
	end
end

function Library:CreateKeybindList()
	if self.KeybindListWindow then
		return self.KeybindListWindow
	end
	self:InitRoot()

	local width = 186
	local shell = self:CreateWindowShell({
		Name = "KeybindListWindow",
		Title = "keybinds",
		Size = Vector2.new(width, 72),
		Position = Vector2.new(16, 0), -- placed by refreshList
		DefaultOpen = self.ThemeSettings.KeybindListVisible,
		ZIndex = 15,
	})

	local listHolder = self:Create("Frame", {
		Position = UDim2.fromOffset(7, 5),
		Size = UDim2.new(1, -14, 1, -10),
		BackgroundTransparency = 1,
		ZIndex = 17,
	}, shell.Content)

	local listLayout = self:Create("UIListLayout", {
		Padding = UDim.new(0, 2),
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, listHolder)

	local function refreshList()
		if not listHolder or not listHolder.Parent then
			return
		end
		for _, ch in ipairs(listHolder:GetChildren()) do
			if ch:IsA("GuiObject") then
				ch:Destroy()
			end
		end
		local count = 0
		for _, kb in ipairs(self.Keybinds) do
			if not kb.NoUI and (kb.Value ~= nil or kb.Mode == "always") then
				local active = (kb.ParentToggle and kb.ParentToggle.Value) or kb:GetState()
				if self.ThemeSettings.ShowUntoggledKeybinds ~= false or active then
					count += 1
					local row = self:Create("Frame", {
						Size = UDim2.new(1, 0, 0, 15),
						BackgroundTransparency = 1,
						LayoutOrder = count,
						ZIndex = 18,
					}, listHolder)
					local nameLbl = self:Create("TextLabel", {
						Size = UDim2.new(1, -56, 1, 0),
						BackgroundTransparency = 1,
						Text = tostring(kb.Name or "keybind"),
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Center,
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextSize = self.ThemeSettings.TextSize,
						TextColor3 = active and self.Theme["accent"] or self.Theme["body text"],
						ZIndex = 18,
					}, row)
					self:RegisterFontTarget(nameLbl)

					local keyStr = kb.Value and string.upper(FormatKeyName(kb.Value)) or "ALWAYS"
					if keyStr == "MB1" or keyStr == "MB2" or keyStr == "MB3" then
						keyStr = string.upper(keyStr)
					end
					local keyLbl = self:Create("TextLabel", {
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.fromScale(1, 0),
						Size = UDim2.new(0, 54, 1, 0),
						BackgroundTransparency = 1,
						Text = keyStr,
						TextXAlignment = Enum.TextXAlignment.Right,
						TextYAlignment = Enum.TextYAlignment.Center,
						TextSize = self.ThemeSettings.TextSize,
						TextColor3 = active and self.Theme["accent"] or self.Theme["body text"],
						ZIndex = 18,
					}, row)
					self:RegisterFontTarget(keyLbl)
				end
			end
		end
		if count == 0 then
			local emptyLbl = self:Create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 15),
				BackgroundTransparency = 1,
				Text = "no active binds",
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextSize = self.ThemeSettings.TextSize,
				TextColor3 = self.Theme["separator"],
				ZIndex = 18,
			}, listHolder)
			self:RegisterFontTarget(emptyLbl)
			count = 1
		end
		local newH = count * 17 + 55
		shell.Size = Vector2.new(width, newH)
		shell.Frame.Size = UDim2.fromOffset(width, newH)
		if not shell._Dragged then
			local vp = self:GetViewportSize()
			-- middle of the left edge, staying centered as the list changes height
			local pos = Vector2.new(16, math.floor((vp.Y - newH) * 0.5))
			shell._BasePos = pos
			shell.Frame.Position = UDim2.fromOffset(pos.X, pos.Y)
		end
	end
	shell.OnMoved = function()
		shell._Dragged = true
	end

	function self.RefreshKeybindList()
		refreshList()
	end

	table.insert(self.ThemeRegistry, {
		Object = shell.Frame,
		Property = "BorderSizePixel",
		Key = function()
			refreshList()
			return 0
		end,
	})

	refreshList()
	self.KeybindListWindow = shell
	return shell
end

function Library:SetKeybindListVisible(state)
	self.ThemeSettings.KeybindListVisible = not not state
	if self.KeybindListWindow then
		self.KeybindListWindow:SetVisible(self.ThemeSettings.KeybindListVisible)
	end
end

function Library:Window(opts)
	opts = opts or {}
	if opts.Name and not opts.Title then
		opts.Title = opts.Name
	end
	if opts.MenuKey then
		self.ThemeSettings.MenuKey = ResolveKeyInput(opts.MenuKey) or self.ThemeSettings.MenuKey
	end
	if opts.NotifySide then
		self.ThemeSettings.NotifySide = string.lower(tostring(opts.NotifySide))
		self.NotifySide = self.ThemeSettings.NotifySide
	end
	if opts.ShowCustomCursor ~= nil then
		self.ThemeSettings.CustomCursor = opts.ShowCustomCursor == true
		self.ShowCustomCursor = self.ThemeSettings.CustomCursor
	end
	if opts.Title then
		self.Name = opts.Title
	end
	if opts.ThemeRepo then
		self.GitHubThemeRepo = opts.ThemeRepo
	end
	if opts.CloudApiUrl then
		self.CloudApiUrl = opts.CloudApiUrl
	end
	if opts.EspPreview == false then
		self._HideEspPreview = true
	end
	if opts.ModList == false then
		self._HideModList = true
	end
	if opts.Cloud == false then
		self._HideCloud = true
	end
	if opts.Players == false then
		self._HidePlayers = true
	end

	local winSize = Vector2.new(638, 632)
	if typeof(opts.Size) == "Vector2" then
		winSize = opts.Size
	elseif typeof(opts.Size) == "UDim2" then
		winSize = Vector2.new(math.max(540, opts.Size.X.Offset), math.max(420, opts.Size.Y.Offset))
	end

	local autoShow = opts.AutoShow ~= false
	local shell = self:CreateWindowShell({
		Name = "MainWindow",
		Title = opts.Title or "columba.cc",
		RightText = opts.RightText or "tww",
		Size = winSize,
		Position = opts.Position,
		DefaultOpen = false,
		Tabbed = true,
		UseOpeningLogo = true,
		AnimatedTitle = true,
		OnSearch = function()
			self:ToggleSearch()
		end,
		Resizable = opts.Resizable ~= false,
		MinSize = opts.MinSize or Vector2.new(460, 360),
		ZIndex = 12,
		OnStateChanged = function(open)
			self.MenuOpen = open
			self.Toggled = open
			if self.DeckSyncState then
				self.DeckSyncState("main", open)
			end
			if not open then
				if self.SearchWindow then
					self.SearchWindow:SetVisible(false)
				end
				if self.EspPreviewWindow and self.EspPreviewWindow.IsOpen then
					self._ReopenEspOnMain = true
					self.EspPreviewWindow:SetVisible(false)
				end
			else
				if self._ReopenEspOnMain then
					self._ReopenEspOnMain = nil
					self:SetEspPreviewVisible(true)
				end
			end
			if type(self.OnFinderVisibilitySync) == "function" then
				pcall(self.OnFinderVisibilitySync)
			end
		end,
		OnMoved = function(newBasePos)
			if self.SearchWindow and self.SearchWindow.IsOpen then
				self.SearchWindow.Place()
			end
			if self.EspPreviewWindow and self.EspPreviewWindow.IsOpen then
				self.EspPreviewWindow:SyncPositionToMain(newBasePos)
			end
		end,
	})

	self.MainWindow = shell
	shell.Holder = shell.Frame
	shell.Tabs = {}

	local tabView = self:CreateTabView(shell.Content, shell, {
		Columns = 2,
		OnTabChanged = function(tab)
			if type(self.OnFinderVisibilitySync) == "function" then
				pcall(self.OnFinderVisibilitySync)
			end
			if self._HideEspPreview then
				return
			end
			local isVisuals = tab.EspPreview == true or (string.lower(tab.Name) == "visuals")
			local keep = isVisuals or self._EspPinned == true
			if self.MainWindow and self.MainWindow.IsOpen then
				self:SetEspPreviewVisible(keep)
			else
				self._ReopenEspOnMain = keep
			end
		end,
	})

	self:AttachBackground(shell, tabView)

	function shell:Tab(tabOpts)
		if type(tabOpts) == "string" then
			tabOpts = { Name = tabOpts }
		end
		tabOpts = tabOpts or {}
		if tabOpts.EspPreview == nil and type(tabOpts.Name) == "string" and string.lower(tabOpts.Name) == "visuals" then
			tabOpts.EspPreview = true
		end
		local t = tabView:AddTab(tabOpts)
		if t and t.Name then
			shell.Tabs[t.Name] = t
		end
		return t
	end
	function shell:AddTab(tabOpts)
		return self:Tab(tabOpts)
	end
	function shell:Visible(v)
		self:SetVisible(v)
	end
	function shell:SetWindowTitle(txt)
	end

	self:LoadDefaultTheme()
	self:CreateDeck()
	if not self._HideEspPreview then
		self:CreateEspPreview()
	end
	self:CreateKeybindList()
	if not self._HideModList then
		self:CreateModListWindow()
	end
	self:RefreshTheme()

	if autoShow then
		task.defer(function()
			shell:SetVisible(true)
		end)
	end

	return shell
end

function Library:CreateWindow(opts)
	return self:Window(opts)
end

function Library:Toggle()
	if self.MainWindow then
		self.MainWindow:Toggle()
	end
end

local IsLineVisible = LPH_NO_VIRTUALIZE(function(inst)
	local cur = inst
	while cur do
		if cur:IsA("ScreenGui") then
			return cur.Enabled
		end
		if cur:IsA("GuiObject") and not cur.Visible then
			return false
		end
		cur = cur.Parent
	end
	return false
end)

local PreviewGradFns = {
	orbit = LPH_NO_VIRTUALIZE(function(x, a) return (x - a * 0.2) % 1 end),
	helix = LPH_NO_VIRTUALIZE(function(x, a) return math.clamp(x + math.sin(a * 1.5) * 0.15, 0, 1) end),
	stream = LPH_NO_VIRTUALIZE(function(x, a) return math.sin(x * math.pi + a * 0.5) * 0.5 + 0.5 end),
	flux = LPH_NO_VIRTUALIZE(function(x, a) return math.clamp(x + math.sin(x * 3 + a) * 0.1, 0, 1) end),
	nova = LPH_NO_VIRTUALIZE(function(x, a) return math.clamp(x + math.cos(a * 0.8) * 0.2, 0, 1) end),
	drift = LPH_NO_VIRTUALIZE(function(x, a) return (x + a * 0.05) % 1 end),
	pulse = LPH_NO_VIRTUALIZE(function(x, a) return math.clamp(x + math.sin(a * 3) * 0.3, 0, 1) end),
	wave = LPH_NO_VIRTUALIZE(function(x, a) return (math.sin(x * math.pi * 2 + a * 2) + 1) * 0.5 end),
	aurora = LPH_NO_VIRTUALIZE(function(x, a) return math.sin(x * math.pi + math.sin(a * 0.5) * math.pi) * 0.5 + 0.5 end),
	breathe = LPH_NO_VIRTUALIZE(function(x, a) return math.clamp(x + math.sin(a * 2) * 0.5, 0, 1) end),
	flash = LPH_NO_VIRTUALIZE(function(_, a) return (math.floor(a * 4) % 2 == 0) and 1 or 0 end),
	rainbow = LPH_NO_VIRTUALIZE(function(_, a) return (a * 0.5) % 1 end),
}

local BlendPreview3 = LPH_NO_VIRTUALIZE(function(lowC, midC, highC, x)
	if x < 0.5 then
		return lowC:Lerp(midC, x * 2)
	end
	return midC:Lerp(highC, (x - 0.5) * 2)
end)

local VEC2_PARK = Vector2.new(-1.5, 0)
local COL_WHITE = Color3.new(1, 1, 1)
local COL_PREVIEW_C2 = Color3.fromHex("8b93a4")

local PreviewGradStops = {
	ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
	ColorSequenceKeypoint.new(0.33, Color3.new(1, 1, 0)),
	ColorSequenceKeypoint.new(0.67, Color3.new(0.5, 1, 0)),
	ColorSequenceKeypoint.new(1, Color3.new(0, 1, 0)),
}
local PreviewStopU = { 0, 0.33, 0.67, 1 }
local PreviewTextStops = {
	ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
	ColorSequenceKeypoint.new(0.33, Color3.new(1, 1, 1)),
	ColorSequenceKeypoint.new(0.67, Color3.new(1, 1, 1)),
	ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
}

function Library:StartLoop()
	if self._LoopStarted then
		return
	end
	self._LoopStarted = true
	local beamX = nil
	local shineActive = false
	local lastSweep = -math.huge
	local rainbowHue = 0
	local espPhaseTime = 0.85
	local wavePhaseTime = 0
	local visibleLines = {}

	local titleAccum = 1
	local snowAccum = 1
	local shineWasParked = false
	local wasIdleParked = false
	self:AddConnection(RunService.RenderStepped, LPH_NO_VIRTUALIZE(function(dt)
		if self.Unloaded then
			return
		end

		local dragShell = self._PendingDragShell
		if dragShell then
			self._PendingDragShell = nil
			local pPos = dragShell._PendingDragPos
			if pPos then
				dragShell._PendingDragPos = nil
				dragShell._BasePos = pPos
				if dragShell.Frame and dragShell.Frame.Parent then
					dragShell.Frame.Position = UDim2.fromOffset(pPos.X, pPos.Y)
				end
				if dragShell.OnMoved then
					dragShell.OnMoved(pPos)
				end
				if dragShell.OnDragStep then
					dragShell.OnDragStep(pPos)
				end
			end
			local pRes = dragShell._PendingResize
			if pRes then
				dragShell._PendingResize = nil
				if dragShell._ApplyResize then
					dragShell:_ApplyResize(pRes)
				end
			end
		end

		local anyWinAnim = false
		local anyWinOpen = false
		local wins = self.Windows
		for wi = 1, #wins do
			local win = wins[wi]
			if win then
				if win.IsOpen or (win._BgAlpha or 0) > 0.01 then
					anyWinOpen = true
				end
				if win._Animating and win.StepAnimation then
					anyWinAnim = true
					win:StepAnimation(dt)
				end
			end
		end

		local notifFades = self._NotifFades
		if #notifFades > 0 then
			local now = os.clock()
			for i = #notifFades, 1, -1 do
				local nf = notifFades[i]
				local t = math.clamp((now - nf._FadeStart) / 0.16, 0, 1)
				if nf._FadeMode == "in" then
					if not nf.Active then
						notifFades[i] = notifFades[#notifFades]
						notifFades[#notifFades] = nil
					else
						nf._ApplyAlpha(t)
						if t >= 1 then
							notifFades[i] = notifFades[#notifFades]
							notifFades[#notifFades] = nil
						end
					end
				else
					nf._ApplyAlpha(1 - t)
					if t >= 1 then
						notifFades[i] = notifFades[#notifFades]
						notifFades[#notifFades] = nil
						local idx = table.find(self.Notifications, nf)
						if idx then
							table.remove(self.Notifications, idx)
						end
						if nf.Outer and nf.Outer.Parent then
							nf.Outer:Destroy()
						end
						self:PruneRegistries()
						self:RepositionNotifications()
					end
				end
			end
		end

		local lerps = self._ActiveSliderLerps
		if #lerps > 0 then
			local fastK = 1 - math.exp(-26 * dt)
			for i = #lerps, 1, -1 do
				local entry = lerps[i]
				if not entry.Holder or not entry.Holder.Parent then
					entry.Active = false
					lerps[i] = lerps[#lerps]
					lerps[#lerps] = nil
				elseif not entry.Shell.Frame.Visible or math.abs(entry.Target - entry.Visual) < 0.0008 then
					entry.Visual = entry.Target
					entry.Bar.Size = UDim2.fromScale(math.clamp(entry.Visual, 0, 1), 1)
					entry.Active = false
					lerps[i] = lerps[#lerps]
					lerps[#lerps] = nil
				else
					entry.Visual = entry.Visual + (entry.Target - entry.Visual) * fastK
					entry.Bar.Size = UDim2.fromScale(math.clamp(entry.Visual, 0, 1), 1)
				end
			end
		end

		local mainWin = self.MainWindow
		local mainAlpha = mainWin and mainWin._BgAlpha or 0
		local deckOpen = (self.DeckGui and self.DeckGui.Enabled) == true
		local notifs = self.Notifications
		local TS = self.ThemeSettings
		if not anyWinOpen and not deckOpen and not anyWinAnim and #notifs == 0 and not TS.RainbowAccent and not self._TooltipOwner and (self._TooltipAlpha or 0) <= 0.01 then
			if not wasIdleParked then
				wasIdleParked = true
				if self.BackdropDimFrame and self.BackdropDimFrame.Visible then
					self.BackdropDimFrame.Visible = false
				end
				if self._BlurEffect and self._BlurEffect.Enabled then
					self._BlurEffect.Size = 0
					self._BlurEffect.Enabled = false
				end
				if self.CustomCursorFrame and self.CustomCursorFrame.Visible then
					self.CustomCursorFrame.Visible = false
				end
				if self.TooltipFrame and self.TooltipFrame.Visible then
					self.TooltipFrame.Visible = false
				end
			end
			return
		end
		wasIdleParked = false

		wavePhaseTime += dt
		local t = os.clock()
		local wavy = TS.WavyWatermark
		local wSpeed = TS.WaveSpeed
		local wAmp = TS.WaveAmplitude
		local acc = self.Theme["accent"]
		local act = self.Theme["active text"]

		-- title gradient: applies on any theme, including custom ones
		local titleGradOn = TS.TitleGradient == true
		local gradA, gradB = TS.TitleGradColorA, TS.TitleGradColorB
		local gradStyle = TS.TitleGradStyle
		local gradSpeed = (TS.TitleGradSpeed or 1) * 2
		local gradSpread = TS.TitleGradSpread or 1
		local gradStrength = math.clamp(TS.TitleGradStrength or 1, 0, 1)
		if typeof(gradA) ~= "Color3" or typeof(gradB) ~= "Color3" then
			titleGradOn = false
		end

		titleAccum += dt
		local stepTitles = titleAccum >= 1 / 31
		if stepTitles then
			titleAccum = 0
		end
		local titles = self.AnimatedTitles
		for i = stepTitles and #titles or 0, 1, -1 do
			local entry = titles[i]
			local alive = entry.Box and entry.Box.Parent
			if entry.Shell and (not entry.Shell.Frame or not entry.Shell.Frame.Parent) then
				alive = false
			end
			if not alive then
				table.remove(titles, i)
			else
				local vis = entry.IsVisible and entry.IsVisible() or (entry.Shell and entry.Shell.Frame and entry.Shell.Frame.Visible)
				if vis and (wavy or titleGradOn or not entry._IdleSynced) then
					entry._IdleSynced = (not wavy and not titleGradOn)
					local chars = entry.Chars
					local count = #chars
					for ci = 1, count do
						local item = chars[ci]
						local color = act
						local yOff = 0
						if wavy then
							local phase = wavePhaseTime * wSpeed - item.Index * 0.48
							yOff = math.sin(phase) * wAmp
							local blend = (math.sin(phase) + 1) * 0.5
							color = act:Lerp(acc, blend * 0.35)
						end
						if item._LastY ~= yOff then
							item._LastY = yOff
							item.Label.Position = UDim2.new(0, item.BaseX, 0, yOff)
						end
						if titleGradOn then
							local pos = count > 1 and ((item.Index - 1) / (count - 1)) or 0
							local k
							if gradStyle == "static" then
								k = pos
							elseif gradStyle == "pulse" then
								k = 0.5 + 0.5 * math.sin(wavePhaseTime * gradSpeed + pos * gradSpread * 1.2)
							else
								k = 0.5 + 0.5 * math.sin(pos * gradSpread * math.pi * 2 - wavePhaseTime * gradSpeed)
							end
							color = color:Lerp(gradA:Lerp(gradB, k), gradStrength)
						end
						if item._LastColor ~= color then
							item._LastColor = color
							item.Label.TextColor3 = color
						end
					end
				elseif not vis and entry._IdleSynced then
					entry._IdleSynced = false
				end
			end
		end

		if TS.AccentShine then
			local rate = math.max(1, TS.ShineRate or 4)
			local period = 60 / rate
			if not shineActive and (t - lastSweep) >= period then
				shineActive = true
				lastSweep = t
				beamX = nil
			end

			if shineActive or not shineWasParked then
				table.clear(visibleLines)
				local minX, maxX = math.huge, -math.huge
				local aLines = self.AccentLines
				for i = #aLines, 1, -1 do
					local line = aLines[i]
					if not line or not line.Bar or not line.Bar.Parent or not line.Gradient or not line.Gradient.Parent then
						table.remove(aLines, i)
					elseif IsLineVisible(line.Bar) then
						local x0 = line.Bar.AbsolutePosition.X
						local w = line.Bar.AbsoluteSize.X
						if w > 0 then
							if x0 < minX then
								minX = x0
							end
							if x0 + w > maxX then
								maxX = x0 + w
							end
							visibleLines[#visibleLines + 1] = line
						end
					elseif line.Gradient.Offset.X > -1.45 then
						line.Gradient.Offset = VEC2_PARK
					end
				end

				if #visibleLines > 0 then
					local startEdge = minX - 110
					local endEdge = maxX + 110
					if shineActive then
						if beamX == nil or beamX < startEdge then
							beamX = startEdge
						end
						local stepDt = math.min(dt, 0.05)
						beamX += stepDt * (TS.ShineSpeed or 0.9) * 680
						if beamX >= endEdge then
							shineActive = false
							beamX = startEdge
						end
					else
						beamX = startEdge
					end
					for li = 1, #visibleLines do
						local line = visibleLines[li]
						local x0 = line.Bar.AbsolutePosition.X
						local w = math.max(1, line.Bar.AbsoluteSize.X)
						if shineActive then
							local offsetX = (beamX - x0) / w - 0.5
							line.Gradient.Offset = Vector2.new(math.clamp(offsetX, -1.6, 1.6), 0)
						else
							line.Gradient.Offset = VEC2_PARK
						end
					end
					shineWasParked = not shineActive
				else
					shineActive = false
					beamX = nil
					shineWasParked = true
				end
			end
		else
			shineActive = false
			beamX = nil
			if not shineWasParked then
				shineWasParked = true
				local aLines = self.AccentLines
				for i = #aLines, 1, -1 do
					local line = aLines[i]
					if not line or not line.Bar or not line.Bar.Parent or not line.Gradient or not line.Gradient.Parent then
						table.remove(aLines, i)
					else
						line.Gradient.Offset = VEC2_PARK
					end
				end
			end
		end

		if TS.RainbowAccent then
			rainbowHue = (rainbowHue + dt * (TS.RainbowSpeed or 0.2)) % 1
			self:SetColor("accent", Color3.fromHSV(rainbowHue, 0.72, 0.95))
		end

		if self.BackdropDimFrame then
			if TS.BackdropDim and mainAlpha > 0.01 then
				self.BackdropDimFrame.Visible = true
				self.BackdropDimFrame.BackgroundTransparency = 1 - (TS.DimOpacity * mainAlpha)
			elseif self.BackdropDimFrame.Visible then
				self.BackdropDimFrame.Visible = false
			end
		end

		if TS.MenuBlur and mainAlpha > 0.01 then
			if not self._BlurEffect or not self._BlurEffect.Parent then
				self._BlurEffect = self:Create("BlurEffect", {
					Name = "ColumbaBlur",
					Size = 0,
				}, Lighting)
			end
			self._BlurEffect.Enabled = true
			self._BlurEffect.Size = TS.BlurSize * mainAlpha
		elseif self._BlurEffect and self._BlurEffect.Enabled then
			self._BlurEffect.Size = 0
			self._BlurEffect.Enabled = false
		end

		if self.TooltipFrame and self._TooltipParts then
			local owner = self._TooltipOwner
			if owner or (self._TooltipAlpha or 0) > 0.01 then
				if owner then
					if not owner.Parent or not IsLineVisible(owner) or #self.ActiveDropdowns > 0 or self._BindingKey or TS.Tooltips == false then
						self._TooltipOwner = nil
						owner = nil
					else
						local mCheck = self:GetMouseLocation()
						local op = self:GetScreenPos(owner)
						local sc = (self.ScaleObj and self.ScaleObj.Scale) or 1
						local osz = owner.AbsoluteSize / sc
						if mCheck.X < op.X - 2 or mCheck.X > op.X + osz.X + 2 or mCheck.Y < op.Y - 2 or mCheck.Y > op.Y + osz.Y + 2 then
							self._TooltipOwner = nil
							owner = nil
						end
					end
				end
				local wantShow = (owner ~= nil) and (t - (self._TooltipEnterTime or 0) >= 0.07)
				local rate = wantShow and (dt / 0.10) or -(dt / 0.08)
				self._TooltipAlpha = math.clamp((self._TooltipAlpha or 0) + rate, 0, 1)
				local a = self._TooltipAlpha
				local parts = self._TooltipParts
				if a <= 0.01 then
					if self.TooltipFrame.Visible then
						self.TooltipFrame.Visible = false
					end
				else
					if not self.TooltipFrame.Visible then
						self.TooltipFrame.Visible = true
					end
					local mPos = self:GetMouseLocation()
					local vp = self:GetViewportSize()
					local sz = self._TooltipSize or Vector2.new(90, 16)
					local px = mPos.X + 12
					local py = mPos.Y + 14
					if px + sz.X > vp.X - 6 then
						px = math.max(6, mPos.X - sz.X - 8)
					end
					if py + sz.Y > vp.Y - 6 then
						py = math.max(6, mPos.Y - sz.Y - 8)
					end
					self.TooltipFrame.Position = UDim2.fromOffset(math.floor(px), math.floor(py))
					parts.Outer.BackgroundTransparency = 1 - a
					parts.Inner.BackgroundTransparency = 1 - a
					parts.Fill.BackgroundTransparency = 1 - a
					parts.TopLine.BackgroundTransparency = 1 - a
					parts.Label.TextTransparency = 1 - a
					local glowBase = TS.GlowEnabled and math.clamp(1 - (TS.GlowAmount * 0.55), 0.72, 0.94) or 1
					parts.Glow.ImageTransparency = 1 - (1 - glowBase) * a
				end
			elseif self.TooltipFrame.Visible then
				self.TooltipFrame.Visible = false
			end
		end

		if TS.SnowEffect == true then
			snowAccum += dt
			if snowAccum >= 1 / 60 then
				local snowStepDt = math.min(snowAccum, 0.05)
				snowAccum = 0
				for wi = 1, #wins do
					local w = wins[wi]
					local flakes = w and w._SnowFlakes
					local layer = w and w._SnowLayer
					local a = w and (w._BgAlpha or 0) or 0
					local winShown = w and w.Frame and w.Frame.Visible and a > 0.01
					if w and w._FrostRim then
						if w._FrostRim.Visible ~= winShown then
							w._FrostRim.Visible = winShown
						end
						if winShown then
							local rimA = math.floor(0.65 * a * 200 + 0.5) / 200
							if w._LastRimAlpha ~= rimA then
								w._LastRimAlpha = rimA
								w._FrostRim.BackgroundTransparency = 1 - rimA
							end
						elseif w._LastRimAlpha ~= nil then
							w._LastRimAlpha = nil
						end
					end
					if layer and flakes then
						if not winShown then
							if layer.Visible then
								layer.Visible = false
							end
						else
							if not layer.Visible then
								layer.Visible = true
							end
							for fi = 1, #flakes do
								local f = flakes[fi]
								f.Y += f.SpeedY * snowStepDt
								f.X += f.WindX * snowStepDt
								if f.X > 1.04 then
									f.X = -0.04
								end
								if f.Y > 1.04 then
									f.Y = -0.04
									f.X = (f.X * 0.43 + 0.17 + (fi * 0.067) + math.sin(wavePhaseTime + fi) * 0.28) % 0.98 + 0.01
								end
								local px = math.clamp(f.X + math.sin(wavePhaseTime * f.SwayFreq + f.Phase) * f.SwayAmp, -0.02, 1.02)
								f.Obj.Position = UDim2.fromScale(px, f.Y)
								local eff = math.floor(f.BaseAlpha * a * 200 + 0.5) / 200
								if f._LastAlpha ~= eff then
									f._LastAlpha = eff
									f.Obj.BackgroundTransparency = 1 - eff
									if f.Halo then
										f.Halo.BackgroundTransparency = 1 - (eff * 0.28)
									end
								end
							end
						end
					end
				end
			end
		end

		local espWin = self.EspPreviewWindow
		if espWin and espWin.IsOpen then
			espPhaseTime += dt
			local st = self.EspPreviewState
			if (espPhaseTime - (espWin._LastAnimStep or 0)) >= 0.033 then
				espWin._LastAnimStep = espPhaseTime
				if st.Box and st.BoxFill and st.BoxFillSpin and espWin._BoxFillGrad then
					espWin._BoxFillGrad.Rotation = ((espWin._BoxFillGrad.Rotation + (st.BoxFillSpinSpeed or 150) * 0.033 * 0.26) % 360)
				end
				if st.TextGradient and st.TextGradRot and espWin._TextGrads then
					local c1 = st.TextGradColor1 or COL_WHITE
					local c2 = st.TextGradColor2 or COL_PREVIEW_C2
					local c3 = st.TextGradColor3 or COL_WHITE
					local phase = (espPhaseTime * (st.TextGradRotSpeed or 1) * 0.35) % 1
					for k = 1, 4 do
						local u = PreviewStopU[k]
						local tk = (u + phase) % 1
						PreviewTextStops[k] = ColorSequenceKeypoint.new(u, BlendPreview3(c1, c2, c3, tk))
					end
					local seq = ColorSequence.new(PreviewTextStops)
					local tGrads = espWin._TextGrads
					for gi = 1, #tGrads do
						local item = tGrads[gi]
						if item.Label.Visible then
							item.Grad.Color = seq
						end
					end
				end
				if st.HealthBar or st.HealthText then
					local pct = 0.12 + 0.88 * ((math.sin(espPhaseTime * 1.45 - 0.6) + 1) * 0.5)
					local pctQ = math.floor(pct * 200 + 0.5) / 200
					espWin._LiveHpPct = pctQ
					local highC = st.HealthBarColor or Color3.fromRGB(95, 225, 115)
					local midC = st.HealthBarMidColor or Color3.fromRGB(255, 255, 0)
					local lowC = st.HealthBarLowColor or Color3.fromRGB(255, 55, 55)
					if st.HealthBar and espWin._HpFill then
						if espWin._LastHpPctQ ~= pctQ then
							espWin._LastHpPctQ = pctQ
							espWin._HpFill.Size = UDim2.new(1, -2, pctQ, -2)
							if not st.HealthGradient then
								espWin._HpFill.BackgroundColor3 = BlendPreview3(lowC, midC, highC, pctQ)
							end
						end
						if st.HealthGradient and espWin._HpGrad and st.HealthGradientAnim then
							local styleKey = string.lower(tostring(st.HealthGradientAnimStyle or "stream"))
							local fn = PreviewGradFns[styleKey] or PreviewGradFns.stream
							local isRainbow = (styleKey == "rainbow")
							local anim = espPhaseTime * (st.HealthGradientAnimSpeed or 1)
							for k = 1, 4 do
								local u = PreviewStopU[k]
								local v = fn(u, anim)
								local c = isRainbow and Color3.fromHSV(v, 1, 1) or BlendPreview3(lowC, midC, highC, v)
								PreviewGradStops[k] = ColorSequenceKeypoint.new(u, c)
							end
							espWin._HpGrad.Color = ColorSequence.new(PreviewGradStops)
						end
					end
					if st.HealthText and espWin._HpTextLbl then
						local thick = math.clamp(math.floor(st.HealthBarThickness or 2), 1, 10)
						local hOff = math.clamp(math.floor(st.HealthBarOffset or 5), 1, 20)
						if espWin._LastTxtPctQ ~= pctQ or espWin._LastTxtOff ~= (hOff + thick) then
							espWin._LastTxtPctQ = pctQ
							espWin._LastTxtOff = hOff + thick
							espWin._HpTextLbl.Position = UDim2.new(0, st.HealthBar and -(hOff + thick + 5) or -4, 1 - pctQ, 0)
						end
						if espWin._HpTextLbl.TextColor3 ~= (st.HealthTextColor or COL_WHITE) then
							espWin._HpTextLbl.TextColor3 = st.HealthTextColor or COL_WHITE
						end
						local hpInt = math.floor(pctQ * 100 + 0.5)
						if espWin._LastHpInt ~= hpInt then
							espWin._LastHpInt = hpInt
							espWin._HpTextLbl.Text = tostring(hpInt)
						end
					end
				end
			end
		end

		for ni = 1, #notifs do
			local notif = notifs[ni]
			if notif and notif.Active and notif._SpinCam and notif._SpinCam.Parent then
				notif._SpinYaw = (notif._SpinYaw or 0.65) + dt * 1.55
				local pitch = notif._SpinPitch or 0.24
				local cosP = math.cos(pitch)
				local dir = Vector3.new(math.sin(notif._SpinYaw) * cosP, math.sin(pitch), math.cos(notif._SpinYaw) * cosP)
				notif._SpinCam.CFrame = CFrame.lookAt(dir * (notif._SpinDist or 8), Vector3.zero)
			end
		end

		if self.CustomCursorFrame then
			if (TS.CustomCursor or self.ShowCustomCursor) and mainWin and mainWin.IsOpen then
				local mPos = self:GetMouseLocation()
				self.CustomCursorFrame.Visible = true
				self.CustomCursorFrame.Position = UDim2.fromOffset(mPos.X, mPos.Y)
			elseif self.CustomCursorFrame.Visible then
				self.CustomCursorFrame.Visible = false
			end
		end
	end))
end

function Library:Unload()
	if self.Unloaded then
		return
	end
	self.Unloaded = true
	self._ActiveDrag = nil
	self._PendingDragShell = nil
	table.clear(self._NotifFades)
	table.clear(self._MutexGroups)
	for _, fn in ipairs(self.OnUnloadCallbacks) do
		pcall(fn)
	end
	if self._SpectatingPlayer then
		self._SpectatingPlayer = nil
		self:RestoreCamera()
	end
	for _, conn in ipairs(self.Connections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	table.clear(self.Connections)
	if self._BlurEffect and self._BlurEffect.Parent then
		self._BlurEffect:Destroy()
	end
	if self.ScreenGui and self.ScreenGui.Parent then
		self.ScreenGui:Destroy()
	end
	if self.PopupGui and self.PopupGui.Parent then
		self.PopupGui:Destroy()
	end
	if self.DeckGui and self.DeckGui.Parent then
		self.DeckGui:Destroy()
	end
end

Library:StartLoop()
return Library
