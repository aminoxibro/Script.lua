local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

local Window = OrionLib:MakeWindow({
    Name = "l7aj hub | Blox Fruits Edition", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "l7ajBloxFruit",
    IntroText = "l7aj hub - Loading Fruits Finder..."
})

-- الأقسام
local MainTab = Window:MakeTab({ Name = "Main", Icon = "rbxassetid://4483345998" })
local FruitTab = Window:MakeTab({ Name = "Devil Fruit", Icon = "rbxassetid://4483345998" }) -- قسم الفواكه
local TeleportTab = Window:MakeTab({ Name = "Teleport", Icon = "rbxassetid://4483345998" })

-- [خاصية الانتقال للفواكه]
FruitTab:AddButton({
	Name = "Teleport to Fruit (On Ground)",
	Callback = function()
        local found = false
        for _, v in pairs(game.Workspace:GetChildren()) do
            -- البحث عن الأدوات التي تحتوي على كلمة "Fruit" في اسمها وموجودة في Workspace
            if v:IsA("Tool") and (v.Name:find("Fruit") or v:FindFirstChild("Handle")) then
                local character = game.Players.LocalPlayer.Character
                if character and character:FindFirstChild("HumanoidRootPart") then
                    character.HumanoidRootPart.CFrame = v.Handle.CFrame
                    found = true
                    OrionLib:MakeNotification({
                        Name = "l7aj hub",
                        Content = "تم العثور على فاكهة والانتقال إليها: " .. v.Name,
                        Image = "rbxassetid://4483345998",
                        Time = 5
                    })
                end
            end
        end
        
        if not found then
            OrionLib:MakeNotification({
                Name = "l7aj hub",
                Content = "عذراً، لا توجد فواكه على الأرض حالياً",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
  	end
})

-- إضافة خاصية قنص الفواكه تلقائياً (اختياري)
FruitTab:AddToggle({
	Name = "Auto Collect Fruits (Loop)",
	Default = false,
	Callback = function(Value)
		_G.AutoFruit = Value
        while _G.AutoFruit do
            for _, v in pairs(game.Workspace:GetChildren()) do
                if v:IsA("Tool") and (v.Name:find("Fruit") or v:FindFirstChild("Handle")) then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
                    wait(0.5)
                end
            end
            wait(5) -- يفحص كل 5 ثواني
        end
	end    
})

-- زر إغلاق السكربت
local SettingsTab = Window:MakeTab({ Name = "Settings", Icon = "rbxassetid://4483345998" })
SettingsTab:AddButton({
	Name = "Destroy l7aj hub",
	Callback = function()
        OrionLib:Destroy()
  	end
})

OrionLib:Init()

