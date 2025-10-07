local Players = game:GetService('Players')
local TeleportService = game:GetService('TeleportService')
local HttpService = game:GetService('HttpService')

local function getServerID()
    local placeId = game.PlaceId
    local jobId = game.JobId

    local serverID = placeId .. '_' .. jobId

    local encodedID = HttpService:JSONEncode({
        PlaceId = placeId,
        JobId = jobId,
    })

    return serverID, encodedID
end

local function copyToClipboard(text)
    if setclipboard then
        setclipboard(text)
        print('✅ Server ID скопирован в буфер: ' .. text)
    else
        local ScreenGui = Instance.new('ScreenGui')
        local TextBox = Instance.new('TextBox')

        ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
        TextBox.Parent = ScreenGui
        TextBox.Text = text
        TextBox:CaptureFocus()
        TextBox:SelectAll()
        wait(0.1)
        TextBox:ReleaseFocus()
        ScreenGui:Destroy()

        print(
            '📋 Server ID готов для копирования: ' .. text
        )
    end
end

local function main()
    local simpleID, encodedID = getServerID()

    print('🎮 Server Information:')
    print('📍 Place ID: ' .. game.PlaceId)
    print('🆔 Job ID: ' .. game.JobId)
    print('🔗 Simple Server ID: ' .. simpleID)
    print('📦 Encoded Server ID: ' .. encodedID)
    print("By @DeepGit")

    copyToClipboard(simpleID)

    game.Players.LocalPlayer:WaitForChild('PlayerGui'):SetTopbarTransparency(1)

    local message =
        'Server ID скопирован!\nИспользуй второй скрипт для входа.'
    game.StarterGui:SetCore('SendNotification', {
        Title = '✅ Готово!',
        Text = message,
        Duration = 5,
    })
end

main()
