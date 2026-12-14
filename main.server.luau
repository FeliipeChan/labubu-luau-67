--!strict
-- labubu-luau-67
-- Script simples de teste em Luau (Roblox), feito pelo Labubu pro Felipe.
-- Como usar: no Roblox Studio, coloque este Script dentro de ServerScriptService
-- (ou dentro de uma Part chamada "Bloco67" no Workspace) e aperte Play.

local bloco = Instance.new("Part")
bloco.Name = "Bloco67"
bloco.Size = Vector3.new(4, 1, 4)
bloco.Position = Vector3.new(0, 5, 0)
bloco.Anchored = true
bloco.Color = Color3.fromRGB(255, 170, 0)
bloco.Parent = workspace

local podeTocar = true

bloco.Touched:Connect(function(quemTocou: BasePart)
	if not podeTocar then
		return
	end
	podeTocar = false

	print("seis sete 😂", quemTocou.Name, "tocou no Bloco67!")
	bloco.Color = Color3.fromHSV(math.random(), 0.8, 1)

	task.wait(1)
	podeTocar = true
end)

-- O bloco gira devagarinho pra sempre
while true do
	bloco.CFrame *= CFrame.Angles(0, math.rad(2), 0)
	task.wait()
end
