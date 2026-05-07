local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local button = script.Parent:WaitForChild("TextButton")

-- Fly settings
local flying = false
local speed = 70

local bodyVelocity
local bodyGyro

local moveDirection = Vector3.zero

-- Create flying movement
local function startFlying()
	bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
	bodyVelocity.Velocity = Vector3.zero
	bodyVelocity.Parent = humanoidRootPart

	bodyGyro = Instance.new("BodyGyro")
	bodyGyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
	bodyGyro.CFrame = humanoidRootPart.CFrame
	bodyGyro.Parent = humanoidRootPart

	RunService:BindToRenderStep("Fly", Enum.RenderPriority.Character.Value, function()
		if flying then
			local camera = workspace.CurrentCamera
			local direction = Vector3.zero

			if UIS:IsKeyDown(Enum.KeyCode.W) then
				direction += camera.CFrame.LookVector
			end
			if UIS:IsKeyDown(Enum.KeyCode.S) then
				direction -= camera.CFrame.LookVector
			end
			if UIS:IsKeyDown(Enum.KeyCode.A) then
				direction -= camera.CFrame.RightVector
			end
			if UIS:IsKeyDown(Enum.KeyCode.D) then
				direction += camera.CFrame.RightVector
			end
			if UIS:IsKeyDown(Enum.KeyCode.Space) then
				direction += Vector3.new(0,1,0)
			end
			if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
				direction -= Vector3.new(0,1,0)
			end

			if direction.Magnitude > 0 then
				direction = direction.Unit
			end

			bodyVelocity.Velocity = direction * speed
			bodyGyro.CFrame = camera.CFrame
		end
	end)
end

local function stopFlying()
	flying = false

	RunService:UnbindFromRenderStep("Fly")

	if bodyVelocity then
		bodyVelocity:Destroy()
	end

	if bodyGyro then
		bodyGyro:Destroy()
	end
end

-- Button toggle
button.Text = "Fly: OFF"

button.MouseButton1Click:Connect(function()
	flying = not flying

	if flying then
		button.Text = "Fly: ON"
		startFlying()
	else
		button.Text = "Fly: OFF"
		stopFlying()
	end
end)

-- Respawn support
player.CharacterAdded:Connect(function(char)
	character = char
	humanoidRootPart = character:WaitForChild("HumanoidRootPart")
end)
