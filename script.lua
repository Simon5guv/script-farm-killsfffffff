local Players = game:GetService("Players")
local player = Players.LocalPlayer

local TOLERANCE = 10
local DESTINO_LOBBY = Vector3.new(947.71, 159.17, -1196.93)

local function bate(pos, spawn)
	return math.abs(pos.X - spawn.X) <= TOLERANCE
		and math.abs(pos.Z - spawn.Z) <= TOLERANCE
end

local function getCharacter()
	return player.Character or player.CharacterAdded:Wait()
end

local function getHumanoidAndRoot()
	local char = getCharacter()
	local humanoid = char:WaitForChild("Humanoid")
	local root = char:WaitForChild("HumanoidRootPart")
	return humanoid, root
end

local function andar(lista)
	local humanoid, root = getHumanoidAndRoot()

	for i = 2, #lista do
		if humanoid.Health <= 0 then
			return false
		end

		humanoid:MoveTo(lista[i])
		local ok = humanoid.MoveToFinished:Wait()

		if humanoid.Health <= 0 then
			return false
		end

		if not ok then
			return false
		end
	end

	return true
end

local lobby = {
	rota1 = {
		Vector3.new(939.35, 159.04, -1146.00),
		Vector3.new(939.35, 159.04, -1148.97),
		Vector3.new(942.41, 159.04, -1167.48),
		Vector3.new(938.64, 159.64, -1187.88),
		DESTINO_LOBBY,
	},
	rota2 = {
		Vector3.new(929.76, 159.05, -1177.15),
		Vector3.new(943.62, 159.04, -1190.60),
		DESTINO_LOBBY,
	},
	rota3 = {
		Vector3.new(916.85, 159.05, -1146.00),
		Vector3.new(917.79, 159.05, -1161.48),
		Vector3.new(928.02, 159.05, -1178.60),
		Vector3.new(945.89, 159.14, -1190.24),
		Vector3.new(947.57, 159.17, -1191.83),
		DESTINO_LOBBY,
	},
	rota4 = {
		Vector3.new(914.29, 159.05, -1157.99),
		Vector3.new(928.08, 159.04, -1170.18),
		Vector3.new(938.83, 159.73, -1185.46),
		Vector3.new(947.75, 159.17, -1191.27),
		DESTINO_LOBBY,
	},
	rota5 = {
		Vector3.new(917.85, 159.05, -1167.50),
		Vector3.new(928.97, 159.05, -1173.36),
		Vector3.new(942.00, 159.07, -1188.58),
		Vector3.new(947.38, 159.17, -1189.43),
		DESTINO_LOBBY,
	},
	rota6 = {
		Vector3.new(927.42, 159.05, -1137.49),
		Vector3.new(916.88, 159.05, -1153.23),
		Vector3.new(921.47, 159.05, -1173.30),
		Vector3.new(938.24, 159.71, -1185.66),
		Vector3.new(947.28, 159.17, -1190.19),
		DESTINO_LOBBY,
	},
	rota7 = {
		Vector3.new(944.85, 159.05, -1156.00),
		Vector3.new(937.63, 159.05, -1173.38),
		Vector3.new(943.26, 159.08, -1191.10),
		Vector3.new(947.59, 159.17, -1191.38),
		DESTINO_LOBBY,
	},
	rota8 = {
		Vector3.new(940.85, 159.05, -1168.00),
		Vector3.new(940.54, 159.17, -1180.12),
		Vector3.new(947.28, 159.17, -1189.94),
		DESTINO_LOBBY,
	},
}

local mapas = {
	hospital = {
		pos1 = {
			Vector3.new(426.03,39.36,-3980.61),
			Vector3.new(432.33,39.36,-3984.76),
			Vector3.new(441.16,39.36,-3993.37),
			Vector3.new(430.49,39.36,-4012.54),
			Vector3.new(428.81,39.36,-4038.22),
		},
		pos2 = {
			Vector3.new(427.66,39.36,-4037.81),
			Vector3.new(430.95,39.36,-4027.87),
			Vector3.new(434.53,39.36,-4011.54),
			Vector3.new(440.82,39.36,-3986.39),
			Vector3.new(426.43,39.36,-3980.02),
		}
	},

	fabrica = {
		pos1 = {
			Vector3.new(402.30,48.23,-3990.80),
			Vector3.new(466.80,46.38,-3984.70),
			Vector3.new(455.07,48.88,-4054.34),
			Vector3.new(466.63,46.38,-4060.61),
		},
		pos2 = {
			Vector3.new(467.30,46.38,-4061.00),
			Vector3.new(461.81,48.98,-4040.72),
			Vector3.new(466.97,46.38,-3987.72),
			Vector3.new(402.75,48.23,-3990.71),
		}
	},

	casa = {
		pos1 = {
			Vector3.new(434.94,51.09,-3956.39),
			Vector3.new(450.38,51.09,-3960.72),
			Vector3.new(457.99,54.29,-3970.18),
			Vector3.new(460.87,54.29,-4033.87),
			Vector3.new(441.12,51.89,-4039.23),
		},
		pos2 = {
			Vector3.new(440.94,51.89,-4038.39),
			Vector3.new(456.38,54.29,-4035.34),
			Vector3.new(461.42,54.29,-4008.68),
			Vector3.new(453.92,54.29,-3969.20),
			Vector3.new(435.18,51.09,-3956.64),
		}
	},

	nsoficee = {
		pos1 = {
			Vector3.new(441.71,52.16,-4020.30),
			Vector3.new(435.26,52.16,-4018.94),
			Vector3.new(431.25,52.16,-4010.74),
			Vector3.new(430.44,52.16,-3960.05),
			Vector3.new(440.41,52.16,-3947.91),
		},
		pos2 = {
			Vector3.new(440.92,52.16,-3948.50),
			Vector3.new(431.70,52.16,-3956.77),
			Vector3.new(430.02,52.16,-3988.08),
			Vector3.new(433.77,52.16,-4019.63),
			Vector3.new(442.42,52.16,-4019.54),
		}
	},

	mansao = {
		pos1 = {
			Vector3.new(384.11,45.81,-4006.40),
			Vector3.new(394.75,45.81,-4022.75),
			Vector3.new(424.02,45.80,-4023.10),
			Vector3.new(450.89,45.81,-4020.03),
			Vector3.new(453.29,45.81,-4006.65),
		},
		pos2 = {
			Vector3.new(452.91,45.81,-4006.40),
			Vector3.new(453.13,45.81,-4018.90),
			Vector3.new(414.24,45.80,-4021.74),
			Vector3.new(396.00,45.81,-4022.96),
			Vector3.new(383.90,45.81,-4006.80),
		}
	},
}

local function rodarLobby()
	local _, root = getHumanoidAndRoot()
	local pos = root.Position

	for nome, rota in pairs(lobby) do
		if bate(pos, rota[1]) then
			print("Lobby:", nome)
			return andar(rota)
		end
	end

	return false
end

local function rodarMapa()
	local _, root = getHumanoidAndRoot()
	local pos = root.Position

	for nome, mapa in pairs(mapas) do
		if bate(pos, mapa.pos1[1]) then
			print("Mapa:", nome, "pos1")
			return andar(mapa.pos1)
		elseif bate(pos, mapa.pos2[1]) then
			print("Mapa:", nome, "pos2")
			return andar(mapa.pos2)
		end
	end

	return false
end

while true do
	local humanoid, root = getHumanoidAndRoot()
	local pos = root.Position

	if pos.Y > 100 then
		rodarLobby()
	else
		rodarMapa()
	end

	task.wait(1)

	if humanoid.Health <= 0 then
		player.CharacterAdded:Wait()
		task.wait(1)
	end
end
