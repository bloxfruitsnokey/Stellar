loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()

-- =========================
-- AURORA UI
-- =========================
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/bloxfruitsnokey/Stellar/refs/heads/main/Glacier/ui.luau"))()

local Window = Library:Window({
    Name = "Glacier Hub",
    SubName = "Blox Fruits",
    Logo = "rbxassetid://115547644091317",
})

local function AuroraParagraph(section, title, desc)
    local label = section:Label(tostring(title) .. " " .. tostring(desc or ""))
    local element = {}
    function element:SetDesc(value)
        label:SetText(tostring(title) .. " " .. tostring(value or ""))
    end
    return element
end

local function AuroraSetScale(scale)
    if not Window or not Window.Items or not Window.Items["MainFrame"] then
        return
    end

    local mainFrame = Window.Items["MainFrame"].Instance
    local uiScale = mainFrame:FindFirstChildOfClass("UIScale")
    if not uiScale then
        uiScale = Instance.new("UIScale")
        uiScale.Parent = mainFrame
    end
    uiScale.Scale = scale
end

local Page_Info = Window:Page({ Name = 'Info And Status', Icon = 'rbxassetid://10723415903' })
local Page_Main = Window:Page({ Name = 'Farming', Icon = 'rbxassetid://7733960981' })
local Page_Settings = Window:Page({ Name = 'Setting', Icon = 'rbxassetid://7734053495' })
local Page_Fish = Window:Page({ Name = 'Fishing', Icon = 'rbxassetid://127664059821666' })
local Page_Quests = Window:Page({ Name = 'Quest And Item', Icon = 'rbxassetid://13075622619' })
local Page_SeaEvent = Window:Page({ Name = 'Sea Event', Icon = 'rbxassetid://10747376931' })
local Page_Prehistoric = Window:Page({ Name = 'Volcano Event', Icon = 'rbxassetid://10734981750' })
local Page_Race = Window:Page({ Name = 'Mirage And Race', Icon = 'rbxassetid://11162889532' })
local Page_Esp = Window:Page({ Name = 'Stats And Esp', Icon = 'rbxassetid://7040410130' })
local Page_Raids = Window:Page({ Name = 'Fruit And Raid', Icon = 'rbxassetid://11155986081' })
local Page_Combat = Window:Page({ Name = 'Local Player', Icon = 'rbxassetid://13075651575' })
local Page_Travel = Window:Page({ Name = 'Teleport', Icon = 'rbxassetid://10723434557' })
local Page_Shop = Window:Page({ Name = 'Shopping', Icon = 'rbxassetid://6031265976' })
local Page_Misc = Window:Page({ Name = 'Miscellaneous', Icon = 'rbxassetid://10709783577' })

local Section_Info
local Section_Main = Page_Main:Section({ Name = "General" })
local Section_Settings
local Section_Fish
local Section_Quests = Page_Quests:Section({ Name = "General" })
local Section_SeaEvent = Page_SeaEvent:Section({ Name = "General" })
local Section_Prehistoric
local Section_Race
local Section_Esp
local Section_Raids
local Section_Combat
local Section_Travel
local Section_Shop
local Section_Misc



-- ====================================================================
-- INFO AND STATUS
-- ====================================================================
Section_Info = Page_Info:Section({ Name = 'Status Server' })

-- Discord Invite
Section_Info:Button({
    Name = "Discord Community",
    Desc = "Copy link discord community",
    Callback = function()
        setclipboard('https://discord.gg/SE3Fg6nfWD')

        game:GetService("StarterGui"):SetCore("SendNotification", {
            Name = "Discord Community",
            Text = "Link discord copied successfully!",
            Duration = 5
        })
    end
})

-- Game Time
local GameTime = AuroraParagraph(Section_Info, "Game Time", "")
function UpdateGameTime()
    local GameTimeValue = math.floor(workspace.DistributedGameTime + 0.5)
    local Hour = math.floor(GameTimeValue / (60^2)) % 24
    local Minute = math.floor(GameTimeValue / (60^1)) % 60
    local Second = math.floor(GameTimeValue / (60^0)) % 60
    GameTime:SetDesc(Hour.." Hour (h) "..Minute.." Minute (m) "..Second.." Second (s)")
end

spawn(function()
    while true do
        UpdateGameTime()
        wait(1)
    end
end)

-- Mirage Island
local MirageCheck = AuroraParagraph(Section_Info, "Mirage Island", "Status: ")
local previousMirageStatus = ""
spawn(function()
    pcall(function()
        while true do
            wait(1)            
            local mirageIslandExists = game.Workspace._WorldOrigin.Locations:FindFirstChild('Mirage Island') ~= nil
            local currentStatus = mirageIslandExists and '✅' or '❌'
            if currentStatus ~= previousMirageStatus then
                MirageCheck:SetDesc('Status: ' .. currentStatus)
                previousMirageStatus = currentStatus
            end
        end
    end)
end)

-- Kitsune Island
local KitsuneCheck = AuroraParagraph(Section_Info, "Kitsune Island", "Status: ")
local previousKitsuneStatus = ""
spawn(function()
    while task.wait(1) do
        pcall(function()
        local currentStatus = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") and '✅' or '❌'
        if currentStatus ~= previousKitsuneStatus then
            KitsuneCheck:SetDesc('Status: ' .. currentStatus)
            previousKitsuneStatus = currentStatus
        end
        end)
    end
end)

-- Prehistoric Island
local PrehistoricCheck = AuroraParagraph(Section_Info, "Prehistoric Island", "Status: ")
local previousPrehistoricStatus = ""
task.spawn(function()
    while task.wait(1) do
        pcall(function()
        local currentStatus = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") and '✅' or '❌'
        if currentStatus ~= previousPrehistoricStatus then
            PrehistoricCheck:SetDesc("Status: " .. currentStatus)
            previousPrehistoricStatus = currentStatus
        end
        end)
    end
end)

-- Frozen Dimension
local FrozenCheck = AuroraParagraph(Section_Info, "Frozen Dimension", "Status: ")
local previousFrozenStatus = ""
spawn(function()
    while wait(1) do
        pcall(function()
        local currentStatus = game.Workspace._WorldOrigin.Locations:FindFirstChild('Frozen Dimension') and '✅' or '❌'
        if currentStatus ~= previousFrozenStatus then
            FrozenCheck:SetDesc('Status: ' .. currentStatus)
            previousFrozenStatus = currentStatus
        end
        end)
    end
end)

-- Rip Indra
local RipIndraCheck = AuroraParagraph(Section_Info, "Rip Indra", "Status: ")
local previousRipStatus = ""
spawn(function()
    while wait(1) do
        pcall(function()
        local currentStatus = (game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form") or 
                               game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and '✅' or '❌'
        if currentStatus ~= previousRipStatus then
            RipIndraCheck:SetDesc("Status: " .. currentStatus)
            previousRipStatus = currentStatus
        end
        end)
    end
end)

-- Dough King
local DoughKingCheck = AuroraParagraph(Section_Info, "Dough King", "Status: ")
local previousDoughStatus = ""
spawn(function()
    while wait(1) do
        pcall(function()
        local currentStatus = (game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") or 
                               game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and '✅' or '❌'
        if currentStatus ~= previousDoughStatus then
            DoughKingCheck:SetDesc("Status: " .. currentStatus)
            previousDoughStatus = currentStatus
        end
        end)
    end
end)

-- Full Moon
local FullMoonCheck = AuroraParagraph(Section_Info, "Full Moon", "")
task.spawn(function()
    while task.wait(1) do
        pcall(function()
        local moonTextureId = game:GetService("Lighting").Sky.MoonTextureId
        local moonStatus = "Moon: 0/5"
        
        if moonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
            moonStatus = "Moon: 5/5 (Full Moon) ✅"
        elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
            moonStatus = "Moon: 4/5"
        elseif moonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
            moonStatus = "Moon: 3/5"
        elseif moonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
            moonStatus = "Moon: 2/5"
        elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
            moonStatus = "Moon: 1/5"
        end
        
        FullMoonCheck:SetDesc(moonStatus)
        end)
    end
end)

-- Legendary Sword
local LegendarySwordCheck = AuroraParagraph(Section_Info, "Legendary Sword", "Status: ")
spawn(function()
    -- Status only READS what you own. It used to call LegendarySwordDealer "1"/"2"/"3" every second, which are the
    -- purchase calls ("1" asks which sword is on offer, "2" buys it; the "Buy Legendary Sword" button uses them): standing near the dealer with enough
    -- beli, this label could silently buy swords.
    while wait(5) do
        pcall(function()
            local owned = {}
            for _, name in ipairs({"Shizu", "Saishi", "Oroshi"}) do -- renamed in game from Shisui/Wando/Saddi
                if GetWP(name) then table.insert(owned, name .. " ✅") end
            end
            LegendarySwordCheck:SetDesc(#owned > 0 and table.concat(owned, ", ") or "Not Found")
        end)
    end
end)

-- Cake Prince
local CakePrinceStatus = AuroraParagraph(Section_Info, "Cake Prince", "")
spawn(function()
    while wait(1) do
        -- the server answers with the boss MODEL (not a string) once he has spawned; string.len on it threw and
        -- killed this loop permanently
        local okCP, cakePrince = pcall(function() return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner") end)
        local killStatus = "Cake Prince: ✅"
        if okCP and type(cakePrince) == "string" and string.len(cakePrince) >= 86 then
            local killCount = string.sub(cakePrince, 39, 41)
            killStatus = "Killed: " .. killCount
        end
        CakePrinceStatus:SetDesc(killStatus)
    end
end)

-- Bone
local BoneCount = AuroraParagraph(Section_Info, "Bone", "")
spawn(function()
    while wait(1) do
        pcall(function()
        local bones = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
        BoneCount:SetDesc("You Have: " .. tostring(bones) .. " Bones")
        end)
    end
end)



-- ====================================================================
-- FARMING
-- ====================================================================
-- Select Weapon
local RFSubmarineWorkerSpeak = replicated.Modules.Net["RF/SubmarineWorkerSpeak"]
WeaponDropdown = Section_Main:Dropdown({
    Name = "Select Weapon",
    Items = {"Melee","Sword","Blox Fruit","Gun"},
    Default = "Melee",
    Callback = function(Value)
    _G.ChooseWP = Value
end})

-- UI Scale
Section_Main:Dropdown({
    Name = "UI Scale",
    Items = {"Small", "Normal", "Big"},
    Default = "Normal",
    Callback = function(Value)
        local scales = {Small = 0.8, Normal = 1.0, Big = 1.2}
        AuroraSetScale(scales[Value])
    end
})

-- =================
-- Farming (Level, Nearest, Factory Raid, Pirate Raid, Ectoplasm)
-- =================
Section_Main = Page_Main:Section({ Name = 'Farming' })
FarmLevel = Section_Main:Toggle({
    Name = "Auto Farm Level",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.Level = Value
        if not Value then
            alreadyTeleported = false
            teleporting = false
        end
    end
})
local alreadyTeleported = false
local teleporting = false

ClosetMons = Section_Main:Toggle({
Name = "Auto Farm Nearest",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoFarmNear = Value
end})

FactoryRaids = Section_Main:Toggle({
Name = "Auto Factory Raid",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoFactory = Value
end})

CastleRaids = Section_Main:Toggle({
Name = "Auto Pirate Raid",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoRaidCastle = Value
end})

Ecto = Section_Main:Toggle({
Name = "Auto Farm Ectoplasm",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoEctoplasm = Value
end})

-- =================
-- Chest
-- =================
Section_Main = Page_Main:Section({ Name = 'Chest' })
ChestTW = Section_Main:Toggle({
Name = "Auto Farm Chest",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoFarmChest = Value
end})

ChestBP = Section_Main:Toggle({
    Name = "Auto Chest Bypass",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.AutoChestBP = Value

        if Value then
            local LocalPlayer = game:GetService("Players").LocalPlayer
            local IsFarming = false
            local UncheckedChests = {}
            local FirstRun = true

            local function getCharacter()
                if not LocalPlayer.Character then
                    LocalPlayer.CharacterAdded:Wait()
                end
                LocalPlayer.Character:WaitForChild("HumanoidRootPart")
                return LocalPlayer.Character
            end

            local function getChestsSorted()
                if FirstRun then
                    FirstRun = false
                    for _, Object in pairs(game:GetDescendants()) do
                        if Object.Name:find("Chest") and Object.ClassName == "Part" then
                            table.insert(UncheckedChests, Object)
                        end
                    end
                end

                local Chests = {}
                for _, Chest in pairs(UncheckedChests) do
                    if Chest:FindFirstChild("TouchInterest") then
                        table.insert(Chests, Chest)
                    end
                end

                local RootPart = getCharacter().LowerTorso
                table.sort(Chests, function(a, b)
                    return (RootPart.Position - a.Position).Magnitude < (RootPart.Position - b.Position).Magnitude
                end)
                return Chests
            end

            local function runChestLoop()
                if IsFarming then return end
                IsFarming = true

                task.spawn(function()
                    while _G.AutoChestBP and LocalPlayer.Character and LocalPlayer.Character.Parent do
                        local Chests = getChestsSorted()
                        if #Chests > 0 then
                            local RootPart = getCharacter().HumanoidRootPart
                            RootPart.CFrame = Chests[1].CFrame
                        end
                        task.wait(0.1)
                    end
                    IsFarming = false
                end)
            end

            LocalPlayer.CharacterAdded:Connect(function()
                getCharacter()
                task.wait(0.5)
                if _G.AutoChestBP then
                    runChestLoop()
                end
            end)

            runChestLoop()
        end
    end
})

StopI = Section_Main:Toggle({
Name = "Stop Farm for FOD & Chalice",
Desc = "",
Default = true,
Callback = function(Value)
    _G.StopWhenChalice = Value
end})

-- =================
-- Berry
-- =================
Section_Main = Page_Main:Section({ Name = 'Berry' })
Berry = Section_Main:Toggle({
Name = "Auto Farm Berry",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoBerry = Value
end})

BerryH = Section_Main:Toggle({
Name = "Auto Farm Berry + Hop",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoBerryH = Value
end})

-- =================
-- Farm Mob
-- =================
Section_Main = Page_Main:Section({ Name = 'Farm Mob' })
if World1 then
    Section_Main:Dropdown({
        Name = "Select Mob",
        Default = Bandit,
        Items = {
            "Bandit", "Monkey", "Gorilla", "Pirate", "Brute",
            "Desert Bandit", "Desert Officer", "Snow Bandit", "Snowman",
            "Chief Petty Officer", "Sky Bandit", "Dark Master", "Toga Warrior",
            "Gladiator", "Military Soldier", "Military Spy",
            "Fishman Warrior", "Fishman Commando",
            "God's Guard", "Shanda", "Royal Squad", "Royal Soldier",
            "Galley Pirate", "Galley Captain",
        },
        Callback = function(Value)
            getgenv().SelectMob = Value
        end
    })
end
if World2 then
    Section_Main:Dropdown({
        Name = "Select Mob",
        Default = Raider,
        Items = {
            "Raider", "Mercenary", "Swan Pirate", "Factory Staff",
            "Marine Lieutenant", "Marine Captain", "Zombie", "Vampire",
            "Snow Trooper", "Winter Warrior", "Lab Subordinate",
            "Horned Warrior", "Magma Ninja", "Lava Pirate",
            "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer",
            "Arctic Warrior", "Snow Lurker", "Sea Soldier", "Water Fighter",
        },
        Callback = function(Value)
            getgenv().SelectMob = Value
        end
    })
end
if World3 then
    Section_Main:Dropdown({
        Name = "Select Mob",
        Items = {
            "Pirate Millionaire", "Dragon Crew Warrior", "Dragon Crew Archer",
            "Female Islander", "Giant Islander", "Marine Commodore",
            "Marine Rear Admiral", "Fishman Raider", "Fishman Captain",
            "Forest Pirate", "Mythological Pirate", "Jungle Pirate",
            "Musketeer Pirate", "Reborn Skeleton", "Living Zombie",
            "Demonic Soul", "Posessed Mummy", "Peanut Scout",
            "Peanut President", "Ice Cream Chef", "Ice Cream Commander",
            "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker",
            "Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief",
            "Candy Rebel", "Candy Pirate", "Snow Demon", "Isle Outlaw",
            "Island Boy", "Sun-kissed Warrior", "Isle Champion",
        },
        Callback = function(Value)
            getgenv().SelectMob = Value
        end
    })
end

Section_Main:Toggle({
    Name = "Auto Farm Mob",
    Default = false,
    Callback = function(Value)
        _G.AutoKillMob = Value
    end
})

-- =================
-- All Island
-- =================
Section_Main = Page_Main:Section({ Name = 'Farm Island' })
Section_Main:Dropdown({
    Name = "Select Island",
    Items = (function()
        local list = {}
        for k in pairs(Core.Island or {}) do table.insert(list, k) end
        table.sort(list)
        return list
    end)(),
    Callback = function(Value)
        _G.SelectIsland = Value
    end
})
local IslandData = Core.Island

Section_Main:Toggle({
    Name = "Auto Farm Island",
    Default = false,
    Callback = function(Value)
        _G.AutoFarmIsland = Value
    end
})

-- =================
-- Elit Hunter
-- =================
Section_Main = Page_Main:Section({ Name = 'Elite Hunter' })

local EliteHunter = AuroraParagraph(Section_Main, "Elite Hunter", "Status: ❌ | Killed: 0")

spawn(function()
    while wait(1) do
        local currentStatus = (
            game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or
            game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or
            game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or
            game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or
            game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or
            game:GetService("Workspace").Enemies:FindFirstChild("Urban")
        ) and "✅" or "❌"

        local ok, progress = pcall(function()
            return replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
        end)

        local progressStr = tostring((ok and progress) or 0)

        EliteHunter:SetDesc(
            "Status: " .. currentStatus .. " | Killed: " .. progressStr
        )
    end
end)

EliteQ = Section_Main:Toggle({
    Name = "Auto Farm Elite Hunter",
    Desc = "",
    Default = false,
    Callback = function(Value)
    _G.FarmEliteHunt = Value
end})

EliteH = Section_Main:Toggle({
	Name = "Auto Farm Elite Hunter + Hop",
	Desc = "",
	Default = false,
	Callback = function(Value)
	_G.FarmEliteH = Value
end})

-- =================
-- Rip Indra (Rip Indra, Unlock Haki)
-- =================
Section_Main = Page_Main:Section({ Name = 'Rip Indra' })
Section_Main:Toggle({
Name = "Auto Farm Rip Indra",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoRipIngay = Value
end})

Section_Main:Toggle({
Name = "Auto Unlocked Haki",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoUnHaki = Value
end})

-- =================
-- Cake Prince (Cake Prince, Dough King)
-- =================
Section_Main = Page_Main:Section({ Name = 'Cake Prince' })
local MobKilled = AuroraParagraph(Section_Main, "Cake Princes", "")
spawn(function()
    while wait(0.2) do
        pcall(function()
            local Killed = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")
            if Killed then
                MobKilled:SetDesc("Killed : " .. (500 - tonumber(Killed) or 0))
            end
        end)
    end
end)

Cake = Section_Main:Toggle({
    Name = "Auto Farm Cake Prince",
    Desc = "",
    Default = false,
    Callback = function(Value)
    _G.Auto_Cake_Prince = Value
end
})

CakeQ = Section_Main:Toggle({
Name = "Accept Quests",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AcceptQuestC = Value
end
})

CakeSM = Section_Main:Toggle({
    Name = "Auto Summon Cake Prince",
    Desc = "",
    Default = false,
    Callback = function(Value)
    _G.AutoSpawnCP = Value
end})

Section_Main:Toggle({
    Name = "Auto Farm Dough King",
    Default = false,
    Callback = function(Value)
        _G.AutoAttackDoughKing = Value
    end
})

Section_Main:Toggle({
    Name = "Auto Farm Dough King Fully",
    Default = false,
    Callback = function(Value)
        _G.AutoDoughKing = Value
    end
})

Section_Main:Toggle({
    Name = "Auto Farm Dough King + Hop",
    Default = false,
    Callback = function(Value)
        _G.AutoHop_Dough = Value
    end
})

-- =================
-- Bone
-- =================
Section_Main = Page_Main:Section({ Name = 'Bone' })
local CheckingBone = AuroraParagraph(Section_Main, "Bones", "")
spawn(function()
    while wait(1) do
        pcall(function()
            local bonesCount = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
            CheckingBone:SetDesc("Bones : " .. tostring(bonesCount))
        end)
    end
end)

Section_Main:Toggle({
    Name = "Auto Farm Bone",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.AutoFarm_Bone = Value
    end
})

BoneQ = Section_Main:Toggle({
Name = "Accept Quests",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AcceptQuestB = Value
end
})

RanBone = Section_Main:Toggle({
Name = "Auto Random Bones",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Random_Bone = Value
end})

Section_Main:Toggle({
Name = "Auto Soul Reaper",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoHytHallow = Value
end})

Lucky = Section_Main:Toggle({
Name = "Auto Try Luck Gravestone",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TryLucky = Value
end})

Pray = Section_Main:Toggle({
Name = "Auto Pray Gravestone",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Praying = Value
end})

-- =================
-- Tyrant of the Skies
-- =================
Section_Main = Page_Main:Section({ Name = 'Tyrant of the Skies' })
local TyrantStatus = AuroraParagraph(Section_Main, "Boss Spawn", "")
spawn(function()
    pcall(function()
        while wait(1) do
            if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                TyrantStatus:SetDesc("✅")
            else
                TyrantStatus:SetDesc("❌")
            end
        end
    end)
end)

local EyeStatus = AuroraParagraph(Section_Main, "Check Status Eyes", "")
task.spawn(function()
    local alerted = false
    while task.wait(1) do
        -- Tiki Outpost is streamed out when you are far away; the unprotected call threw and killed this thread for good
        local okEye, current, full = pcall(Check_Eye)
        if okEye then
            EyeStatus:SetDesc("Eyes: " .. current .. "/4")

            if full and not alerted then
                alerted = true
            elseif not full then
                alerted = false
            end
        end
    end
end)

FarmTyrant = Section_Main:Toggle({
Name = "Auto Farm Tyrant of the Skies",
Desc = "",
Default = false,
Callback = function(Value) 
    _G.FarmTyrant = Value 
end})

FarmPhaBinh = Section_Main:Toggle({
Name = "Auto Summon Tyrant of the Skies",
Desc = "",
Default = false,
Callback = function(Value)
    _G.FarmPhaBinh = Value
end})

-- =================
-- Materia
-- =================
Section_Main = Page_Main:Section({ Name = 'Material' })
Test = Section_Main:Dropdown({
Name = "Select Material",
Desc = "",
Items = MaterialList,
Callback = function(Value)
	getgenv().SelectMaterial = Value
end
})

Toggle = Section_Main:Toggle({
Name = "Auto Farm Material",
Desc = "",
Default = false,
Callback = function(Value)
    getgenv().AutoMaterial = Value
end
})

-- =================
-- Boss
-- =================
Section_Main = Page_Main:Section({ Name = 'Boss' })
BossDropdown = Section_Main:Dropdown({
Name = "Select Boss",
Desc = "",
Items = BossList,
Callback = function(value)
	_G.FindBoss = value
end
})

FarmBoss = Section_Main:Toggle({
    Name = "Auto Farm Boss",
    Desc = "",
    Default = false,
    Callback = function(value)
        _G.FarmBoss = value
    end
})

BossQ = Section_Main:Toggle({
    Name = "Accept Quests",
    Desc = "",
    Default = true,
    Callback = function(Value)
        _G.AcceptQuestBoss = Value
    end
})

FarmAllBoss = Section_Main:Toggle({
   Name = "Auto Farm All Boss",
    Default = false,
Callback = function(Value)
    _G.AutoFarmAllBoss = Value
end})

-- =================
-- Mastery
-- =================
Section_Main = Page_Main:Section({ Name = 'Mastery' })
local posMastery = {"Cake","Bone"}
local Mastery_Config = Section_Main:Dropdown({
Name = "Choose Island",
		Desc = "",
		Items = posMastery,
		Default = Bone,
		Callback = function(Value)
  SelectIsland = Value
end})

Section_Main:Slider({
	Name = "NPC Health % Switch to Weapon",
	Desc = "Switches to mastery weapon moves when NPC HP drops below this percent",
	Min = 10,
	Max = 95,
	Default = 70,
	Callback = function(Y)
		_G.MasteryHealthPct = Y;
	end,
});

Section_Main:Dropdown({
    Name = "Select Skills",
    Desc = "Select which skills to spam (locked skills are auto-skipped)",
    Items = {"Z", "X", "C", "V", "F", "Y"},
    Default = {"Z", "X", "C", "V", "F"},
    Multi = true,
    Callback = function(Value)
        _G.SelectedMasterySkills = Value
    end
})

local MasteryFruits = Section_Main:Toggle({
Name = "Auto Mastery Fruits",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FarmMastery_Dev = Value
end})

local MasteryGun = Section_Main:Toggle({
Name = "Auto Mastery Gun",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FarmMastery_G = Value
end})

local MasterySword = Section_Main:Toggle({
Name = "Auto Mastery All Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FarmMastery_S = Value
end})



-- ====================================================================
-- SETTING
-- ====================================================================
Section_Settings = Page_Settings:Section({ Name = 'Setting' })
Initialize = Section_Settings:Toggle({
Name = "Fast Attack",
Desc = "",
Default = true,
Callback = function(Value)
  _G.Seriality = Value
end})

Bringmob = Section_Settings:Toggle({
Name = "Bring Mobs",
Desc = "",
Default = true,
Callback = function(Value)
  _B = Value
end})

Section_Settings:Toggle({
    Name = "Auto Hop Server with time",
    Default = false,
    Callback = function(Value)
        _G.AutoHopServer = Value
        if not Value then
            _G.HopTimer = nil
        end
    end
})

Section_Settings:Slider({
    Name = "Hop Delay (Minutes)",
    Min = 5,
    Max = 120,
    Default = 30,
        Decimals = 0,
    Callback = function(Value)
        _G.HopDelay = Value * 60
    end
})

Section_Settings:Toggle({
    Name = "Auto Set Spawn Point",
    Default = false,
    Callback = function(Value)
        getgenv().Set = Value
        if Value then
            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
            end)
        end
    end
})

BusuAura = Section_Settings:Toggle({
Name = "Auto Turn on Buso",
Desc = "",
Default = true,
Callback = function(Value)
  Boud = Value
end})
Section_Settings:Toggle({
    Name = "Auto Haki Observation",
    Default = false,
    Callback = function(Value)
        getgenv().Observation = Value
    end
})

RaceV3Aura = Section_Settings:Toggle({
Name = "Auto Turn on Race V3",
Desc = "",
Default = false,
Flag = "AutoTurnonRaceV3",
Callback = function(Value)
  _G.RaceClickAutov3 = Value
end})

RaceV4Aura = Section_Settings:Toggle({
Name = "Auto Turn on Race V4",
Desc = "",
Default = false,
Callback = function(Value)
  _G.RaceClickAutov4 = Value
end})

RandomAround = Section_Settings:Toggle({
Name = "Auto Turn on Spin  xyz",
Desc = "",
Default = false,
Callback = function(Value)
  RandomCFrame = Value
end})

SafeModes = Section_Settings:Toggle({
Name = "Safe Mode",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Safemode = Value
end})

DisableHitVFX = Section_Settings:Toggle({
    Name = "Remove Hit VFX",
    Desc = "Removes slash and sword visual effects for better visibility",
    Default = false,
    Callback = function(Value)
        _G.DestroyHit = Value
    end
})

local HitEffects = {"SlashHit", "CurvedRing", "SwordSlash", "SlashTail"}
RmvVFX = Section_Settings:Toggle({
Name = "Remove Death & Respawned VFX",
Desc = "",
Default = false,
Callback = function(Value)
  RDeath = Value
end})

DisblesNotify = Section_Settings:Toggle({
Name = "Disable Notify",
Desc = "",
Default = false,
Callback = function(Value)
  RemoveDamage = Value
end})

Section_Settings:Toggle({
    Name = "Anti AFK",
    Default = true,
    Callback = function(Value)
        if Value then
            local vu = game:GetService("VirtualUser")
            repeat wait() until game:IsLoaded()
            game:GetService("Players").LocalPlayer.Idled:Connect(function()
                vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                wait(1)
                vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end)
        end
    end
})

Section_Settings:Toggle({
    Name = "Auto Anti - Admin Join Server",
    Desc = "",
    Default = true,
    Callback = function(Value)
        getgenv().HopServerAdmin = Value
    end
})

Section_Settings:Toggle({
    Name = "No Clip",
    Default = false,
    Callback = function(Value)
        getgenv().NoClip = Value
    end
})



-- ====================================================================
-- FISHING
-- ====================================================================
Section_Fish = Page_Fish:Section({ Name = 'Fishing' })
Section_Fish:Dropdown({
    Name = "Select Fishing Rod",
    Desc = "",
    Items = {"Fishing Rod", "Gold Rod", "Shark Rod", "Shell Rod", "Treasure Rod"},
    Default = "Fishing Rod",
    Callback = function(Value)
        _G.SelectedRod = Value
    end
})

BaitDropdown = Section_Fish:Dropdown({
    Name = "Select Bait",
    Desc = "",
    Items = {"Basic Bait", "Kelp Bait", "Good Bait", "Abyssal Bait", "Frozen Bait", "Epic Bait", "Carnivore Bait"},
    Default = "Basic Bait",
    Callback = function(Value)
        _G.SelectedBait = Value
        if _G.AutoBuyBait then
            pcall(function()
                Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
            end)
        end
    end
})

BuyBaitToggle = Section_Fish:Toggle({
    Name = "Auto Buy Bait",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.AutoBuyBait = Value
        if Value then
            pcall(function()
                Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
            end)
        end
    end
})

FishingToggle = Section_Fish:Toggle({
    Name = "Auto Fishing",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.AutoFishing = Value
    end
})

SellFishToggle = Section_Fish:Toggle({
    Name = "Auto Sell Fish",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.AutoSellFish = Value

        if Value then
            pcall(function()
                Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
            end)
        end
    end
})

FishingQ = Section_Fish:Toggle({
Name = "Auto Quest Fishing",
Desc = "",
Default = false,
Callback = function(Value)
    _G.AutoFishingQuest = Value
end})

QuestToggle = Section_Fish:Toggle({
    Name = "Auto Complete Quest",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.AutoQuestComplete = Value

        if Value then
            pcall(function()
                Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
            end)
        end
    end
})

SpamSkillZ = Section_Fish:Toggle({
Name = "Auto Spam Skill Z",
Desc = "",
Default = false,
Callback = function(Value)
    _G.AutoSkillZ = Value
end})




-- ====================================================================
-- QUEST AND ITEM
-- ====================================================================
TravelDress = Section_Quests:Toggle({
Name = "Auto Quest Sea 2",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TravelDres = Value
end})

Zou = Section_Quests:Toggle({
Name = "Auto Quest Sea 3",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoZou = Value
end})

-- =================
-- Tushita + Yama
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Tushita + Yama' })
Q = Section_Quests:Toggle({
Name = "Auto Tushita Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Tushita = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Yama Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Yama = Value
end})

-- =================
-- Skull Guitar
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Skull Guitar' })
local CheckSoul = AuroraParagraph(Section_Quests, "Skull Guitar Quests", "")
spawn(function()
    while wait(0.2) do
        pcall(function()
            if Quest1 == true then 
                CheckSoul:SetDesc("Quest Number : Quest1")
            elseif Quest2 == true then 
                CheckSoul:SetDesc("Quest Number : Quest2")
            elseif Quest3 == true then 
                CheckSoul:SetDesc("Quest Number : Quest3")
            elseif Quest4 == true then 
                CheckSoul:SetDesc("Quest Number : Quest4")
            elseif GetWP("Skull Guitar") then 
                CheckSoul:SetDesc("Quest Number : Collect!!")
            else 
                CheckSoul:SetDesc("Quest Number : No Quest!!")
            end
        end)
    end
end)

Section_Quests:Toggle({
Name = "Auto Skull Guitar",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Soul_Guitar = Value
end})

Section_Quests:Toggle({
Name = "Auto Farm Material Skull Guitar",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoMatSoul = Value
end})

-- =================
-- CDK
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Cursed Dual Katana' })
local CheckCDK = AuroraParagraph(Section_Quests, "Number Cursed Dual Katana quests", "Quest Numbers :")
spawn(function()  
    while wait(0.2) do 
        if QuestYama_1 == true then 
            CheckCDK:SetDesc("Quest Numbers : yama quest 1") 
        elseif QuestYama_2 == true then
            CheckCDK:SetDesc("Quest Numbers : yama quest 2") 
        elseif QuestYama_3 == true then
            CheckCDK:SetDesc("Quest Numbers : yama quest 3") 
        elseif QuestTushita_1 == true then
            CheckCDK:SetDesc("Quest Numbers : tushita quest 1") 
        elseif QuestTushita_2 == true then
            CheckCDK:SetDesc("Quest Numbers : tushita quest 2") 
        elseif GetWP("Cursed Dual Katana") then
            CheckCDK:SetDesc("Quest Numbers : CDK done!!")
        end 
    end
end)
Q = Section_Quests:Toggle({
Name = "Auto Get CDK Last Quest",
Desc = "",
Default = false,
Callback = function(Value)
  _G.CDK = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Yama CDK",
Desc = "",
Default = false,
Callback = function(Value)
  _G.CDK_YM = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Tushita CDK",
Desc = "",
Default = false,
Callback = function(Value)
  _G.CDK_TS = Value
end})

-- =================
-- TTK
-- =================
Section_Quests = Page_Quests:Section({ Name = 'True Triple Katana' })
Section_Quests:Button({
Name = "Buy Legendary Sword",
Desc = "",
Callback = function()
  replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer","1")
  replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer","2")
  replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer","3")
end})

Section_Quests:Button({
Name = "Buy True Triple Katana Sword",
Desc = "",
Callback = function()
  replicated.Remotes.CommF_:InvokeServer("MysteriousMan","2")
end})

Q = Section_Quests:Toggle({
Name = "Tween to Legendary Sword Dealer",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Tp_LgS = Value
end})


-- =================
-- Rengoku
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Rengoku' })
Q = Section_Quests:Toggle({
Name = "Auto Rengoku Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.IceBossRen = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Key Rengoku",
Desc = "",
Default = false,
Callback = function(Value)
  _G.KeysRen = Value
end})

-- =================
-- All Sword
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Sword' })
Q = Section_Quests:Toggle({
Name = "Auto Pole V1",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoPole = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Pole V2",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoPoleV2 = Value
end})

Section_Quests:Toggle({
Name = "Auto Saw Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoSaw = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Saber Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoSaber = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Warden Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.WardenBoss = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Long Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.LongsWord = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Canvendish Sword",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Cavender = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Twin Hooks",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TwinHook = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Bigmom",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoBigmom = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Midnight Blade",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoEcBoss = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Black Spikey",
Desc = "",
Default = false,
Callback = function(Value)
  _G.BlackSpikey = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Dragon Trident",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoTridentW2 = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Bisento V2",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Greybeard = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Dark Blade V3",
Desc = "",
Default = false,
Callback = function(Value)
  _G.DarkBladev3 = Value
end})

-- =================
-- Accessories
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Accessories' })
Q = Section_Quests:Toggle({
Name = "Auto Usoap's Hat",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoGetUsoap = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Marine Coat",
Desc = "",
Default = false,
Callback = function(Value)
  _G.MarinesCoat = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Swan Coat",
Desc = "",
Default = false,
Callback = function(Value)
  _G.SwanCoat = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Swan Glasses",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_SwanGG = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Lei Accessory",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoKilo = Value
end})

-- =================
-- Gun
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Gun' })
Q = Section_Quests:Toggle({
Name = "Auto Serpent Bow",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoSerpentBow = Value
end})

-- =================
-- Other
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Other' })
Q = Section_Quests:Toggle({
Name = "Auto Cybrog",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoColShad = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Darkbeard",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Def_DarkCoat = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Unlocked DonSwan",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_DonAcces = Value
end})

Bartilo = Section_Quests:Toggle({
Name = "Auto Done Bartilo Quest",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Bartilo_Quest = Value
end})

CitizenQ = Section_Quests:Toggle({
Name = "Auto Done Citizen Quest",
Desc = "",
Default = false,
Callback = function(Value)
  _G.CitizenQuest = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Training Dummy",
Desc = "",
Default = false,
Callback = function(Value)
  _G.DummyMan = Value
end})

-- =================
-- Haki Color
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Haki Color' })
Section_Quests:Button({
Name = "Buy Buso Colors",
Desc = "",
Callback = function()
  replicated.Remotes.CommF_:InvokeServer("ColorsDealer","2")
end})

Q = Section_Quests:Toggle({
Name = "Auto Rainbow Haki",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Rainbow_Haki = Value
end})

Q = Section_Quests:Toggle({
Name = "Accept Rainbow Haki Quest",
Desc = "",
Default = false,
Callback = function(Value)
  _G.GetQFast = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Teleport Barista Cousin",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Tp_MasterA = Value
end})

-- =================
-- Observation
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Observation' })
Q = Section_Quests:Toggle({
Name = "Auto Farm Observation",
Desc = "",
Default = false,
Callback = function(Value)
  _G.obsFarm = Value
end})

Q = Section_Quests:Toggle({
Name = "Auto Observation V2",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoKenVTWO = Value
end})

-- =================
-- Fighting Style
-- =================
Section_Quests = Page_Quests:Section({ Name = 'Fighting Style' })
SuperHuman = Section_Quests:Toggle({
Name = "Auto Superhuman",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_SuperHuman = Value
end})
DeathStep = Section_Quests:Toggle({
Name = "Auto DeathStep",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoDeathStep = Value
end})
SharkManV2 = Section_Quests:Toggle({
Name = "Auto Sharkman Karate",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_SharkMan_Karate = Value
end})
ElectricClaw = Section_Quests:Toggle({
Name = "Auto ElectricClaw",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Electric_Claw = Value
end})
DragonTalon = Section_Quests:Toggle({
Name = "Auto DragonTalon",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoDragonTalon = Value
end})
Godhuman = Section_Quests:Toggle({
Name = "Auto Godhuman",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_God_Human = Value
end})
SanguineArt = Section_Quests:Toggle({
Name = "Auto SanguineArt",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Snaguine = Value
end})



-- ====================================================================
-- SEA EVENT
-- ====================================================================
Section_SeaEvent:Button({
    Name = "Remove Lighting Effect",
    Callback = function()
        game:GetService("Lighting").BaseAtmosphere:Destroy()
    end
})

Section_SeaEvent:Toggle({
    Name = "Ship Speed Modifier",
    Default = false,
    Callback = function(Value)
        getgenv().SpeedBoat = Value
    end
})

game:GetService("RunService").RenderStepped:Connect(function()
    if getgenv().SpeedBoat then
        local plr = game:GetService("Players").LocalPlayer
        if plr.Character and plr.Character:FindFirstChild("Humanoid") then
            if plr.Character.Humanoid.Sit then
                for _, boat in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                    local seat = boat:FindFirstChildWhichIsA("VehicleSeat")
                    if seat then
                        seat.MaxSpeed = SetSpeedBoat
                    end
                end
            end
        end
    end
end)

Section_SeaEvent:Slider({
    Name = "Ship Speed",
    Min = 0,
    Max = 1000,
        Decimals = 0,
    Default = 300,
    Callback = function(Value)
        SetSpeedBoat = Value
    end
})

Section_SeaEvent:Toggle({
    Name = "Auto Press W",
    Default = false,
    Callback = function(Value)
        getgenv().AutoPressW = Value
    end
})

Section_SeaEvent:Toggle({
    Name = "No Clip Ship",
    Default = false,
    Callback = function(Value)
        getgenv().NoClipShip = Value
    end
})

-- =================
-- Sea Event
-- =================
Section_SeaEvent = Page_SeaEvent:Section({ Name = 'Sea Event' })
Q = Section_SeaEvent:Dropdown({
    Name = "Select Boats",
	Items = ListSeaBoat,
	Callback = function(Value)
        _G.SelectedBoat = Value
    end
})

Section_SeaEvent:Button({
Name = "Buy Boats",
Desc = "",
Callback = function()
  replicated.Remotes.CommF_:InvokeServer("BuyBoat",_G.SelectedBoat)
end})

Q = Section_SeaEvent:Dropdown({
Name = "Select Sea Level",
Items = ListSeaZone,
Callback = function(Value)
  _G.DangerSc = Value
end})

Q = Section_SeaEvent:Toggle({
Name = "Auto Sail Boat",
Desc = "",
Default = false,
Callback = function(Value)
  _G.SailBoats = Value
end})

-- =================
-- Sea Event Entity
-- =================
Section_SeaEvent = Page_SeaEvent:Section({ Name = 'Sea Event Entity' })
Section_SeaEvent:Toggle({
Name = "Auto Shark",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Shark = Value
end})
Section_SeaEvent:Toggle({
Name = "Auto Piranha",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Piranha = Value
end})
Section_SeaEvent:Toggle({
Name = "Auto Terror Shark",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TerrorShark = Value
end})
Section_SeaEvent:Toggle({
Name = "Auto Fish Crew Member",
Desc = "",
Default = false,
Callback = function(Value)
  _G.MobCrew = Value
end})
Section_SeaEvent:Toggle({
Name = "Auto Haunted Crew Member",
Desc = "",
Default = false,
Callback = function(Value)
  _G.HCM = Value
end})
Section_SeaEvent:Toggle({
Name = "Auto Attack PirateGrandBrigade",
Desc = "",
Default = false,
Callback = function(Value)
  _G.PGB = Value
end})
Section_SeaEvent:Toggle({
Name = "Auto Attack Fish Boat",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FishBoat = Value
end})
Section_SeaEvent:Toggle({
Name = "Auto Attack Sea Beast",
Desc = "",
Default = false,
Callback = function(Value)
  _G.SeaBeast1 = Value
end})

-- =================
-- Crafting Item
-- =================
Section_SeaEvent = Page_SeaEvent:Section({ Name = 'Sea Event Crafting' })
Section_SeaEvent:Button({
Name = "Craft SharkTooth",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "SharkTooth"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_SeaEvent:Button({
Name = "Craft TerrorJaw",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "TerrorJaw"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_SeaEvent:Button({
Name = "Craft SharkAnchor",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "SharkAnchor"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_SeaEvent:Button({
Name = "Craft LeviathanCrown",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "LeviathanCrown"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_SeaEvent:Button({
Name = "Craft LeviathanShield",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "LeviathanShield"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_SeaEvent:Button({
Name = "Craft LeviathanBoat",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "LeviathanBoat"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_SeaEvent:Button({
Name = "Craft LegendaryScroll",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "LegendaryScroll"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_SeaEvent:Button({
Name = "Craft MythicalScroll",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "MythicalScroll"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})

-- =================
-- Race V2 And V3
-- =================
Section_SeaEvent = Page_SeaEvent:Section({ Name = 'Kitsune Event' })
local Check_Kitsu = AuroraParagraph(Section_SeaEvent, "Kitsune Island Status", "")
spawn(function()
    while wait(0.2) do
        if workspace.Map:FindFirstChild("KitsuneIsland") or workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
            Check_Kitsu:SetDesc("Kitsune Island : True")
        else
            Check_Kitsu:SetDesc("Kitsune Island : False")
        end
    end
end)

Section_SeaEvent:Toggle({
Name = "Auto Find Kitsune Island",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutofindKitIs = Value
end})

Section_SeaEvent:Toggle({
Name = "Auto Teleport to Shrine Actived",
Desc = "",
Default = false,
Callback = function(Value)
  _G.tweenShrine = Value
end})

Section_SeaEvent:Toggle({
Name = "Auto Collect Azure Ember",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Collect_Ember = Value
end})

Section_SeaEvent:Toggle({
Name = "Auto Trade Azure Ember",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Trade_Ember = Value
end})

Section_SeaEvent:Button({
Name = "Trade Azure Ember",
Desc = "",
Callback = function()
  replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
end})

Section_SeaEvent:Button({
Name = "Talk with kitsune statue",
Desc = "",
Callback = function()
  replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
end})

-- =================
-- Frozen Dimension
-- =================
Section_SeaEvent = Page_SeaEvent:Section({ Name = 'Frozen Dimension' })
local FloD = AuroraParagraph(Section_SeaEvent, "FrozenDimension Status", "")
spawn(function()
    pcall(function()
        while wait(0.2) do
            if workspace._WorldOrigin.Locations:FindFirstChild('Frozen Dimension') then
                FloD:SetDesc('Frozen Dimension : True')
            else
                FloD:SetDesc('Frozen Dimension : False')
            end
        end
    end)
end)
local SPYING = AuroraParagraph(Section_SeaEvent, "Spy Status", "")
spawn(function()
    while wait(0.2) do
        pcall(function()
            local spycheck = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")
            if spycheck then 
                SPYING:SetDesc("Spy Leviathan : " .. tostring(spycheck))
                if tonumber(spycheck) == 5 then
                    SPYING:SetDesc("Spy Leviathan : Already Done!!")
                end
            end
        end)
    end
end)

Section_SeaEvent:Button({
    Name = "Buy Spy",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
    end
})

Section_SeaEvent:Toggle({
Name = "Auto Teleport Frozen Dimension",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FrozenTP = Value
end})

Section_SeaEvent:Toggle({
Name = "Auto Drive To Hydra Island",
Desc = "",
Default = false,
Callback = function(Value)
  _G.SailBoat_Hydra = Value
end})

Section_SeaEvent:Toggle({
Name = "Auto Attack Leviathan",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Leviathan1 = Value
end})




-- ====================================================================
-- VOLCANO EVENT
-- ====================================================================
Section_Prehistoric = Page_Prehistoric:Section({ Name = 'Dojo' })
Section_Prehistoric:Button({
    Name = "Teleport To Dragon Dojo",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, - 334.9649963378906))
        _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
    end
})

DojoQ = Section_Prehistoric:Toggle({
Name = "Auto Dojo Trainer",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Dojoo = Value
end})

BlazeEM = Section_Prehistoric:Toggle({
Name = "Auto Dragon Hunter",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FarmBlazeEM = Value
end})

-- =================
-- Race Draco
-- =================
Section_Prehistoric = Page_Prehistoric:Section({ Name = 'Droco Trial' })
Toggle = Section_Prehistoric:Toggle({
Name = "Tween To Upgrade Droco Trial",
Desc = "",
Default = false,
Callback = function(Value)
  _G.UPGDrago = Value
end})

Toggle = Section_Prehistoric:Toggle({
Name = "Auto Draco V1",
Desc = "",
Default = false,
Callback = function(Value)
  _G.DragoV1 = Value
end})

fireflower = Section_Prehistoric:Toggle({
Name = "Auto Draco V2",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoFireFlowers = Value
end})

Toggle = Section_Prehistoric:Toggle({
Name = "Auto Draco V3",
Desc = "",
Default = false,
Callback = function(Value)
  _G.DragoV3 = Value
end})

Toggle = Section_Prehistoric:Toggle({
Name = "Auto Relic Draco Trial",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Relic123 = Value
end})

Toggle = Section_Prehistoric:Toggle({
Name = "Auto Train Droco v4",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TrainDrago = Value
end})

dragoTpVolcano = Section_Prehistoric:Toggle({
Name = "Tween to Droco Trials",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TpDrago_Prehis = Value
end})

bdrago = Section_Prehistoric:Toggle({
Name = "Swap Drago Race",
Desc = "",
Default = false,
Callback = function(Value)
  _G.BuyDrago = Value
end})

UpTalon = Section_Prehistoric:Toggle({
Name = "Upgrade Dragon Talon With Uzoth",
Desc = "",
Default = false,
Callback = function(Value)
  _G.DT_Uzoth = Value
end})

-- =================
-- Volcano Crafting
-- =================
Section_Prehistoric = Page_Prehistoric:Section({ Name = 'Volcano Crafting' })
Section_Prehistoric:Button({
Name = "Craft Dragonheart",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "Dragonheart"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_Prehistoric:Button({
Name = "Craft Dragonstorm",
Desc = "",
Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "Dragonstorm"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_Prehistoric:Button({
    Name = "Craft Dino Hood",
    Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "DinoHood"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})
Section_Prehistoric:Button({
    Name = "Craft T-Rex Skull",
    Callback = function()
        local args = {
            [1] = "CraftItem",
            [2] = "Craft",
            [3] = "TRexSkull"
        }
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(args))
    end
})

-- =================
-- Prehistoric Island
-- =================
Section_Prehistoric = Page_Prehistoric:Section({ Name = 'Prehistoric Island' })
local Check_Volcano = AuroraParagraph(Section_Prehistoric, "Prehistoric Island Status", "")
spawn(function()
    while wait(0.2) do
        if workspace.Map:FindFirstChild("PrehistoricIsland") or workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
            Check_Volcano:SetDesc("Prehistoric Island : True")
        else
            Check_Volcano:SetDesc("Prehistoric Island : False")
        end
    end
end)

Section_Prehistoric:Button({
    Name = "Craft Volcanic Magnet",
    Callback = function()
        local RF = game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]

        RF:InvokeServer(
            "PossibleHardcode",
            "Volcanic Magnet"
        )
    end
})

Section_Prehistoric:Toggle({
    Name = "Craft Volcanic Magnet",
    Default = false,
    Callback = function(Value)
        getgenv().AutoCraftVolcanic = Value
    end
})

Section_Prehistoric:Toggle({
    Name = "Auto Find Prehistoric Island",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.Prehis_Find = Value; PrehisUser.Find = Value
    end
})

local targetDestination = nil
Section_Prehistoric:Toggle({
    Name = "Auto Start Volcano Event",
    Default = false,
    Callback = function(Value)
        _G.AutoStartPrehistoric = Value
    end
})

Section_Prehistoric:Toggle({
    Name = "Auto Patch Volcano Event",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.Prehis_Skills = Value; PrehisUser.Skills = Value
    end
})

Kaura = Section_Prehistoric:Toggle({
    Name = "Kill Aura",
    Desc = "",
    Default = false,
    Callback = function(Value)
    _G.KillAuraFull = Value
end})
local Range = 500
local Delay = 2

Vocan = Section_Prehistoric:Toggle({
Name = "Auto Collect Dino Bones",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Prehis_DB = Value
end})

Vocan = Section_Prehistoric:Toggle({
Name = "Auto Collect Dragon Eggs",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Prehis_DE = Value; PrehisUser.DE = Value
end})
Toggle = Section_Prehistoric:Toggle({
Name = "Auto Reset When Complete Volcano",
Desc = "",
Default = false,
Callback = function(Value)
  _G.ResetPH = Value
end})




-- ====================================================================
-- MIRAGE AND RACE
-- ====================================================================
Section_Race = Page_Race:Section({ Name = 'Mirage Island' })
local FullMOOn = AuroraParagraph(Section_Race, "FullMoon Status", "")
local Ismirage = AuroraParagraph(Section_Race, "Mirage Island Status", "")
spawn(function()
    while wait(0.2) do
        if workspace.Map:FindFirstChild("MysticIsland") or workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
            Ismirage:SetDesc("Mirage Island : True")
        else
            Ismirage:SetDesc("Mirage Island : False")
        end
    end
end)
spawn(function()
    while wait(0.2) do
        pcall(function()
            local moon8 = "http://www.roblox.com/asset/?id=9709150401"
            local moon7 = "http://www.roblox.com/asset/?id=9709150086"
            local moon6 = "http://www.roblox.com/asset/?id=9709149680"
            local moon5 = "http://www.roblox.com/asset/?id=9709149431"
            local moon4 = "http://www.roblox.com/asset/?id=9709149052"
            local moon3 = "http://www.roblox.com/asset/?id=9709143733"
            local moon2 = "http://www.roblox.com/asset/?id=9709139597"
            local moon1 = "http://www.roblox.com/asset/?id=9709135895"
            local moon = Getmoon()
            
            if moon == moon1 then
                FullMOOn:SetDesc("Moon : 0 / 8")
            elseif moon == moon2 then
                FullMOOn:SetDesc("Moon : 1 / 8")
            elseif moon == moon3 then
                FullMOOn:SetDesc("Moon : 2 / 8")
            elseif moon == moon4 then
                FullMOOn:SetDesc("Moon : 3 / 8 [ Next Night ]")
            elseif moon == moon5 then
                FullMOOn:SetDesc("Moon : 4 / 8 [ Full Moon ]")
            elseif moon == moon6 then
                FullMOOn:SetDesc("Moon : 5 / 8 [ Last Night ]")
            elseif moon == moon7 then
                FullMOOn:SetDesc("Moon : 6 / 8")
            elseif moon == moon8 then
                FullMOOn:SetDesc("Moon : 7 / 8")
            end
        end)
    end
end)

Section_Race:Toggle({
Name = "Auto Find Mirage Island",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FindMirage = Value
end})

Section_Race:Toggle({
    Name = "Esp Mirage Island",
    Desc = "",
    Value = false,
    Callback = function(Value)
        MirageIslandESP = Value
        if MirageIslandESP then
            task.spawn(function()
                while MirageIslandESP do
                    if UpdateIslandMirageESP then UpdateIslandMirageESP() end   -- never defined anywhere in this script
                    task.wait(1)
                end
            end)
        elseif UpdateIslandMirageESP then
            UpdateIslandMirageESP()
        end
    end
})

Section_Race:Toggle({
    Name = "Auto Tween To Mirage Island",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.AutoMysticIsland = Value
    end
})

Section_Race:Toggle({
Name = "Auto Tween To Highest Point",
Desc = "",
Default = false,
Callback = function(Value)
  _G.HighestMirage = Value
end})

Section_Race:Toggle({
Name = "Auto Collect Gear",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TPGEAR = Value
end})

Section_Race:Toggle({
Name = "Change Transparency can see",
Desc = "",
Default = false,
Callback = function(Value)
  _G.can = Value
end})

Section_Race:Toggle({
Name = "Auto Tween Advanced Fruit Dealer",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Addealer = Value
end})

Section_Race:Toggle({
Name = "Auto Collect Mirage Chest",
Desc = "",
Default = false,
Callback = function(Value)
  _G.FarmChestM = Value
end})

Section_Race:Toggle({
Name = "Auto Look At Moon",
Desc = "",
Default = false,
Callback = function(Value)
  LookM = Value
end})

Section_Race:Toggle({
    Name = "Look Moon + Auto V3",
    Desc = "",
    Default = false,
    Callback = function(Value)
        LookMV3 = Value
    end
})

Section_Race:Button({
Name = "Talk With Stone",
Desc = "",
Callback = function()
  replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress","Begin")
  replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress","Check")
  replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress","Teleport")
  replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress","Continue")
end})

-- =================
-- Race V2 And V3
-- =================
Section_Race = Page_Race:Section({ Name = 'Races V2 And V3' })
RaceMink = Section_Race:Toggle({
Name = "Auto Upgrade Mink",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Mink = Value
end})
RaceHuman = Section_Race:Toggle({
Name = "Auto Upgrade Human",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Human = Value
end})
RaceSky = Section_Race:Toggle({
Name = "Auto Upgrade Angel",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Skypiea = Value
end})
RaceFish = Section_Race:Toggle({
Name = "Auto Upgrade FishMan",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Fish = Value
end})

-- =================
-- Race V4
-- =================
Section_Race = Page_Race:Section({ Name = 'Trial Race V4' })
local CheckTier = AuroraParagraph(Section_Race, "Tiers V4 Status", "")
spawn(function()
    pcall(function()
        while wait(0.2) do
            CheckTier:SetDesc("Tiers - V4 : " .. " " .. plr.Data.Race.C.Value)
        end
    end)
end)

PullLv = Section_Race:Toggle({
Name = "Auto Pull Lever",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Lver = Value
end})

Train = Section_Race:Toggle({
Name = "Auto Train V4",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AcientOne = Value
end})

Section_Race:Button({
    Name = "Teleport to Temple of Time",
    Desc = "",
    Callback = function()
        local plr = game:GetService("Players").LocalPlayer
        local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        end

        if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
            local stash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
            if stash and stash:FindFirstChild("Temple of Time") then
                stash["Temple of Time"].Parent = workspace.Map
            end
        end
    end
})

Section_Race:Button({
Name = "Teleport to Ancient One",
Desc = "",
Callback = function()
        local plr = game:GetService("Players").LocalPlayer
        local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

        if hrp then
            hrp.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
        end

        if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
            local stash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
            if stash and stash:FindFirstChild("Temple of Time") then
                stash["Temple of Time"].Parent = workspace.Map
            end
        end
        
        task.wait(2)

        tween(CFrame.new(28981.552734375, 14888.4267578125, - 120.245849609375))
    end
})

Section_Race:Button({
Name = "Teleport to Ancient Clock",
Desc = "",
Callback = function()
        local plr = game:GetService("Players").LocalPlayer
        local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

        local pos1 = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)

        local pos2 = CFrame.new(29549, 15069, -88)

        if hrp then
            hrp.CFrame = pos1
        end

        task.delay(2, function()
            _tp(pos2)
        end)

        if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
            local stash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
            if stash and stash:FindFirstChild("Temple of Time") then
                stash["Temple of Time"].Parent = workspace.Map
            end
        end
    end
})

Doors = Section_Race:Toggle({
Name = "Auto Teleport to Race Doors",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TPDoor = Value
end})

Trials = Section_Race:Toggle({
Name = "Auto Complete Trial Race",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Complete_Trials = Value
end})

AutoKill = Section_Race:Toggle({
Name = "Auto Kill Player After Trial",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Defeating = Value
end})




-- ====================================================================
-- STATS AND ESP
-- ====================================================================
Section_Esp = Page_Esp:Section({ Name = 'Stats' })
StatusSelect = Section_Esp:Slider({
Name = "Stats Value",
Desc = "",
Default = 10,
Min = 0,
Max = 1000,
        Decimals = 0,
Callback = function(Value)
  pSats = Value
end})
StatsUpg = Section_Esp:Toggle({
Name = "Auto Melee",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Melee = Value
end})
StatsUpg = Section_Esp:Toggle({
Name = "Auto Swords",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Sword = Value
end})
StatsUpg = Section_Esp:Toggle({
Name = "Auto Gun",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Gun = Value
end})
StatsUpg = Section_Esp:Toggle({
Name = "Auto Blox Fruit",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_DevilFruit = Value
end})
StatsUpg = Section_Esp:Toggle({
Name = "Auto Defense",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Auto_Defense = Value
end})

-- =================
-- ESP
-- =================
Section_Esp = Page_Esp:Section({ Name = 'Esp' })
Section_Esp:Toggle({
    Name = "Esp Berry",
    Desc = "",
    Default = false,
    Callback = function(Value)
        BerryEsp = Value
        if not Value then
            for _, v in ipairs(workspace:GetChildren()) do
                if v:IsA("Part") and v.Name:match("BerryEspPart_.*") then
                    v:Destroy()
                end
            end
        else
            task.spawn(function()
                while BerryEsp do
                    berriesEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Player",
    Desc = "",
    Default = false,
    Callback = function(Value)
        PlayerEsp = Value
        if not Value then
            for _,v in next, game.Players:GetChildren() do
                pcall(function()
                    if not isnil(v.Character) and not isnil(v.Character.Head) then
                        if v.Character.Head:FindFirstChild('NameEsp'..Number) then
                            v.Character.Head:FindFirstChild('NameEsp'..Number):Destroy()
                        end
                    end
                end)
            end
        else
            task.spawn(function()
                while PlayerEsp do
                    EspPly()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Chest",
    Desc = "",
    Default = false,
    Callback = function(Value)
        ChestESP = Value
        if not Value then
            for _, Chest in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
                local espAttachment = Chest:FindFirstChild("ChestEspAttachment")
                if espAttachment then
                    espAttachment:Destroy()
                end
            end
        else
            task.spawn(function()
                while ChestESP do
                    ChestEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Fruit",
    Desc = "",
    Default = false,
    Callback = function(Value)
        DevilFruitESP = Value
        if not Value then
            for i,v in next, workspace:GetChildren() do
                pcall(function()
                    if v:FindFirstChild('Handle') and v.Handle:FindFirstChild('NameEsp'..Number) then
                        v.Handle:FindFirstChild('NameEsp'..Number):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while DevilFruitESP do
                    DevEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Island",
    Desc = "",
    Default = false,
    Callback = function(Value)
        IslandESP = Value
        if not Value then
            for _,v in next, workspace["_WorldOrigin"].Locations:GetChildren() do
                pcall(function()
                    if v:FindFirstChild('NameEsp') then
                        v:FindFirstChild('NameEsp'):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while IslandESP do
                    LocationEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Flower",
    Desc = "",
    Default = false,
    Callback = function(Value)
        FlowerESP = Value
        if not Value then
            for i,v in pairs(workspace:GetChildren()) do
                pcall(function()
                    if (v.Name == "Flower2" or v.Name == "Flower1") and v:FindFirstChild('NameEsp'..Number) then
                        v:FindFirstChild('NameEsp'..Number):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while FlowerESP do
                    flowerEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Legendary Sword",
    Desc = "",
    Default = false,
    Callback = function(Value)
        LegenS = Value
        if not Value then
            if workspace:FindFirstChild("Lgd") then
                workspace:FindFirstChild("Lgd"):Destroy()
            end
        else
            task.spawn(function()
                while LegenS do
                    LegenSword()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Haki Color",
    Desc = "",
    Default = false,
    Callback = function(Value)
        ColorEsp = Value
        if not Value then
            if workspace:FindFirstChild("Gay") then
                workspace:FindFirstChild("Gay"):Destroy()
            end
        else
            task.spawn(function()
                while ColorEsp do
                    HakiClorEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Gear",
    Desc = "",
    Default = false,
    Callback = function(Value)
        ESPGear = Value
        if not Value then
            local mystic = workspace.Map:FindFirstChild("MysticIsland")   -- nil until the island spawns; the UI calls this once at creation
            for _,v in pairs(mystic and mystic:GetDescendants() or {}) do
                pcall(function()
                    if v:FindFirstChild("NameEsp") then
                        v:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while ESPGear do
                    gearEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Sea Event Island",
    Desc = "",
    Default = false,
    Callback = function(Value)
        EspEventIsland = Value
        if not Value then
            for i, v in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                pcall(function()
                    if v:FindFirstChild("NameEsp") then
                        v:FindFirstChild("NameEsp"):Destroy()
                    end
                end)
            end
        else
            task.spawn(function()
                while EspEventIsland do
                    EventIslandEsp()
                    task.wait()
                end
            end)
        end
    end
})
Section_Esp:Toggle({
    Name = "Esp Advanced Dealer",
    Desc = "",
    Default = false,
    Callback = function(Value)
        advanEsp = Value
        if not Value then
            if workspace:FindFirstChild("Adv") then
                workspace:FindFirstChild("Adv"):Destroy()
            end
        else
            task.spawn(function()
                while advanEsp do
                    AdvanFruitEsp()
                    task.wait()
                end
            end)
        end
    end
})


-- ====================================================================
-- FRUIT AND RAID
-- ====================================================================
Section_Raids = Page_Raids:Section({ Name = 'Fruit' })
-- Aurora Label has a fixed 20px row height, so render each stock line
-- as its own Label instead of placing a multiline string in one Label.
local stockLabels = { Section_Raids:Label("Stock Fruit") }
local function UpdateFruitStockDisplay(stockText)
    stockText = tostring(stockText or "Loading..."):gsub("\r", "")
    local lines = {}
    for line in (stockText .. "\n"):gmatch("(.-)\n") do
        if line ~= "" then
            table.insert(lines, line)
        end
    end
    if #lines == 0 then
        lines[1] = "No stock data available"
    end

    for i, line in ipairs(lines) do
        if not stockLabels[i + 1] then
            stockLabels[i + 1] = Section_Raids:Label("")
        end
        stockLabels[i + 1]:SetVisibility(true)
        stockLabels[i + 1]:SetText("  " .. line)
    end
    for i = #lines + 2, #stockLabels do
        stockLabels[i]:SetVisibility(false)
    end
end

UpdateFruitStockDisplay("Loading...")
task.spawn(function()
    while task.wait(60) do
        pcall(function()
            UpdateFruitStockDisplay(getFruitStock())
        end)
    end
end)
pcall(function()
    UpdateFruitStockDisplay(getFruitStock())
end)

RandomFF = Section_Raids:Toggle({
Name = "Auto Random Fruit",
Desc = "",
Default = false,
Callback = function(Value)
  _G.Random_Auto = Value
  _G.RandomFruitCooldown = nil
end})
local RandomFruitCooldown = nil

DropF = Section_Raids:Toggle({
Name = "Auto Drop Fruit",
Desc = "",
Default = false,
Callback = function(Value)
  _G.DropFruit = Value
end})

StoredF = Section_Raids:Toggle({
Name = "Auto Store Fruit",
Desc = "",
Default = false,
Callback = function(Value)
  _G.StoreF = Value
end})

TwF = Section_Raids:Toggle({
Name = "Auto Tween to Fruit",
Desc = "",
Default = false,
Callback = function(Value)
  _G.TwFruits = Value
end})

BringF = Section_Raids:Toggle({
Name = "Auto Collect Fruit",
Desc = "",
Default = false,
Callback = function(Value)
  _G.InstanceF = Value
end})

Section_Raids:Dropdown({
    Name = "Select Fruit Shop",
    Items = {
        "Rocket-Rocket", "Spin-Spin", "Blade-Blade", "Spring-Spring",
        "Bomb-Bomb", "Smoke-Smoke", "Spike-Spike", "Flame-Flame",
        "Ice-Ice", "Sand-Sand", "Dark-Dark", "Eagle-Eagle",
        "Diamond-Diamond", "Light-Light", "Rubber-Rubber", "Ghost-Ghost",
        "Magma-Magma", "Quake-Quake", "Buddha-Buddha", "Love-Love",
        "Creation-Creation", "Spider-Spider", "Sound-Sound", "Phoenix-Phoenix",
        "Portal-Portal", "Lightning-Lightning", "Pain-Pain", "Blizzard-Blizzard",
        "Gravity-Gravity", "T-Rex-T-Rex", "Mammoth-Mammoth", "Dough-Dough",
        "Shadow-Shadow", "Venom-Venom", "Gas-Gas", "Control-Control",
        "Spirit-Spirit", "Leopard-Leopard", "Yeti-Yeti", "Kitsune-Kitsune",
        "Dragon-Dragon"
    },
    Callback = function(Value)
        getgenv().SelectFruit = Value
    end
})

Section_Raids:Toggle({
    Name = "Auto Buy Fruit Shop",
    Default = false,
    Callback = function(Value)
        getgenv().AutoBuyFruitSniper = Value
    end
})

-- =================
-- Raid
-- =================
Section_Raids = Page_Raids:Section({ Name = 'Raid' })
DungeonTables = {"Flame","Ice","Quake","Light","Dark","String","Rumble","Magma","Human: Buddha","Sand","Bird: Phoenix","Dough"}
Q = Section_Raids:Dropdown({
Name = "Select Chip",
Desc = "",
Items = DungeonTables,
Callback = function(Value)
  _G.SelectChip = Value
end})

Q = Section_Raids:Toggle({
Name = "Auto Select Raid Chip",
Desc = "",
Default = false,
Callback = function(Value)
  _G.AutoSelectDungeon = Value
end})

Section_Raids:Toggle({
    Name = "Get Fruit In Inventory Below 1M",
    Default = false,
    Callback = function(Value)
        getgenv().AutoGetFruit = Value
    end
})

AutoChipBeli = Section_Raids:Toggle({
    Name = "Auto Buy Chip",
    Desc = "",
    Default = false,
    Callback = function(Value)
    _G.AutoChipBeli = Value
end
})

AutoChipFruit = Section_Raids:Toggle({
    Name = "Auto Buy Chip Fruit",
    Desc = "",
    Default = false,
    Callback = function(Value)
    _G.AutoChipFruit = Value
end
})

StartR = Section_Raids:Toggle({
    Name = "Auto Start Raid",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.Auto_StartRaid = Value
    end
})

Raiding = Section_Raids:Toggle({
    Name = "Auto Raid + Next Island",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.Raiding = Value
    end
})

KillAuraRaid = Section_Raids:Toggle({
    Name = "Kill Aura (Island 4 & 5)",
    Desc = "",
    Default = false,
    Callback = function(Value)
        _G.KillAuraRaid = Value
    end
})

Section_Raids:Toggle({
Name = "Auto Awakening",
Desc = "",
Default = false,
Callback = function(Value)

  _G.Auto_Awakener = Value

end})

Section_Raids:Toggle({
    Name = "Teleport To Lab",
    Default = false,
    Callback = function(Value)

        _G.TpLab = Value

        while _G.TpLab do
            wait()
            if _G.TpLab then
                if World2 and _G.TpLab then
                  _tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
                elseif World3 and _G.TpLab then
                  _tp(CFrame.new(-5046, 314, -2960));
                end
            end
        end

    end
})

-- =================
-- Law
-- =================
Section_Raids = Page_Raids:Section({ Name = 'Law' })
Section_Raids:Button({
Name = "Buy Chip Law",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BlackbeardReward","Microchip","2")

end})

Section_Raids:Button({
Name = "Start Law",
Desc = "",
Callback = function()

  fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)

end})

Section_Raids:Toggle({
    Name = "Auto Buy Microchip Law",
    Desc = "",
    Default = false,
    Callback = function(Value)

        getgenv().AutoBuyMicrochipLaw = Value

    end
})

Section_Raids:Toggle({
    Name = "Auto Start Law",
    Desc = "",
    Default = false,
    Callback = function(Value)

        getgenv().AutoStartLawRaids = Value

    end
})

Section_Raids:Toggle({
Name = "Auto Kill Law",
Desc = "",
Default = false,
Callback = function(Value)

  _G.AutoLawKak = Value

end})

-- =================
-- Dungeon
-- =================
Section_Raids = Page_Raids:Section({ Name = 'Dungeon' })
Section_Raids:Toggle({
    Name = "Auto Dungeon",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.AutoFarmDungeon = Value

    end
})
local FARM_RANGE = 5000
Section_Raids:Toggle({
    Name = "TP Exit (1)",
    Default = false,
    Callback = function(v)

        _G.TPFloor1 = v

    end
})
local tp1Done = false
Section_Raids:Toggle({
    Name = "TP Exit (2)",
    Default = false,
    Callback = function(v)

        _G.TPFloor2 = v

    end
})
local tp2Done = false
Section_Raids:Toggle({
    Name = "TP Exit (3)",
    Default = false,
    Callback = function(v)

        _G.TPFloor3 = v

    end
})
local tp3Done = false
Section_Raids:Toggle({
    Name = "TP Exit (4)",
    Default = false,
    Callback = function(v)

        _G.TPFloor4 = v

    end
})
local tp4Done = false



-- ====================================================================
-- LOCAL PLAYER
-- ====================================================================
Section_Combat = Page_Combat:Section({ Name = 'Combat' })
local __indexPlayer = AuroraParagraph(Section_Combat, "All Players On Server", "")
spawn(function()

    while wait(Sec) do
        pcall(function()
            local playerCount = #game:GetService("Players"):GetPlayers()
            if playerCount == 12 then
                __indexPlayer:SetDesc("All Players : " .. playerCount .. " / 12 [Max]")
            else
                __indexPlayer:SetDesc("All Players : " .. playerCount .. " / 12")
            end
        end)
    end

end)

local __AimBotTurn = AuroraParagraph(Section_Combat, "Aimbot Status", "")
Checking_AimStatus = function()

    if _G.AimCam then
        return "Aimbot Camera"
    elseif _G.AimbotGun then
        return "Aimbot Guns"
    else
        return ""
    end

end
spawn(function()

    while wait(0.2) do
        pcall(function()
            if _G.AimMethod then
                if (_G.AimCam or _G.AimbotGun) then
                    __AimBotTurn:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
                else
                    __AimBotTurn:SetDesc("Aimbot - Skills : True")
                end
            else
                __AimBotTurn:SetDesc("Aimbot - Skills : False")
            end
        end)
    end
end)

Section_Combat:Dropdown({
    Name = "Select Players",
    Desc = "",
    Items = PlrList,
    Callback = function(Value)

        _G.PlayersList = Value

    end
})

Section_Combat:Toggle({
    Name = "Teleport To Select Players",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.TpPly = Value

    end
})

Section_Combat:Toggle({
    Name = "Spectate Select Players",
    Desc = "",
    Default = false,
    Callback = function(Value)

        SpectatePlys = Value

    end
})

Section_Combat:Dropdown({
    Name = "Select Aim Method",
    Desc = "",
    Items = {"Aim Player","Nearest Aim"},
    Callback = function(Value)

        ABmethod = Value

    end
})

Section_Combat:Toggle({
    Name = "Aimbot Method Skills",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.AimMethod = Value

    end
})

Section_Combat:Toggle({
    Name = "Aimbot Camera Closet Players",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.AimCam = Value

    end
})

-- =================
-- Quest Player
-- =================
Section_Combat = Page_Combat:Section({ Name = 'Quest Player' })
Section_Combat:Button({
    Name = "Get player quest",
    Desc = "",
    Callback = function()

        pcall(function()
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
        end)

    end
})

Section_Combat:Toggle({
    Name = "Auto Get Player Quest",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.AutoReceivePlayerQuest = Value

    end
})

Section_Combat:Toggle({
    Name = "Auto Kill Player Quest",
    Default = false,
    Callback = function(Value)

        _G.AutoPlayerHunter = Value

        if not Value then Useskill = false end

    end
})

Section_Combat:Toggle({
    Name = "Auto Enable PvP",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.AutoPvP = Value

    end
})

Section_Combat:Toggle({
    Name = "Auto Safe Mode",
    Default = false,
    Callback = function(Value)

        _G.SafeMode = Value

    end
})

-- =================
-- Local Player Setting
-- =================
Section_Combat = Page_Combat:Section({ Name = 'Local Player Setting' })

Section_Combat:Toggle({
    Name = "Enable Fly",
    Default = false,
    Callback = function(Value)
        toggleFly(Value)
    end
})

Section_Combat:Slider({
    Name = "Speed Fly Mode",
    Min = 10,
    Max = 200,
    Default = 50,
    Callback = function(Value)
        updateFlySpeed(Value)
    end
})

Section_Combat:Toggle({
    Name = "Dash No Cooldown",
    Default = false,
    Callback = function(Value)

        getgenv().DodgeNoCD = Value

    end
})

Section_Combat:Toggle({
    Name = "Instance Mink V3 [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(Value)

        InfAblities = Value

    end
})

Section_Combat:Toggle({
    Name = "Instance Energy [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(Value)

        infEnergy = Value

        if Value then
            getInfinity_Ability("Energy", infEnergy)
        end

    end
})

Section_Combat:Toggle({
    Name = "Instance Soru [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.InfSoru = Value

        if Value then
            getInfinity_Ability("Soru", _G.InfSoru)
        end

    end
})

Section_Combat:Toggle({
    Name = "Instance Observation Range [ INF ]",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.InfiniteObRange = Value

        if Value then
            getInfinity_Ability("Observation", _G.InfiniteObRange)
        end

    end
})

Section_Combat:Toggle({
    Name = "Ignore Same Teams",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.NoAimTeam = Value

    end
})

Section_Combat:Toggle({
    Name = "Accept Allies",
    Desc = "",
    Default = false,
    Callback = function(Value)

        _G.AcceptAlly = Value

    end
})




-- ====================================================================
-- TELEPORT
-- ====================================================================
Section_Travel = Page_Travel:Section({ Name = 'Sea' })
Section_Travel:Button({
Name = "Travel Sea 1",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("TravelMain")

end})
Section_Travel:Button({
Name = "Travel Sea 2",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")

end})
Section_Travel:Button({
Name = "Travel Sea 3",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("TravelZou")

end})

-- =================
-- Island
-- =================
Section_Travel = Page_Travel:Section({ Name = 'Island' })
Location = {}
for i,v in pairs(workspace["_WorldOrigin"].Locations:GetChildren()) do  

  table.insert(Location ,v.Name)

end
Travelllll = Section_Travel:Dropdown({
Name = "Select Island",
Desc = "",
Items = Location,
Callback = function(Value)

  _G.Island = Value

end})

GoIsland = Section_Travel:Toggle({
Name = "Auto Teleport",
Desc = "",
Default = false,
Callback = function(Value)

  _G.Teleport = Value

  if Value then
    for i,v in pairs(workspace["_WorldOrigin"].Locations:GetChildren()) do
      if v.Name == _G.Island then
        repeat wait()
	     _tp(v.CFrame * CFrame.new(0, 30, 0)) 
        until not _G.Teleport or Root.CFrame == v.CFrame
      end
    end
  end

end
})

-- =================
-- Portal
-- =================
Section_Travel = Page_Travel:Section({ Name = 'Portal' })
if World1 then

  Location_Portal = {

    "Sky",

    "UnderWater"

  }

elseif World2 then

  Location_Portal = {

    "SwanRoom",

    "Cursed Ship"

  }

elseif World3 then

  Location_Portal = {

    "Castle On The Sea",

    "Mansion Cafe",

    "Hydra Teleport",

    "Canvendish Room",

    "Temple of Time"

  }

end
PortalTP = Section_Travel:Dropdown({
Name = "Select Portal",
Items = Location_Portal,
Callback = function(Value)

  _G.Island_PT = Value

end})

Section_Travel:Button({
Name = "Teleport Portal",
Desc = "",
Callback = function()

  if _G.Island_PT == "Sky" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-7894, 5547, -380))
  elseif _G.Island_PT == "UnderWater" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(61163, 11, 1819))
  elseif _G.Island_PT == "SwanRoom" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(2285, 15, 905))
  elseif _G.Island_PT == "Cursed Ship" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923, 126, 32852))
  elseif _G.Island_PT == "Castle On The Sea" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
  elseif _G.Island_PT == "Mansion Cafe" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
  elseif _G.Island_PT == "Hydra Teleport" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
  elseif _G.Island_PT == "Canvendish Room" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
  elseif _G.Island_PT == "Temple of Time" then
    replicated.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335, -3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
  end

end})

-- =================
-- NPC
-- =================
Section_Travel = Page_Travel:Section({ Name = 'NPC' })
for _, v in pairs(replicated.NPCs:GetChildren()) do table.insert(NPCList, v.Name)end
NPCsPos = Section_Travel:Dropdown({
Name = "Select NPC",
Items = NPCList,
Callback = function(Value)

  NPClist = Value

end})
GoNPCs = Section_Travel:Toggle({
Name = "Tween to NPC",
Desc = "",
Default = false,
Callback = function(Value)

  _G.TPNpc = Value

end})



-- ====================================================================
-- SHOPPING
-- ====================================================================
Section_Shop = Page_Shop:Section({ Name = 'Shop' })
Section_Shop:Button({
Name = "Buy Buso",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyHaki","Buso")

end})

Section_Shop:Button({
Name = "Buy Geppo",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyHaki","Geppo")

end})

Section_Shop:Button({
Name = "Buy Soru",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyHaki","Soru")

end})

Section_Shop:Button({
Name = "Buy Ken",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("KenTalk","Buy")

end})

-- =================
-- Fighting Style
-- =================
Section_Shop = Page_Shop:Section({ Name = 'Fighting Style' })
Section_Shop:Button({
Name = "Buy Black Leg",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")

end})
Section_Shop:Button({
Name = "Buy Electro",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyElectro")

end})
Section_Shop:Button({
Name = "Buy Fishman Karate",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")

end})
Section_Shop:Button({
Name = "Buy DragonClaw",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BlackbeardReward","DragonClaw","2")

end})
Section_Shop:Button({
Name = "Buy Superhuman",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")

end})
Section_Shop:Button({
Name = "Buy Death Step",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")

end})
Section_Shop:Button({
Name = "Buy Sharkman Karate",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")

end})
Section_Shop:Button({
Name = "Buy ElectricClaw",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")

end})
Section_Shop:Button({
Name = "Buy DragonTalon",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")

end})
Section_Shop:Button({
Name = "Buy Godhuman",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")

end})
Section_Shop:Button({
Name = "Buy SanguineArt",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")

end})

-- =================
-- Accessories
-- =================
Section_Shop = Page_Shop:Section({ Name = 'Accessories' })
Section_Shop:Button({
Name = "Buy Tomoe Ring",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Tomoe Ring")

end})
Section_Shop:Button({
Name = "Buy Black Cape",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Black Cape")

end})
Section_Shop:Button({
Name = "Buy Swordsman Hat",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Swordsman Hat")

end})
Section_Shop:Button({
Name = "Buy Bizarre Rifle",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("Ectoplasm","Buy", 1)

end})
Section_Shop:Button({
Name = "Buy Ghoul Mask",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("Ectoplasm","Buy", 2)

end})

-- =================
-- Weapon
-- =================
Section_Shop = Page_Shop:Section({ Name = 'Weapon' })
Section_Shop:Button({
Name = "Buy Cutlass",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Cutlass")

end})
Section_Shop:Button({
Name = "Buy Katana",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Katana")

end})
Section_Shop:Button({
Name = "Buy Iron Mace",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Iron Mace")

end})
Section_Shop:Button({
Name = "Buy Duel Katana",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Duel Katana")

end})
Section_Shop:Button({
Name = "Buy Triple Katana",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Triple Katana")

end})
Section_Shop:Button({
Name = "Buy Pipe",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Pipe")

end})
Section_Shop:Button({
Name = "Buy Dual-Headed Blade",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Dual-Headed Blade")

end})
Section_Shop:Button({
Name = "Buy Bisento",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Bisento")

end})
Section_Shop:Button({
Name = "Buy Soul Cane",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Soul Cane")

end})
Section_Shop:Button({
Name = "Buy Slingshot",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Slingshot")

end})
Section_Shop:Button({
Name = "Buy Musket",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Musket")

end})
Section_Shop:Button({
Name = "Buy Dual Flintlock",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Dual Flintlock")

end})
Section_Shop:Button({
Name = "Buy Flintlock",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Flintlock")

end})
Section_Shop:Button({
Name = "Buy Refined Flintlock",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Refined Flintlock")

end})
Section_Shop:Button({
Name = "Buy Cannon",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BuyItem","Cannon")

end})
Section_Shop:Button({
Name = "Buy Kabucha",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BlackbeardReward","Slingshot","2")

end})

-- =================
-- Fragment
-- =================
Section_Shop = Page_Shop:Section({ Name = 'Fragment' })
Section_Shop:Button({
Name = "Buy Refund Stats",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BlackbeardReward","Refund","2")

end})
Section_Shop:Button({
Name = "Buy Reroll Race",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("BlackbeardReward","Reroll","2")

end})
Section_Shop:Button({
Name = "Buy Ghoul Race",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("Ectoplasm"," Change", 4)

end})
Section_Shop:Button({
Name = "Buy Cyborg Race (2.5k)",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("CyborgTrainer"," Buy")

end})
Section_Shop:Button({
    Name = "Buy Draco Race",
    Callback = function()

        _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))

        local targetPosition = Vector3.new(5814.42724609375, 1208.3267822265625, 884.5785522460938)

        local character = player.Character or player.CharacterAdded:Wait()

        repeat wait()
        until (character.HumanoidRootPart.Position - targetPosition).Magnitude < 1

        local args = {
          [1] = {
                ["NPC"] = "Dragon Wizard",
                ["Command"] = "DragonRace"
            }

        }

        game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(args))

    end
})



-- ====================================================================
-- MISC
-- ====================================================================
Section_Misc = Page_Misc:Section({ Name = 'Server' })
Section_Misc:Button({
  Name = "Redeem All Codes",
  Desc = "",
  Callback = function()
      local codes = {
          "LIGHTNINGABUSE","1LOSTADMIN","ADMINFIGHT","GIFTING_HOURS","NOMOREHACK",
          "BANEXPLOIT","WildDares","BossBuild","GetPranked","EARN_FRUITS",
          "SUB2GAMERROBOT_RESET1","KITT_RESET","Bignews","CHANDLER","Fudd10",
          "fudd10_v2","Sub2UncleKizaru","FIGHT4FRUIT","kittgaming","TRIPLEABUSE",
          "Sub2CaptainMaui","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK",
          "Starcodeheo","Bluxxy","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123",
          "Sub2Daigrock","Axiore","TantaiGaming","StrawHatMaine","Sub2OfficialNoobie",
          "TheGreatAce","JULYUPDATE_RESET","ADMINHACKED","SEATROLLING","24NOADMIN",
          "ADMIN_TROLL","NEWTROLL","SECRET_ADMIN","staffbattle","NOEXPLOIT",
          "NOOB2ADMIN","CODESLIDE","fruitconcepts","krazydares"
      }

      local ReplicatedStorage = game:GetService("ReplicatedStorage")
      local RemotesFolder = ReplicatedStorage:WaitForChild("Remotes")
      local RedeemRemote = RemotesFolder:FindFirstChild("Redeem")

      if not RedeemRemote then
          return
      end

      for _, code in ipairs(codes) do
          task.wait(0)
          pcall(function()
              if RedeemRemote.InvokeServer then
                  RedeemRemote:InvokeServer(code)
              else
                  RedeemRemote:FireServer(code)
              end
          end)
      end
  end
})

Section_Misc:Button({
Name = "Rejoin Server",
Desc = "",
Callback = function()

  game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)

end})

Section_Misc:Button({
    Name = "Hop Server",
    Desc = "",
    Callback = function()
        task.spawn(function()
            local HttpService = game:GetService("HttpService")
            local TeleportService = game:GetService("TeleportService")
            local PlaceId = game.PlaceId
            local Players = game:GetService("Players")

            local success, servers = pcall(function()
                local url = "https://games.roblox.com/v1/games/"..PlaceId.."/servers/Public?sortOrder=Asc&limit=100"
                local response = game:HttpGet(url)
                return HttpService:JSONDecode(response).data
            end)

            if success and servers then
                local targetServer
                for _, s in pairs(servers) do
                    if s.playing < s.maxPlayers then
                        targetServer = s.id
                    end
                end

                if targetServer then
                    pcall(function()
                        TeleportService:TeleportToPlaceInstance(PlaceId, targetServer, Players.LocalPlayer)
                    end)
                end
            end
        end)
    end
})

Section_Misc:Button({
Name = "Hop to Lowest Players",
Desc = "",
Callback = function()

  local Http = game:GetService("HttpService")

  local TPS = game:GetService("TeleportService")

  local Api = "https://games.roblox.com/v1/games/"

  local _place = game.PlaceId

  local _servers = Api.._place.."/servers/Public?sortOrder=Asc&limit=100"

   local Server, Next; repeat
   local Servers = ListServers(Next)
   Server = Servers.data[1]
   Next = Servers.nextPageCursor
  until Server

  TPS:TeleportToPlaceInstance(_place,Server.id,plr)

end})

Section_Misc:Button({
Name = "Hop to Lowest Pings Server",
Desc = "",
Callback = function()

local HTTPService = game:GetService("HttpService")

local TeleportService = game:GetService("TeleportService")

local StatsService = game:GetService("Stats")

  local placeId = game.PlaceId

  local serverLimit = 100

  local servers = fetchServersData(placeId, serverLimit)

  if not servers then return end

  local lowestPingServer = servers[1]

  for _, server in pairs(servers) do
    if server["ping"] < lowestPingServer["ping"] and server.maxPlayers > server.playing then
      lowestPingServer = server
    end
  end

  local commonLoadTime = 0.5

  task.wait(commonLoadTime)

  local pingThreshold = 100

  local serverStats = StatsService.Network.ServerStatsItem

  local dataPing = serverStats["Data Ping"]:GetValueString()

  local pingValue = tonumber(dataPing:match("(%d+)"))

  if pingValue >= pingThreshold then
    TeleportService:TeleportToPlaceInstance(placeId, lowestPingServer.id)
  else
  end

end})

Section_Misc:Textbox({
    Name = "Input Job Id",
    Placeholder = "Job ID",
    ClearOnFocus = true,
    Callback = function(Value)

        getgenv().Job = Value

    end
})

Section_Misc:Button({
    Name = "Teleport Job ID",
    Callback = function()

        if getgenv().Job and getgenv().Job ~= "" then
            game:GetService("TeleportService")
                :TeleportToPlaceInstance(
                    game.PlaceId,
                    getgenv().Job,
                    game.Players.LocalPlayer
                )
        end

    end
})

Section_Misc:Button({
Name = "Copy Job ID",
Desc = "",
Callback = function()

  setclipboard(tostring(game.JobId))

end})

-- =================
-- GUI
-- =================
Section_Misc = Page_Misc:Section({ Name = 'GUI' })
Section_Misc:Button({
Name = "Open Awakenings Expert",
Desc = "",
Callback = function()

  plr.PlayerGui.Main.AwakeningToggler.Visible = true

end})
Section_Misc:Button({
Name = "Open Title Selection",
Desc = "",
Callback = function()

  replicated.Remotes.CommF_:InvokeServer("getTitles",true)

  plr.PlayerGui.Main.Titles.Visible = true

end})
DisbleChat = Section_Misc:Toggle({
Name = "Disable Chat GUI",
Desc = "",
Default = false,
Callback = function(Value)

  _G.Rechat = Value

  if  _G.Rechat == true then
    local StarterGui = game:GetService('StarterGui')
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)    
  elseif _G.chat == false then
    local StarterGui = game:GetService('StarterGui')
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)    
  end

end
})
DisbleLeaderB = Section_Misc:Toggle({
Name = "Disable Leader Board GUI",
Desc = "",
Default = false,
Callback = function(Value)

  ReLeader = Value

  if ReLeader == true then
    local StarterGui = game:GetService('StarterGui')
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)   
  elseif ReLeader == false then
    local StarterGui = game:GetService('StarterGui')
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)   
  end

end
})

-- =================
-- Boost FPS
-- =================
Section_Misc = Page_Misc:Section({ Name = 'Boost FPS' })
rtxM = Section_Misc:Toggle({
Name = "Turn on RTX Mode",
Desc = "",
Default = false,
Callback = function(Value)

  _G.RTXMode = Value

  local a = game.Lighting

  local c = Instance.new("ColorCorrectionEffect", a)

  local e = Instance.new("ColorCorrectionEffect", a)

  OldAmbient = a.Ambient

  OldBrightness = a.Brightness

  OldColorShift_Top = a.ColorShift_Top

  OldBrightnessc = c.Brightness

  OldContrastc = c.Contrast

  OldTintColorc = c.TintColor

  OldTintColore = e.TintColor    

  if not _G.RTXMode then return end

  while _G.RTXMode do wait()
    a.Ambient = Color3.fromRGB(33, 33, 33)
    a.Brightness = 0.3
    c.Brightness = 0.176
    c.Contrast = 0.39
    c.TintColor = Color3.fromRGB(217, 145, 57)
    game.Lighting.FogEnd = 999
    if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
      local a2 = Instance.new("PointLight")
      a2.Parent = plr.Character.HumanoidRootPart
      a2.Range = 15
      a2.Color = Color3.fromRGB(217, 145, 57)
    end
    if not _G.RTXMode then
      a.Ambient = OldAmbient
      a.Brightness = OldBrightness
      a.ColorShift_Top = OldColorShift_Top
      c.Contrast = OldContrastc
      c.Brightness = OldBrightnessc
      c.TintColor = OldTintColorc
      e.TintColor = OldTintColore
      game.Lighting.FogEnd = 2500
      plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
    end
  end

end
})
Section_Misc:Button({
Name = "Turn on Fast Mode",
Desc = "",
Callback = function()

  for _,zx in next, workspace:GetDescendants() do
  if table.find(Past, zx.ClassName) then  zx.Material = "Plastic" end
  end

end})
Section_Misc:Button({
Name = "Turn on Low CPU",
Desc = "",
Callback = function()

  LowCpu()

end})
Section_Misc:Button({
Name = "Remove Sky Fog",
Desc = "",
Callback = function()

  if Lighting:FindFirstChild("LightingLayers") then Lighting.LightingLayers:Destroy() end

  if Lighting:FindFirstChild("SeaTerrorCC") then Lighting.SeaTerrorCC:Destroy() end

  if Lighting:FindFirstChild("FantasySky") then Lighting.FantasySky:Destroy() end

end})

-- =================
-- Other
-- =================
Section_Misc = Page_Misc:Section({ Name = 'Other' })
Section_Misc:Button({
Name = "Rain Fruits (Client)",
Desc = "",
Callback = function()

  for i, v in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
    v.Parent = game.Workspace.Map
    v:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))
    if v.Fruit:FindFirstChild("AnimationController") then
      v.Fruit:FindFirstChild("AnimationController"):LoadAnimation(v.Fruit:FindFirstChild("Idle")):Play()
    end
    v.Handle.Touched:Connect(function(otherPart)
      if otherPart.Parent == plr.Character then
        v.Parent = plr.Backpack
        plr.Character.Humanoid:EquipTool(v)
      end
    end)
  end

end})
briggt1 = Section_Misc:Toggle({
Name = "Turn on Full Bright",
Desc = "",
Default = false,
Callback = function(Value)

  bright = Value

  if Value == true then
    Lighting.Ambient = Color3.new(1, 1, 1)
    Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
    Lighting.ColorShift_Top = Color3.new(1, 1, 1)
  else
    Lighting.Ambient = Color3.new(0, 0, 0)
    Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
    Lighting.ColorShift_Top = Color3.new(0, 0, 0)
  end  

end
})

Section_Misc:Button({
Name = "Turn on increase Boats",
Desc = "",
Callback = function()

  for _, v in pairs(workspace.Boats:GetDescendants()) do
    if table.find(ListSeaBoat, v.Name) and tostring(v.Owner.Value) == tostring(plr.Name) then              
      v.VehicleSeat.MaxSpeed = 350
      v.VehicleSeat.Torque = 0.2
      v.VehicleSeat.TurnSpeed = 5
      v.VehicleSeat.HeadsUpDisplay = true
    end
  end

end})

Section_Misc:Button({
Name = "Set Pirate Team",
Desc = "",
Callback = function()

  Pirates()

end})
Section_Misc:Button({
Name = "Set Marine Team",
Desc = "",
Callback = function()

  Marines()

end})
UnPortal = Section_Misc:Toggle({
Name = "Unlock All Portals",
Desc = "",
Default = false,
Callback = function(Value)

  _G.PortalUnLock = Value

end})

HakiSt = {"State 0","State 1","State 2","State 3","State 4","State 5"}
HakiStat = Section_Misc:Dropdown({
Name = "Select Haki States",
Items = HakiSt,
Callback = function(Value)

  _G.SelectStateHaki = Value

end})
Section_Misc:Button({
Name = "ChangeBusoStage",
Desc = "",
Callback = function()

  if _G.SelectStateHaki == "State 0" then
    replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage",0)
  elseif _G.SelectStateHaki == "State 1" then
    replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage",1)
  elseif _G.SelectStateHaki == "State 2" then
    replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage",2)
  elseif _G.SelectStateHaki == "State 3" then
    replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage",3)
  elseif _G.SelectStateHaki == "State 4" then
    replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage",4)
  elseif _G.SelectStateHaki == "State 5" then
    replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage",5)
  end

end})

DayN = Section_Misc:Dropdown({
Name = "Select Time",
Desc = "",
Items = {"Day", "Night"},
Default = Day,
Callback = function(Value)

  _G.SelectDN = Value

end})
dayornight = Section_Misc:Toggle({
Name = "Turn on Time",
Desc = "",
Default = false,
Callback = function(Value)

  _G.daylightN = Value

end})
walkWater = Section_Misc:Toggle({
Name = "Turn on Walk on Water",
Desc = "",
Default = true,
Callback = function(Value)

  _G.WalkWater_Part = Value

  if _G.WalkWater_Part then
    game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
  else
    game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
  end

end
})
iceWalk = Section_Misc:Toggle({
Name = "Turn on Ice Walk",
Desc = "",
Default = false,
Callback = function(Value)

  _G.WalkWater = Value

end})
Window:Notify({
  Title = "Glacier Hub",
  Content = "Glacier Hub comeback",
  Image = "rbxassetid://132684424743910",
  Duration = 5
})
