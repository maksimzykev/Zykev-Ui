-- ZYKEV SCRIPT - Liquid Glass UI Test
-- UI test only: không gọi remote, không can thiệp người chơi

local SOURCE_URL =
    "https://raw.githubusercontent.com/maksimzykev/Zykev-Ui/main/source.lua"

local library = loadstring(game:HttpGet(SOURCE_URL))()

local ui = library.new("ZYKEV SCRIPT • Liquid Glass")

local home = ui:addPage("Home")
local dashboard = home:addSection("Dashboard")

dashboard:addButton("Test Notification", function()
    ui:Notify("ZYKEV UI", "Liquid Glass đang hoạt động")
end)

dashboard:addToggle("Enable Preview", false, function(value)
    print("Enable Preview:", value)
end)

dashboard:addTextbox("Your Text", "Hello ZYKEV", function(value, focusLost)
    if focusLost then
        ui:Notify("TextBox", value)
    end
end)

local settings = ui:addPage("Settings")
local controls = settings:addSection("Interface Controls")

controls:addSlider("Glow Strength", 70, 0, 100, function(value)
    print("Glow Strength:", value)
end)

controls:addDropdown(
    "Theme Preset",
    {"Ocean", "Violet", "Rose", "Mono"},
    function(value)
        print("Theme Preset:", value)
    end
)

controls:addColorPicker(
    "Accent Color",
    Color3.fromRGB(105, 247, 236),
    function(color)
        print("Accent Color:", color)
    end
)

controls:addKeybind(
    "Toggle UI",
    Enum.KeyCode.RightShift,
    function()
        ui:toggle()
    end
)

local credits = ui:addPage("Credits")
local about = credits:addSection("About ZYKEV")

about:addButton("Creator: Hoàng Đình Vũ")

about:addButton("Show Test Message", function()
    ui:Notify("Credits", "ZYKEV Liquid Glass test build")
end)

about:addButton("Destroy UI", function()
    ui:Destroy()
end)

ui:SelectPage(ui.pages[1], true)

print("ZYKEV Liquid Glass UI loaded")
