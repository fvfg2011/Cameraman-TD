if not game:IsLoaded() then
    game.Loaded:Wait()
end

local genv = type(getgenv) == "function" and getgenv() or _G
local LUMEN_URL = "https://raw.githubusercontent.com/fvfg2011/Lumen/main/"

if genv.CameraTDHub and type(genv.CameraTDHub.Destroy) == "function" then
    pcall(genv.CameraTDHub.Destroy)
end
genv.CameraTDHub = nil
genv.__CameraTDBoot = nil

if genv.CameraTDNotice and genv.CameraTDNotice.Window then
    pcall(function()
        genv.CameraTDNotice.Window:Destroy()
    end)
end
genv.CameraTDNotice = nil

local function compile(text)
    if type(text) ~= "string" or text == "" then
        return nil
    end
    local chunk = loadstring(text)
    if not chunk then
        return nil
    end
    local ok, result = pcall(chunk)
    if ok and type(result) == "table" and type(result.CreateWindow) == "function" then
        return result
    end
    return nil
end

local function readText(path)
    if type(isfile) == "function" and type(readfile) == "function" and isfile(path) then
        local ok, text = pcall(readfile, path)
        if ok and type(text) == "string" then
            return text
        end
    end
    return nil
end

local library
local okDownload, text = pcall(game.HttpGet, game, LUMEN_URL .. "Lumen.lua")
if okDownload then
    library = compile(text)
end
if not library then
    library = compile(readText("CameraTDHub/Data/Lumen.lua")) or compile(readText("Lumen.lua"))
end
if not library then
    warn("[Camera TD Hub] This script is no longer supported.")
    return
end

if type(library.Icons) == "table" and type(library.Icons.SetBundle) == "function" then
    for _, path in ipairs({ "CameraTDHub/Data/Lumen_Icons.lua", "Lumen_Icons.lua" }) do
        if type(isfile) == "function" and isfile(path) then
            pcall(library.Icons.SetBundle, library.Icons, path)
            break
        end
    end
end

local window = library:CreateWindow({
    Title = "Camera TD Hub",
    Author = "Nick",
    Folder = "CameraTDHub",
    Icon = "camera",
    Theme = "Dark",
    Size = UDim2.fromOffset(620, 480),
    Transparent = true,
    HideSearchBar = true,
    NewElements = true,
    ToggleKey = Enum.KeyCode.RightShift,
    OpenButton = { Title = "Camera TD Hub", Enabled = true, Draggable = true, OnlyMobile = false },
})
genv.CameraTDNotice = { Window = window }

local tab = window:Tab({ Title = "Notice", Icon = "info" })
tab:Paragraph({
    Title = "This script is no longer supported",
    Desc = "Camera TD Hub has been discontinued and will not receive any more updates. Thank you for using it.",
})
