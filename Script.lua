-- LocalScript | Controles + FPS Boost
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

-- ===== CONFIGURACIÓN EDITABLE =====
local CONFIG = {
	JumpPower = 80,     -- cambia esto
	WalkSpeed = 24,    -- cambia esto
}

-- ===== GUI =====
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "ControlGUI"
gui.ResetOnSpawn = false

local function makeButton(text, posY)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 180, 0, 40)
	b.Position = UDim2.new(0, 20, 0, posY)
	b.BackgroundColor3 = Color3.fromRGB(30,30,30)
	b.TextColor3 = Color3.fromRGB(255,255,255)
	b.Text = text
	b.Parent = gui
	return b
end

local jumpBtn = makeButton("SALTAR", 100)
local speedBtn = makeButton("VELOCIDAD", 150)
local fpsBtn   = makeButton("FPS BOOST", 200)

-- ===== FUNCIONES =====
local function getChar()
	return player.Character or player.CharacterAdded:Wait()
end

jumpBtn.MouseButton1Click:Connect(function()
	local hum = getChar():FindFirstChildOfClass("Humanoid")
	if hum then
		hum.JumpPower = CONFIG.JumpPower
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

speedBtn.MouseButton1Click:Connect(function()
	local hum = getChar():FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = CONFIG.WalkSpeed
	end
end)

fpsBtn.MouseButton1Click:Connect(function()
	-- Lighting barato
	Lighting.GlobalShadows = false
	Lighting.FogEnd = 1e6
	Lighting.EnvironmentDiffuseScale = 0
	Lighting.EnvironmentSpecularScale = 0

	-- Apaga efectos
	for _, v in ipairs(Lighting:GetChildren()) do
		if v:IsA("PostEffect") then
			v.Enabled = false
		end
	end

	-- Partes optimizadas
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.Material = Enum.Material.Plastic
			obj.Reflectance = 0
		end
	end

	print("FPS Boost activo. Hasta aquí llega la física.")
end)
