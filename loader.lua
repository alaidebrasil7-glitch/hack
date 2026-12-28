local CONFIG = {
	URL = "https://raw.githubusercontent.com/alaidebrasil7-glitch/hack/refs/heads/main/NEXUS_MM2_1.0_FINAL.lua?token=GHSAT0AAAAAAEVK5OMRCDVVYIYQTAJT4CFC2ZSIR6Q",
	DURACAO = 15,
	AUTO_ABRIR = 10,
	TAMANHO = 0.9,
}

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local lp = Players.LocalPlayer
local PlayerGui = lp:WaitForChild("PlayerGui")

local ENV = (getgenv and getgenv()) or _G
if ENV.FecharTela then pcall(ENV.FecharTela) end

local AZUL = Color3.fromHex("0231CC")
local BRANCO = Color3.fromHex("FFFFFF")
local LIMA = Color3.fromHex("BAFC00")
local VOID = Color3.fromRGB(8, 12, 26)
local PAINEL = Color3.fromRGB(15, 22, 44)
local TINTA = Color3.fromRGB(10, 15, 32)
local CLARO = Color3.fromHex("EEF3FF")

local tipos = {Enum.CoreGuiType.PlayerList, Enum.CoreGuiType.Health, Enum.CoreGuiType.Backpack,
	Enum.CoreGuiType.Chat, Enum.CoreGuiType.EmotesMenu}
local salvo, escondidas = {}, {}
for _, t in ipairs(tipos) do
	pcall(function() salvo[t] = StarterGui:GetCoreGuiEnabled(t) end)
end

local function esconderEm(pegar, minha)
	pcall(function()
		local raiz = pegar()
		local lista = raiz:GetDescendants()
		table.insert(lista, raiz)
		for _, g in ipairs(lista) do
			pcall(function()

				if g:IsA("ScreenGui") and g.Enabled and g ~= minha and not minha:IsDescendantOf(g) then
					escondidas[g] = true
					g.Enabled = false
				end
			end)
		end
	end)
end

local function esconderHud(minha)
	for _, t in ipairs(tipos) do
		pcall(function() StarterGui:SetCoreGuiEnabled(t, false) end)
	end
	pcall(function() StarterGui:SetCore("TopbarEnabled", false) end)
	esconderEm(function() return PlayerGui end, minha)
	esconderEm(function() return game:GetService("CoreGui") end, minha)
	esconderEm(function() return gethui() end, minha)
end

local function restaurarHud()
	for _, t in ipairs(tipos) do
		pcall(function() StarterGui:SetCoreGuiEnabled(t, salvo[t] ~= false) end)
	end
	pcall(function() StarterGui:SetCore("TopbarEnabled", true) end)
	for g in pairs(escondidas) do
		pcall(function() g.Enabled = true end)
	end
end

local vivo, pronto, saindo, escuro = true, false, false, false
local conexoes, temas = {}, {}

local function ligar(sinal, fn)
	local c = sinal:Connect(fn)
	table.insert(conexoes, c)
	return c
end
local function tw(o, t, props, estilo, dir)
	local a = TweenService:Create(o, TweenInfo.new(t, estilo or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	a:Play()
	return a
end
local function new(classe, props, pai)
	local o = Instance.new(classe)
	if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
	for k, v in pairs(props) do o[k] = v end
	o.Parent = pai
	return o
end
local function canto(o, r) new("UICorner", {CornerRadius = r and UDim.new(0, r) or UDim.new(1, 0)}, o) end
local function frame(x, y, w, h, cor, pai, z)
	return new("Frame", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
		BackgroundColor3 = cor or BRANCO, BackgroundTransparency = cor and 0 or 1, ZIndex = z or 1}, pai)
end
local function texto(x, y, w, h, txt, tam, pai, fonte)
	return new("TextLabel", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
		BackgroundTransparency = 1, Text = txt, TextSize = tam, Font = fonte or Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left}, pai)
end
local function botao(x, y, w, txt, pai)
	local b = new("TextButton", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 34), Text = txt,
		TextSize = 11, Font = Enum.Font.GothamBold, BackgroundColor3 = AZUL, TextColor3 = LIMA,
		AutoButtonColor = false}, pai)
	canto(b)
	return b
end
local function tema(o, prop, claro, noite)
	table.insert(temas, {o, prop, claro, noite})
	o[prop] = claro
end

local gui = new("ScreenGui", {Name = "???", IgnoreGuiInset = true, ResetOnSpawn = false,
	DisplayOrder = 2147483647, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, nil)
pcall(function() gui.ScreenInsets = Enum.ScreenInsets.None end)
if not pcall(function() gui.Parent = game:GetService("CoreGui") end) then
	if not pcall(function() gui.Parent = gethui() end) then gui.Parent = PlayerGui end
end

local function destruir()
	if not vivo then return end
	vivo = false
	for _, c in ipairs(conexoes) do c:Disconnect() end
	gui:Destroy()
	restaurarHud()
end
ENV.FecharTela = destruir

esconderHud(gui)
task.spawn(function()
	while vivo do
		esconderHud(gui)
		task.wait(1)
	end
end)

local somOn = true
local function som(arquivo, velocidade)
	if not somOn or not vivo then return end
	local x = new("Sound", {SoundId = "rbxasset://sounds/" .. arquivo, Volume = .35, PlaybackSpeed = velocidade or 1}, gui)
	x:Play()
	task.delay(2, function() x:Destroy() end)
end

local root = new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = BRANCO, ClipsDescendants = true}, gui)
new("UIGradient", {Rotation = 25, Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromHex("9DB4FF")),
	ColorSequenceKeypoint.new(.35, Color3.fromHex("EEF3FF")),
	ColorSequenceKeypoint.new(.7, Color3.fromHex("F4FFD6")),
	ColorSequenceKeypoint.new(1, Color3.fromHex("D6FF70")),
})}, root)
local mistura = new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = AZUL}, root)
new("UIGradient", {Rotation = -55, Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, .62), NumberSequenceKeypoint.new(.45, 1),
	NumberSequenceKeypoint.new(.75, 1), NumberSequenceKeypoint.new(1, .78),
})}, mistura)

local onda = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(0, 0),
	BackgroundColor3 = BRANCO, ZIndex = 2}, root)
canto(onda)
new("UIGradient", {Rotation = 35, Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, VOID),
	ColorSequenceKeypoint.new(.5, Color3.fromRGB(9, 28, 92)),
	ColorSequenceKeypoint.new(1, VOID),
})}, onda)

local borda = frame(0, 0, 0, 7, LIMA, root, 40)
borda.Position, borda.Size = UDim2.new(0, 0, 1, -7), UDim2.new(1, 0, 0, 7)

local palco = new("Frame", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
	Size = UDim2.fromOffset(760, 400), BackgroundTransparency = 1, ZIndex = 10}, root)
local escala = new("UIScale", {}, palco)
local function ajustar()
	local v = root.AbsoluteSize
	if v.X > 0 then escala.Scale = math.clamp(math.min(v.X / 810, v.Y / 430), .4, 1.35) * CONFIG.TAMANHO end
end
ajustar()
ligar(root:GetPropertyChangedSignal("AbsoluteSize"), ajustar)

local marca = texto(6, 6, 180, 34, "???", 17, palco, Enum.Font.GothamBlack)
tema(marca, "TextColor3", AZUL, LIMA)
local info = texto(178, 6, 200, 34, "", 11, palco, Enum.Font.Code)
tema(info, "TextColor3", AZUL, BRANCO)
local btSom = botao(502, 6, 90, "SOM: ON", palco)
local btTema = botao(598, 6, 116, "MODO ESCURO", palco)
local btFechar = botao(722, 6, 34, "X", palco)

local esq = frame(0, 56, 340, 340, BRANCO, palco, 12)
canto(esq, 32)
esq.ClipsDescendants = true
tema(esq, "BackgroundColor3", BRANCO, PAINEL)
local dir = frame(362, 56, 398, 340, BRANCO, palco, 12)
canto(dir, 32)
tema(dir, "BackgroundColor3", BRANCO, PAINEL)
for _, c in ipairs({esq, dir}) do
	local borda = new("UIStroke", {Thickness = 2, Transparency = .45}, c)
	tema(borda, "Color", AZUL, LIMA)
end

local pool = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789/%"
local versao = {}
local function decifrar(lbl, txt)
	versao[lbl] = (versao[lbl] or 0) + 1
	local v = versao[lbl]
	task.spawn(function()
		for s = 1, #txt * 2 do
			if not vivo or versao[lbl] ~= v then return end
			local n = math.floor(s / 2)
			local out = txt:sub(1, n)
			for _ = n + 1, #txt do
				local k = math.random(#pool)
				out = out .. pool:sub(k, k)
			end
			lbl.Text = out
			task.wait(.025)
		end
		lbl.Text = txt
	end)
end

local cifra = texto(24, 22, 292, 22, "", 13, esq, Enum.Font.Code)
tema(cifra, "TextColor3", AZUL, LIMA)

local rolos = {}
for i = 1, 3 do
	local janela = frame(24 + (i - 1) * 64, 56, 58, 86, AZUL, esq)
	janela.BackgroundTransparency = .92
	janela.ClipsDescendants = true
	canto(janela, 14)
	local fita = frame(0, 0, 58, 946, nil, janela)
	for d = 0, 10 do
		local l = texto(0, d * 86, 58, 86, tostring(d % 10), 56, fita, Enum.Font.GothamBlack)
		l.TextXAlignment = Enum.TextXAlignment.Center
		tema(l, "TextColor3", TINTA, BRANCO)
	end
	rolos[i] = fita
end
local pct = texto(224, 76, 60, 50, "%", 38, esq, Enum.Font.GothamBlack)
tema(pct, "TextColor3", AZUL, LIMA)

local function girar(p)
	local u = p % 10
	local d = math.floor(p / 10) % 10 + math.max(0, u - 9)
	local c = math.floor(p / 100) + math.max(0, (p % 100) - 99)
	for i, v in ipairs({c, d, u}) do rolos[i].Position = UDim2.fromOffset(0, -v * 86) end
end

local trilho = frame(24, 162, 292, 14, AZUL, esq)
trilho.BackgroundTransparency = .85
canto(trilho)
local barra = frame(0, 0, 0, 14, BRANCO, trilho)
canto(barra)
local grad = new("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, AZUL),
	ColorSequenceKeypoint.new(.5, LIMA), ColorSequenceKeypoint.new(1, AZUL)})}, barra)

local dica = texto(24, 186, 292, 20, "Segure este quadro para acelerar", 11, esq, Enum.Font.GothamMedium)
tema(dica, "TextColor3", AZUL, BRANCO)

local cab = texto(22, 16, 354, 20, "TOQUE NO BONECO: MUDA A DANÇA", 11, dir)
tema(cab, "TextColor3", AZUL, LIMA)

local leque = frame(0, 40, 398, 230, nil, dir)
local aberto = true
local fotos = {}

local DANCAS_R15 = {
	{nome = "FLOSS", loja = 5917570207, anim = 5917459365},
	{nome = "LINE DANCE", loja = 4049646104, anim = 4049037604},
	{nome = "GOLFINHO", loja = 5938365243, anim = 5918726674},
	{nome = "ROBÔ", loja = 3576721660, anim = 3338025566},
	{nome = "ONDA", loja = 4940602656, anim = 4940564896},
	{nome = "COMEMORA", loja = 5895009708, anim = 5895324424},
}

local DANCAS_R6 = {
	{nome = "DANÇA 1", anim = 182435998},
	{nome = "DANÇA 2", anim = 182436842},
	{nome = "DANÇA 3", anim = 182436935},
	{nome = "ACENO", anim = 128777973},
	{nome = "VIBRAR", anim = 129423030},
	{nome = "RISADA", anim = 129423131},
}

local bonecos = {}
local molde, montando = nil, false

local function criarMolde()
	local char = lp.Character or lp.CharacterAdded:Wait()
	local hum = char:WaitForChild("Humanoid", 8)
	local limite = os.clock() + 6
	while not lp:HasAppearanceLoaded() and os.clock() < limite do task.wait(.1) end

	local ok, m = pcall(function()
		local desc
		local temDesc = pcall(function() desc = hum:GetAppliedDescription() end)
		if not temDesc or not desc then desc = Players:GetHumanoidDescriptionFromUserId(lp.UserId) end
		return Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
	end)
	if ok and m then return m end

	local antes = char.Archivable
	char.Archivable = true
	m = char:Clone()
	char.Archivable = antes
	for _, d in ipairs(m:GetDescendants()) do
		if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" and d.Name ~= "Head"
			and d.Parent == m and d.Transparency > .9 then
			d.Transparency = 0
		end
	end
	return m
end

local function pegarMolde()
	while montando do task.wait(.1) end
	if not molde then
		montando = true
		local ok, m = pcall(criarMolde)
		montando = false
		if not ok then error(m) end
		molde = m
	end
	return molde
end

local function tocar(b)
	local danca = b.lista[b.pose]
	b.nome.Text = danca.nome
	local anim = Instance.new("Animation")
	anim.AnimationId = "rbxassetid://" .. danca.anim
	local ok, faixa = pcall(function() return b.animator:LoadAnimation(anim) end)
	if not ok then warn("Dança:", faixa) return end
	faixa.Priority = Enum.AnimationPriority.Action
	faixa.Looped = true
	if b.faixa then b.faixa:Stop(.35) end
	faixa:Play(.35)
	b.faixa = faixa
end

local function montarBoneco(vp, b)
	local m = pegarMolde():Clone()
	for _, d in ipairs(m:GetDescendants()) do
		if d:IsA("LuaSourceContainer") or d:IsA("Sound") or d:IsA("Tool") or d:IsA("ForceField") then
			d:Destroy()
		elseif d:IsA("BasePart") then
			d.Anchored = d.Name == "HumanoidRootPart"
			d.LocalTransparencyModifier = 0
		end
	end
	local hum = m:FindFirstChildOfClass("Humanoid")
	hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	local animator = hum:FindFirstChildOfClass("Animator") or new("Animator", {}, hum)

	m:PivotTo(CFrame.new())
	local mundo = new("WorldModel", {}, vp)
	m.Parent = mundo
	pcall(function() game:GetService("ContentProvider"):PreloadAsync({m}) end)

	local centro, tam = m:GetBoundingBox()
	b.centro = centro.Position
	b.dist = math.max(tam.Y * 2.4, tam.X * 2.3)
	b.cam = new("Camera", {FieldOfView = 30}, vp)
	vp.CurrentCamera = b.cam
	b.animator = animator
	b.lista = hum.RigType == Enum.HumanoidRigType.R15 and DANCAS_R15 or DANCAS_R6
	tocar(b)
end

local estilos = {{1, AZUL, LIMA, "AvatarHeadShot"}, {2, LIMA, AZUL, "Avatar"}, {3, TINTA, BRANCO, "AvatarBust"}}
for i, m in ipairs(estilos) do
	local c = new("ImageButton", {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(199, 112),
		Size = UDim2.fromOffset(144, 190), BackgroundColor3 = m[2], AutoButtonColor = false, Image = ""}, leque)
	canto(c, 20)
	new("UIStroke", {Color = BRANCO, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, c)

	local foto = new("ImageLabel", {Position = UDim2.fromOffset(8, 10), Size = UDim2.fromOffset(128, 136),
		BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit,
		Image = ("rbxthumb://type=%s&id=%d&w=420&h=420"):format(m[4], lp.UserId)}, c)
	local vp = new("ViewportFrame", {Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(136, 156),
		BackgroundTransparency = 1, Ambient = Color3.fromRGB(190, 190, 200), LightColor = BRANCO,
		LightDirection = Vector3.new(.4, -1, .8)}, c)
	local n = texto(0, 160, 144, 22, "...", 14, c, Enum.Font.GothamBlack)
	n.TextColor3 = m[3]
	n.TextXAlignment = Enum.TextXAlignment.Center
	fotos[i] = c
	local b = {pose = m[1], nome = n, carta = c}
	bonecos[c] = b
	task.spawn(function()
		local ok, e = pcall(montarBoneco, vp, b)
		if ok and vivo then foto.Visible = false else warn("Boneco 3D:", e) end
	end)
end

ligar(RunService.RenderStepped, function()
	local a = math.sin(os.clock() * .6) * .28
	for _, b in pairs(bonecos) do
		if b.cam then
			local lado = Vector3.new(math.sin(a) * b.dist, b.dist * .06, -math.cos(a) * b.dist)
			b.cam.CFrame = CFrame.lookAt(b.centro + lado, b.centro)
		end
	end
end)

local function arrumar(dx)
	for i, c in ipairs(fotos) do
		local k = i - 2
		c.ZIndex = i == 2 and 3 or (i == 3 and 2 or 1)
		tw(c, .45, {
			Position = UDim2.fromOffset(199 + (aberto and k * 108 or k * 7) + (i == 2 and dx or 0), 112 + (aberto and math.abs(k) * 14 or 0)),
			Rotation = (aberto and k * 14 or k * 4) + (i == 2 and dx * .1 or 0),
		}, Enum.EasingStyle.Back)
	end
end
arrumar(0)

local function trocar(lado)
	som("clickfast.wav", 1.2)
	if lado < 0 then table.insert(fotos, table.remove(fotos, 1))
	else table.insert(fotos, 1, table.remove(fotos)) end
	arrumar(0)
end

local nome = texto(22, 280, 354, 24, lp.DisplayName, 18, dir, Enum.Font.GothamBlack)
tema(nome, "TextColor3", TINTA, BRANCO)
local h = tonumber(os.date("%H")) or 12
local saudacao = h < 12 and "Bom dia" or (h < 18 and "Boa tarde" or "Boa noite")
local sub = texto(22, 304, 354, 20, ("%s  •  @%s  •  conta com %d dias"):format(saudacao, lp.Name, lp.AccountAge), 11, dir, Enum.Font.GothamMedium)
tema(sub, "TextColor3", AZUL, LIMA)

local function ehToque(i)
	return i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1
end
local function arrastavel(obj, mover, soltar)
	ligar(obj.InputBegan, function(ini)
		if not ehToque(ini) then return end
		local p0, d = ini.Position, Vector3.zero
		local m, f
		m = ligar(UIS.InputChanged, function(i)
			if i == ini or (ini.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement) then
				d = i.Position - p0
				mover(d.X / escala.Scale, d.Y / escala.Scale)
			end
		end)
		f = ligar(UIS.InputEnded, function(i)
			if i == ini or (ini.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseButton1) then
				m:Disconnect()
				f:Disconnect()
				soltar(d.X / escala.Scale, d.Y / escala.Scale)
			end
		end)
	end)
end

for _, c in ipairs(fotos) do
	arrastavel(c, function(dx)
		if c == fotos[2] then arrumar(math.clamp(dx, -90, 90)) end
	end, function(dx, dy)
		if math.abs(dx) > 40 then
			trocar(dx)
		else
			if math.abs(dx) < 8 and math.abs(dy) < 8 then
				local b = bonecos[c]
				if b.animator then
					b.pose = b.pose % #b.lista + 1
					tocar(b)
				end
				som("clickfast.wav", 1.4)
			end
			arrumar(0)
		end
	end)
end

local function aplicarTema(estado)
	if estado == escuro or not vivo then return end
	escuro = estado
	btTema.Text = escuro and "MODO CLARO" or "MODO ESCURO"
	local p = btTema.AbsolutePosition + btTema.AbsoluteSize / 2 - root.AbsolutePosition
	onda.Position = UDim2.fromOffset(p.X, p.Y)
	tw(onda, .8, {Size = escuro and UDim2.fromOffset(3200, 3200) or UDim2.fromOffset(0, 0)})
	for _, t in ipairs(temas) do
		tw(t[1], .4, {[t[2]] = escuro and t[4] or t[3]})
	end
end
ligar(btTema.Activated, function() aplicarTema(not escuro) end)

local turbo = false
ligar(esq.InputBegan, function(i)
	if ehToque(i) and not pronto then
		turbo = true
		dica.Text = "TURBO 3x"
	end
end)
ligar(UIS.InputEnded, function(i)
	if ehToque(i) and turbo then
		turbo = false
		dica.Text = "Segure este quadro para acelerar"
	end
end)

local codigo, erro, baixou = nil, nil, false
local modoTeste = CONFIG.URL:find("SEU_USUARIO") ~= nil
task.spawn(function()
	if not modoTeste then
		local ok, res = pcall(function() return game:HttpGet(CONFIG.URL) end)
		if ok and res and #res > 0 then codigo = res else erro = tostring(res) end
	end
	baixou = true
end)

local function aviso(msg)
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = "???", Text = msg, Duration = 6})
	end)
end

local alca = new("TextButton", {Position = UDim2.fromOffset(24, 264), Size = UDim2.fromOffset(292, 56),
	Text = "", BackgroundColor3 = BRANCO, AutoButtonColor = false, ZIndex = 5, Visible = false}, esq)
canto(alca, 18)
new("UIGradient", {Color = ColorSequence.new(AZUL, Color3.fromHex("011B73"))}, alca)
local icone = frame(8, 8, 40, 40, LIMA, alca)
canto(icone, 12)
local t1 = texto(62, 10, 180, 20, "ABRIR AGORA", 16, alca, Enum.Font.GothamBlack)
t1.TextColor3 = BRANCO
local t2 = texto(62, 30, 180, 16, "arraste pra cima", 11, alca, Enum.Font.GothamMedium)
t2.TextColor3 = LIMA
local seta = texto(246, 8, 36, 40, "▲", 16, alca, Enum.Font.GothamBlack)
seta.TextColor3 = LIMA
seta.TextXAlignment = Enum.TextXAlignment.Center
local function linha(a, b, t)
	local d, meio = b - a, (a + b) / 2
	local l = frame(a.X, a.Y, 0, 5, AZUL, icone, 2)
	l.AnchorPoint = Vector2.new(.5, .5)
	l.Rotation = math.deg(math.atan2(d.Y, d.X))
	canto(l)
	tw(l, t, {Position = UDim2.fromOffset(meio.X, meio.Y), Size = UDim2.fromOffset(d.Magnitude + 3, 5)}, Enum.EasingStyle.Sine)
end
local levanta = 0

local function fechar()
	saindo = true
	tw(escala, .4, {Scale = 0}, Enum.EasingStyle.Back, Enum.EasingDirection.In)
	task.wait(.42)
	destruir()
end

local function abrir()
	if saindo or not pronto or not vivo then return end
	saindo = true
	t1.Text = "ABRINDO..."
	som("electronicpingshort.wav", 1.6)
	for _, d in ipairs(palco:GetChildren()) do
		if d:IsA("Frame") and d.ZIndex == 11 then tw(d, .2, {BackgroundTransparency = 1}) end
	end
	tw(escala, .25, {Scale = escala.Scale * .94})
	task.wait(.22)
	for i, c in ipairs({esq, dir}) do
		task.delay((i - 1) * .12, function()
			if not vivo then return end
			tw(c, .55, {Position = UDim2.fromOffset(c.Position.X.Offset, -520)},
				Enum.EasingStyle.Back, Enum.EasingDirection.In)
		end)
	end
	task.wait(.5)
	if not vivo then return end
	tw(root, .75, {Position = UDim2.fromScale(0, -1.1)}, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
	task.wait(.8)
	if not vivo then return end
	destruir()
	if modoTeste then
		aviso("Modo teste: coloque seu link em CONFIG.URL")
		return
	end
	local fn, e = loadstring(codigo)
	if not fn then aviso("Erro no script do link") warn(e) return end
	local ok, falha = pcall(fn)
	if not ok then aviso("O script deu erro") warn(falha) end
end

for _, obj in ipairs({alca, esq}) do
	arrastavel(obj, function(_, dy)
		if pronto and not saindo then levanta = math.min(0, dy) end
	end, function()
		local subiu = levanta
		levanta = 0
		if subiu < -60 then abrir() end
	end)
end

ligar(alca.Activated, abrir)

ligar(btFechar.Activated, function()
	if saindo then return end
	saindo = true
	versao[cifra] = (versao[cifra] or 0) + 1
	local t = cifra.Text
	for i = #t, 0, -1 do
		cifra.Text = t:sub(1, i)
		task.wait(.02)
	end
	fechar()
end)

for i, c in ipairs({esq, dir}) do
	local x, w = c.Position.X.Offset, c.Size.X.Offset
	local sombra = frame(x + 6, 68, w - 12, 340, AZUL, palco, 11)
	sombra.BackgroundTransparency = 1
	canto(sombra, 32)
	c.Position = UDim2.fromOffset(x, 140)
	c.Visible = false
	task.delay(i * .18, function()
		if not vivo then return end
		c.Visible = true
		tw(c, .9, {Position = UDim2.fromOffset(x, 56)}, Enum.EasingStyle.Back)
		tw(sombra, 1.2, {BackgroundTransparency = .84})
	end)
end

trilho.ClipsDescendants = true
local brilho = frame(-80, 0, 60, 14, BRANCO, trilho, 3)
new("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(.5, .25), NumberSequenceKeypoint.new(1, 1)})}, brilho)

local resto = texto(236, 186, 80, 20, "", 11, esq, Enum.Font.Code)
resto.TextXAlignment = Enum.TextXAlignment.Right
tema(resto, "TextColor3", AZUL, LIMA)

local etapas = {}
for i, n in ipairs({"AVATAR", "LINK", "PRONTO"}) do
	local c = frame(24 + (i - 1) * 100, 214, 92, 32, AZUL, esq)
	c.BackgroundTransparency = .92
	canto(c, 10)
	local borda = new("UIStroke", {Thickness = 1.5, Transparency = .6}, c)
	tema(borda, "Color", AZUL, LIMA)
	local l = texto(0, 0, 92, 32, n, 11, c, Enum.Font.GothamBlack)
	l.TextXAlignment = Enum.TextXAlignment.Center
	tema(l, "TextColor3", AZUL, BRANCO)
	etapas[i] = {c, l, n}
end
local function marcar(i)
	local e = etapas[i]

	for k = #temas, 1, -1 do
		if temas[k][1] == e[2] then table.remove(temas, k) end
	end
	e[2].TextColor3 = LIMA
	e[2].Text = "✓ " .. e[3]
	tw(e[1], .4, {BackgroundColor3 = AZUL, BackgroundTransparency = 0})
	local s = e[1]:FindFirstChildOfClass("UIScale") or new("UIScale", {}, e[1])
	s.Scale = 1.08
	tw(s, .5, {Scale = 1}, Enum.EasingStyle.Back)
	som("electronicpingshort.wav", .9 + i * .15)
end

task.spawn(function()
	local dicas = {"TOQUE NO BONECO: MUDA A DANÇA", "ARRASTE PRO LADO: TROCA A CARTA", "BOTAO DE CIMA: MODO ESCURO"}
	local i = 1
	while vivo do
		cab.Text = dicas[i]
		tw(cab, .4, {TextTransparency = 0})
		task.wait(3.2)
		if not vivo then break end
		tw(cab, .3, {TextTransparency = 1})
		task.wait(.32)
		i = i % #dicas + 1
	end
end)

for _, b in ipairs({btSom, btTema, btFechar}) do
	local s = new("UIScale", {}, b)
	ligar(b.InputBegan, function(i)
		if ehToque(i) then tw(s, .1, {Scale = .9}) som("clickfast.wav") end
	end)
	ligar(b.InputEnded, function(i)
		if ehToque(i) then tw(s, .3, {Scale = 1}, Enum.EasingStyle.Back) end
	end)
end
ligar(btSom.Activated, function()
	somOn = not somOn
	btSom.Text = somOn and "SOM: ON" or "SOM: OFF"
end)

local quadros, relogio, subida = 0, os.clock(), 0
ligar(RunService.RenderStepped, function(dt)
	local t = os.clock()
	quadros = quadros + 1
	if t - relogio >= 1 then
		local ping = 0
		pcall(function() ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
		info.Text = ("%d FPS • %d ms"):format(quadros, ping)
		quadros, relogio = 0, t
	end

	if not saindo then
		subida = subida + (levanta - subida) * math.min(1, dt * 16)
		root.Position = UDim2.fromOffset(0, subida * escala.Scale)
		local forca = math.clamp(-subida / 60, 0, 1)
		t1.Text = forca >= 1 and "SOLTE PARA ABRIR" or "ABRIR AGORA"
		alca.Size = UDim2.fromOffset(292, 56 + forca * 8)
	end
	brilho.Position = UDim2.fromOffset((t * 180) % 460 - 80, 0)

	if pronto then seta.Position = UDim2.fromOffset(246, 8 - math.abs(math.sin(t * 3)) * 5) end
end)

task.spawn(function()
	decifrar(cifra, "INICIANDO...")
	local p, fase = 0, 0
	while vivo and not saindo and p < 100 do
		local dt = task.wait()
		p = math.min(baixou and 100 or 90, p + dt * 100 / CONFIG.DURACAO * (turbo and 3 or 1))
		girar(p)
		resto.Text = ("%ds"):format(math.ceil((100 - p) / 100 * CONFIG.DURACAO / (turbo and 3 or 1)))
		barra.Size = UDim2.fromScale(p / 100, 1)
		if erro then break end
		if fase == 0 and p >= 25 then
			fase = 1
			marcar(1)
			decifrar(cifra, "LENDO SEU AVATAR...")
		elseif fase == 1 and p >= 70 then
			fase = 2
			marcar(2)
			decifrar(cifra, "PREPARANDO LINK...")
		end
	end
	if not vivo or saindo then return end
	if erro then
		warn(erro)
		decifrar(cifra, "FALHA NO LINK: FECHE NO X")
		return
	end

	girar(100)
	resto.Visible = false
	marcar(3)
	turbo, pronto = false, true
	decifrar(cifra, "CONCLUIDO!")
	dica.Visible = false
	alca.Visible = true
	local pop = new("UIScale", {Scale = .8}, alca)
	alca.Position = UDim2.fromOffset(24, 264)
	tw(pop, .4, {Scale = 1}, Enum.EasingStyle.Back)
	task.wait(.25)
	if not vivo then return end
	linha(Vector2.new(11, 21), Vector2.new(18, 28), .18)
	task.wait(.17)
	if not vivo then return end
	linha(Vector2.new(18, 28), Vector2.new(30, 13), .25)
	if CONFIG.AUTO_ABRIR > 0 then task.delay(CONFIG.AUTO_ABRIR, abrir) end
end)
