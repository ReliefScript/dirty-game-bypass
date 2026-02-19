local function RandomString(Length)
    local Compile = {}
    for _ = 1, Length do
        local C = math.random(52)
        Compile[_] = utf8.char(C < 27 and C + 96 or C + 38)
    end
    return table.concat(Compile)
end

local function Convert(Text, FillLength)
    local Compile = ""
    local Letters = Text:split("")
    for _, Letter in Letters do
        if _ == Letters then
            Compile ..= Letter
        else
            Compile ..= ("%s<%s/>"):format(Letter, RandomString(FillLength))
        end
    end
    return Compile
end

local UI = getgenv().UI or loadstring(game:HttpGet("https://raw.githubusercontent.com/ReliefScript/mogware/refs/heads/main/main.lua"))()
if not getgenv().UI then
	getgenv().UI = UI
end

local Window = UI:Window()

local Chat = Window:Tab("Chat")
local Shout = Window:Tab("Shout")

local Bypass = Chat:Section("Bypass")
local Util = Chat:Section("Util")

local Current = ""

Bypass:TextBox("Message", function(Txt)
	Current = Txt
end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Send = ReplicatedStorage.CustomChat_Resources.SendMessage
local ShoutRemote = ReplicatedStorage.Remotes.ShoutEvent

Bypass:Button("Send", function()
	Send:FireServer(Convert(Current, 2))
end)

Util:Button("Glitch Chat", function()
	Send:FireServer(`<font size='9999999'>{("m"):rep(40)}</font>`)
end)

local SSec = Shout:Section("Shout")

local SMsg = ""

SSec:TextBox("Message", function(Txt)
	SMsg = Txt
end)

SSec:Button("Send", function()
	ShoutRemote:FireServer(SMsg)
end)
