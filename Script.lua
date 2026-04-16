-- Load Rayfield
local Rayfield = loadstring(game:HttpGet(string.char(104,116,116,112,115,58,47,47,115,105,114,105,117,115,46,109,101,110,117,47,114,97,121,102,105,101,108,100)))()

local Window = Rayfield:CreateWindow({
	Name = (function()
		local a = "Add Mutations"
		return a
	end)(),
	LoadingTitle = "Brainrot Mutation Giver",
	LoadingSubtitle = "By Araf Scripts",
	ConfigurationSaving = { Enabled = false }
})

local Tab = Window:CreateTab("Main", 4483362458)

Tab:CreateParagraph({
	Title = "01000011 01001111 01000100 01000101",
	Content = "01000011 01001111 01000100 01000101 00100000 01010011 01011001 01010011 01010100 01000101 01001101"
})

local toolName = ""
local mutationName = ""

Tab:CreateInput({
	Name = "Enter brainrot name (Must Be In Inventory)",
	PlaceholderText = "e.g. Chimpanzini Bananini",
	RemoveTextAfterFocusLost = false,
	Callback = function(text)
		local t = text
		local b = tostring(t)
		toolName = b
	end,
})

Tab:CreateInput({
	Name = "Enter Mutation",
	PlaceholderText = "Admin (Best), Electric, Golden, etc",
	RemoveTextAfterFocusLost = false,
	Callback = function(text)
		local x = text
		local y = "" .. x
		mutationName = y
	end,
})

Tab:CreateButton({
	Name = "Apply",
	Callback = function()
		local p = game:GetService("Players").LocalPlayer
		local bp = p:WaitForChild("Backpack")
		local tName = toolName

		local tool = bp:FindFirstChild(tName)

		if not tool then
			Rayfield:Notify({
				Title = "Error",
				Content = (function()
					local s = {"T","o","o","l"," ","n","o","t"," ","f","o","u","n","d","!"}
					return table.concat(s)
				end)(),
				Duration = 3
			})
			return
		end

		local rs = game:GetService("ReplicatedStorage")
		local ev = rs:WaitForChild("ApplyMutationEvent")

		local m = mutationName
		ev:FireServer(tool, m)

		Rayfield:Notify({
			Title = "Success",
			Content = "Applied " .. tostring(m),
			Duration = 3
		})
	end,
})
