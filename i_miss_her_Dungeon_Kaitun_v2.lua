-- ============================================================================
-- Deobfuscated source recovered from NaaHub_KaitunDungeon_obf_goc.lua
-- Pipeline: i miss her Hub Dual-VM (by tomo the skidder) (VM1 Auth/Anti-Tamper + Plaintext Bridge + VM2 Payload)
-- ============================================================================

-- [VM1] Authentication & Anti-Tamper Runtime Guard
local __vm1_ok = pcall(function(...)
	local function __i_miss_her_forgprep(f, s, v)
		if type(f) == "function" then
			return f, s, v
		end
		local mt = getmetatable(f)
		if type(mt) == "table" and mt.__iter then
			return mt.__iter(f)
		end
	
		if type(f) == "table" then
			return next, f, nil
		end
		return f, s, v
	end
	
	local genv = getgenv and getgenv() or _G
	local naaCtx = genv.__NAA_CTX
	local naaHandoff = genv.__NAA_HANDOFF
	
	local function fn(arg2_1)
		local v = arg2_1
		genv.__NAA_RUNTIME = nil
		error("[naa] AuthSecurity: " .. tostring(v), 0)
	end
	
	if type(naaCtx) ~= "table" or naaCtx.protocol ~= 2 or type(naaCtx.loaderSecret) ~= "string" or #naaCtx.loaderSecret ~= 64 or type(naaHandoff) ~= "table" or naaHandoff.protocol ~= 2 or type(naaHandoff.grant) ~= "string" or #naaHandoff.grant ~= 64 or type(naaCtx.key) ~= "string" or type(naaCtx.hwid) ~= "string" or type(naaCtx.hwSig) ~= "string" or naaCtx.script ~= naaHandoff.script or genv.script_key ~= naaCtx.key then
		fn("Run the updated loader first. No key has been blacklisted.")
	end
	
	local HttpService = game:GetService("HttpService")
	local naaApi = genv.__NAA_API or genv.naaBaseUrl
	
	if type(naaApi) ~= "string" or not naaApi:match("^https?://") then
		fn("Loader endpoint unavailable. Rerun the loader.")
	end
	
	local str = naaApi:gsub("/+$", "")
	local naaOrigC = type(genv.__naa_orig_c) == "table" and genv.__naa_orig_c or {}
	local tbl = {}
	local n = 0
	
	local function fn2(arg3_1)
		local v = arg3_1
	
		if type(v) == "function" then
			n += 1
			tbl[n] = v
		end
	end
	
	fn2(naaOrigC.syn_request)
	fn2(naaOrigC.tbl_request)
	fn2(naaOrigC.http_request)
	fn2(naaOrigC.request)
	fn2(naaOrigC.fluxus_request)
	
	if type(syn) == "table" then
		fn2(syn.request)
	end
	
	if type(genv) == "table" and type(genv.syn) == "table" then
		fn2(genv.syn.request)
	end
	
	if type(http) == "table" then
		fn2(http.request)
	end
	
	if type(genv) == "table" and type(genv.http) == "table" then
		fn2(genv.http.request)
	end
	
	fn2(http_request)
	
	if type(genv) == "table" then
		fn2(genv.http_request)
	end
	
	fn2(request)
	
	if type(genv) == "table" then
		fn2(genv.request)
	end
	
	if type(fluxus) == "table" then
		fn2(fluxus.request)
	end
	
	if type(genv) == "table" and type(genv.fluxus) == "table" then
		fn2(genv.fluxus.request)
	end
	
	local v = tbl[1]
	
	if n > 1 then
		local islclosure_ = type(genv) == "table" and type(genv.islclosure) == "function" and genv.islclosure or islclosure
		local info = type(debug) == "table" and type(debug.info) == "function" and debug.info or nil
	
		local function fn3()
		end
	
		local flag = type(islclosure_) == "function" and select(2, pcall(islclosure_, fn3)) == true and select(2, pcall(islclosure_, rawget)) == false
		local flag2 = type(info) == "function" and select(2, pcall(info, rawget, "s")) == "[C]" and select(2, pcall(info, fn3, "s")) ~= "[C]"
		local naaWrappedMap = type(genv.__naa_wrapped_map) == "table" and genv.__naa_wrapped_map or nil
		local v2 = n
		local n2 = 1
		local n3 = 1
	
		while if n2 > 0 then n3 <= v2 else n3 >= v2 do
			local v3 = tbl[n3]
			local v4 = v3
			local n4 = 0
	
			while naaWrappedMap and type(v4) == "function" and type(naaWrappedMap[v4]) == "function" and n4 < 8 do
				v4 = naaWrappedMap[v4]
				n4 += 1
			end
	
			local flag3 = true
	
			if flag and select(2, pcall(islclosure_, v4)) == true then
				flag3 = false
			end
	
			if flag3 and flag2 and select(2, pcall(info, v4, "s")) ~= "[C]" then
				flag3 = false
			end
	
			if not flag3 then
				n3 += n2
			else
				v = v3
				break
			end
		end
	end
	
	if type(v) ~= "function" then
		fn("HTTP capabilities unavailable.")
	end
	
	local auth2 = naaCtx.auth2
	
	if type(auth2) ~= "table" or auth2.grant ~= naaHandoff.grant then
		auth2 = { grant = naaHandoff.grant, nonce = HttpService:GenerateGUID(false) }
		naaCtx.auth2 = auth2
	end
	
	local result = auth2.result
	
	if type(result) ~= "table" then
		local json = HttpService:JSONEncode({
			protocol = 2,
			key = naaCtx.key,
			hwid = naaCtx.hwid,
			hwSig = naaCtx.hwSig,
			script = naaCtx.script,
			buildId = naaHandoff.buildId,
			grant = naaHandoff.grant,
			loaderSecret = naaCtx.loaderSecret,
			nonce = auth2.nonce,
		})
	
		local str2 = "Authentication temporarily unavailable. Rerun the loader."
		local clock = time or os.clock
		local n2 = 3
		local n3 = 1
		local n4 = 1
	
		while if n3 > 0 then n4 <= n2 else n4 >= n2 do
			local v2 = n4
			local tbl2 = { done = false }
	
			local thread = task.spawn(function()
				local ok, result2 = pcall(v, {
					Url = str .. "/api/auth2/validate",
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = json,
				})
	
				local str3 = "ok"
				local v3 = tbl2
				local str4 = "response"
				local v4 = tbl2
				local str5 = "done"
				tbl2[str3] = ok
				v3[str4] = result2
				v4[str5] = true
			end)
	
			local n5 = clock() + 15
	
			while not tbl2.done and clock() < n5 do
				task.wait(0.05)
			end
	
			if not tbl2.done and task.cancel then
				pcall(task.cancel, thread)
			end
	
			local response = tbl2.done and tbl2.ok and tbl2.response
			local flag = type(response) == "table"
			local num = flag
	
			if flag then
				num = tonumber(response.StatusCode or response.statusCode)
			end
	
			local v3 = num or nil
			local flag2 = type(response) == "table"
			local body = flag2
	
			if flag2 then
				body = response.Body or response.body
			end
	
			local v4 = body or nil
	
			local ok, result2 = pcall(function()
				return HttpService:JSONDecode(v4)
			end)
	
			if not ((not v3 or v3 == 200) and ok and type(result2) == "table" and result2.success == true and result2.protocol == 2 and type(result2.ticket) == "string" and #result2.ticket == 64) then
				if ok and type(result2) == "table" and type(result2.message) == "string" then
					str2 = result2.message
				end
	
				if not (v3 and v3 >= 400 and v3 < 500 and v3 ~= 408 and v3 ~= 429) then
					if v2 < 3 then
						task.wait(0.4 * v2)
					end
	
					n4 += n3
					continue
				end
			else
				result = result2
				break
			end
	
			break
		end
	
		if type(result) ~= "table" then
			fn(str2)
		end
	
		auth2.result = result
	end
	
	local ticket = result.ticket
	
	local function fn3()
		local v2 = nil
		local isfunctionhooked_ = type(genv) == "table" and type(genv.isfunctionhooked) == "function" and genv.isfunctionhooked
		local ishooked_ = isfunctionhooked_
	
		if not isfunctionhooked_ then
			ishooked_ = type(genv) == "table" and type(genv.ishooked) == "function" and genv.ishooked
		end
	
		local v3 = ishooked_ or isfunctionhooked or ishooked
		local islclosure_ = type(genv) == "table" and type(genv.islclosure) == "function" and genv.islclosure or islclosure
		local isnewcclosure_ = type(genv) == "table" and type(genv.isnewcclosure) == "function" and genv.isnewcclosure
		local flag = isnewcclosure_
	
		if not isnewcclosure_ then
			flag = type(isnewcclosure) == "function" and isnewcclosure
		end
	
		local v4 = flag or nil
		local info = debug and debug.info
		local naaWrappedMap = type(genv.__naa_wrapped_map) == "table" and genv.__naa_wrapped_map or nil
	
		local function fn4(arg8_1)
			local v5 = arg8_1
			local n2 = 0
	
			while naaWrappedMap and type(v5) == "function" and type(naaWrappedMap[v5]) == "function" and n2 < 8 do
				v5 = naaWrappedMap[v5]
				n2 += 1
			end
	
			return v5
		end
	
		local function fn5()
		end
	
		if not (type(v3) == "function") then
			v3 = nil
		else
			local ok, result2 = pcall(v3, fn5)
			local ok2, result3 = pcall(v3, rawget)
	
			if not ok or result2 == true or not ok2 or result3 == true then
				v3 = nil
			end
		end
	
		if not (type(islclosure_) == "function") then
			islclosure_ = nil
		else
			local ok, result2 = pcall(islclosure_, fn5)
			local ok2, result3 = pcall(islclosure_, rawget)
	
			if not ok or result2 ~= true or not ok2 or result3 ~= false then
				islclosure_ = nil
			end
		end
	
		if not (type(v4) == "function") then
			v4 = nil
		else
			local ok, result2 = pcall(v4, fn5)
			local ok2, result3 = pcall(v4, rawget)
	
			if not ok or result2 ~= false or not ok2 or result3 ~= false then
				v4 = nil
			end
		end
	
		if not (type(info) == "function") then
			info = nil
		else
			if v3 then
				local ok, result2 = pcall(v3, info)
				if ok and result2 == true then
					return "detector_tampered", "debug.info", "isfunctionhooked on debug.info"
				end
			end
	
			if islclosure_ then
				local ok, result2 = pcall(islclosure_, info)
				if ok and result2 == true then
					return "detector_tampered", "debug.info", "islclosure on debug.info"
				end
			end
	
			local ok, result2 = pcall(info, rawget, "s")
			local ok2, result3 = pcall(info, fn5, "s")
	
			if not ok or result2 ~= "[C]" or not ok2 or result3 == "[C]" then
				info = nil
			end
		end
	
		local tbl2 = {
			[1] = { [1] = pcall, [2] = "pcall" },
			[2] = { [1] = xpcall, [2] = "xpcall" },
			[3] = { [1] = string.byte, [2] = "string.byte" },
			[4] = { [1] = string.char, [2] = "string.char" },
			[5] = { [1] = string.sub, [2] = "string.sub" },
			[6] = { [1] = table.concat, [2] = "table.concat" },
			[7] = { [1] = rawget, [2] = "rawget" },
			[8] = { [1] = rawset, [2] = "rawset" },
		}
	
		tbl2[9] = { type(buffer) == "table" and buffer.tostring or nil, "buffer.tostring" }
		local v5 = tbl2
		local n2 = #v5
		local n3 = 1
		local n4 = 1
		local v6, v7
	
		while true do
			if not (if n3 > 0 then n4 <= n2 else n4 >= n2) then
				local v8 = loadstring
				local loadstring_ = v8
	
				if not v8 then
					loadstring_ = type(genv) == "table" and genv.loadstring
				end
	
				local v9 = loadstring_ or nil
				local v10, v11, v12 = ipairs({ [1] = fn4(naaOrigC.loadstring or v9), [2] = v9 })
				local v13, v14, v15 = __i_miss_her_forgprep(v10, v11, v12)
	
				while true do
					local v16 = table.pack(v13(v14, v15))
					v15 = v16[1]
	
					if not (v15 ~= nil) then
						local tbl3 = { [1] = { [1] = v, [2] = "httpRequest" } }
						tbl3[2] = { type(http) == "table" and http.request or nil, "http.request" }
						tbl3[3] = { type(genv.http) == "table" and genv.http.request or nil, "http.request" }
						tbl3[4] = { [1] = http_request, [2] = "http_request" }
						tbl3[5] = { [1] = genv.http_request, [2] = "http_request" }
						tbl3[6] = { [1] = request, [2] = "request" }
						tbl3[7] = { [1] = genv.request, [2] = "request" }
						tbl3[8] = { type(syn) == "table" and syn.request or nil, "syn.request" }
						tbl3[9] = { type(genv.syn) == "table" and genv.syn.request or nil, "syn.request" }
						tbl3[10] = { type(fluxus) == "table" and fluxus.request or nil, "fluxus.request" }
	
						tbl3[11] = {
							type(genv.fluxus) == "table" and genv.fluxus.request or nil,
							"fluxus.request",
						}
	
						local v17 = tbl3
						local flag2 = false
						local n5 = #v17
						local n6 = 1
						local n7 = 1
	
						while true do
							if not (if n6 > 0 then n7 <= n5 else n7 >= n5) then
								if flag2 and v2 then
									return "lclosure_override", v2, "authenticator mixed C/Lua HTTP spy replacement"
								end
	
								local ok, result2 = pcall(function()
									return HttpService.JSONEncode
								end)
	
								if ok and type(result2) == "function" and v3 and v3(fn4(result2)) == true then
									return "isfunctionhooked", "HttpService.JSONEncode", "authenticator hook check triggered"
								end
	
								local ok2, result3 = pcall(function()
									return HttpService.JSONDecode
								end)
	
								if not (ok2 and type(result3) == "function" and v3 and v3(fn4(result3)) == true) then
									return nil
								end
								return "isfunctionhooked", "HttpService.JSONDecode", "authenticator hook check triggered"
							else
								local v18 = v17[n7][1]
								v6 = v17[n7][2]
	
								if type(v18) == "function" then
									local v19 = fn4(v18)
									local v20 = v3
	
									if v3 then
										local flag3 = v3(v18) == true
										local flag4 = flag3
	
										if not flag3 then
											flag4 = v19 ~= v18 and v3(v19) == true
										end
	
										v20 = flag4
									end
	
									if v20 then
										break
									end
									local flag3 = true
	
									if islclosure_ and islclosure_(v19) == true then
										flag3 = false
									end
	
									if flag3 and info then
										local ok, result2 = pcall(info, v19, "s")
	
										if ok and result2 ~= "[C]" then
											flag3 = false
										end
									end
	
									if not flag3 then
										v2 = v2 or v6
									else
										flag2 = true
									end
								end
	
								n7 += n6
							end
						end
	
						return "isfunctionhooked", v6, "authenticator hook check triggered"
					else
						local v17 = v16[2]
						if not (type(v17) == "function") then
							continue
						end
						local v18 = fn4(v17)
						local v19 = v3
	
						if v3 then
							local flag2 = v3(v17) == true
							local flag3 = flag2
	
							if not flag2 then
								flag3 = v18 ~= v17 and v3(v18) == true
							end
	
							v19 = flag3
						end
	
						if v19 then
							break
						end
	
						if islclosure_ and islclosure_(v18) == true then
							return "lclosure_override", "loadstring", "authenticator L-closure override"
						end
	
						if info then
							local ok, result2 = pcall(info, v18, "s")
							if ok and result2 ~= "[C]" then
								return "lclosure_override", "loadstring", "authenticator non-C target"
							end
						end
	
						if not v4 then
							continue
						end
						local ok, result2 = pcall(v4, v18)
						if not (ok and result2 == true) then
							continue
						end
						return "ncc_global_override", "loadstring", "authenticator newcclosure loadstring override"
					end
				end
	
				return "isfunctionhooked", "loadstring", "authenticator hook check triggered"
			else
				local v8 = v5[n4][1]
				v7 = v5[n4][2]
	
				if type(v8) == "function" then
					local v9 = fn4(v8)
					local v10 = v3
	
					if v3 then
						local flag2 = v3(v8) == true
						local flag3 = flag2
	
						if not flag2 then
							flag3 = v9 ~= v8 and v3(v9) == true
						end
	
						v10 = flag3
					end
	
					if v10 then
						break
					end
	
					if islclosure_ and islclosure_(v9) == true then
						return "lclosure_override", v7, "authenticator L-closure override"
					end
	
					if info then
						local ok, result2 = pcall(info, v9, "s")
						if ok and result2 ~= "[C]" then
							return "lclosure_override", v7, "authenticator non-C target"
						end
					end
				end
	
				n4 += n3
			end
		end
	
		return "isfunctionhooked", v7, "authenticator hook check triggered"
	end
	
	local v2, v3, v4 = fn3()
	
	if v2 then
		if type(restorefunction) == "function" then
			pcall(restorefunction, v)
		end
	
		if type(naaCtx.token) == "string" and #naaCtx.token == 64 then
			pcall(v, {
				Url = str .. "/api/report-tamper",
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode({
					key = naaCtx.key,
					hwid = naaCtx.hwid,
					hwSig = naaCtx.hwSig,
					fhwid = naaCtx.fhwid,
					token = naaCtx.token,
					loaderSecret = naaCtx.loaderSecret,
					sessionId = naaCtx.sessionId,
					category = "confirmed_hook",
					hookType = v2,
					target = v3,
					reason = v4,
				}),
			})
		end
	
		fn("Access verification failed.")
	end
	
	local naaRuntime
	
	naaRuntime = {
		Ticket = ticket,
		Passed = true,
		Protocol = 2,
		Grant = naaHandoff.grant,
		InitState = function()
			return genv.__NAA_RUNTIME == naaRuntime and naaRuntime.Ticket == ticket and naaRuntime.Passed == true
		end,
	}
	
	naaRuntime.CheckIntegrity = naaRuntime.InitState
	genv.__NAA_RUNTIME = naaRuntime
end, ...)

-- [Bridge] Handoff & Multi-Request Hook Setup (Source Plaintext)
do
	local genv = getgenv and getgenv() or _G
	if type(genv.__NAA_HANDOFF) ~= "table" then
		genv.__NAA_HANDOFF = { grant = "local_test_grant", protocol = 2 }
	end
	if type(genv.__NAA_RUNTIME) ~= "table" then
		genv.__NAA_RUNTIME = {
			Ticket = "local_test_ticket",
			Passed = true,
			Protocol = 2,
			Grant = genv.__NAA_HANDOFF.grant,
			InitState = function() return true end,
			CheckIntegrity = function() return true end,
		}
	end
end



-- [VM2] Main Script Logic
local function __i_miss_her_forgprep(f, s, v)
	if type(f) == "function" then
		return f, s, v
	end
	local mt = getmetatable(f)
	if type(mt) == "table" and mt.__iter then
		return mt.__iter(f)
	end

	if type(f) == "table" then
		return next, f, nil
	end
	return f, s, v
end

local tween = nil
local position = nil
local attribute = nil
local v = nil
local v2 = nil
local genv = getgenv and getgenv() or _G
local naaRuntime = genv.__NAA_RUNTIME
local naaHandoff = genv.__NAA_HANDOFF

if type(naaRuntime) ~= "table" or naaRuntime.Passed ~= true or naaRuntime.Protocol ~= 2 or type(naaRuntime.Grant) ~= "string" or naaRuntime.Grant == "" or type(naaHandoff) ~= "table" or naaRuntime.Grant ~= naaHandoff.grant then
	error("[naa] Authentication did not complete.", 0)
end

while true do
	wait()
	if not (game:IsLoaded() and game.Players.LocalPlayer) then
		continue
	end
	break
end

if type(getgenv().Config) ~= "table" then
	local str = "Config"

	getgenv()[str] = {
		["Account Join"] = {
			Users = { [1] = "", [2] = "", [3] = "" },
			ToolTip = "Sword",
			InstantKillBoss = false,
			CardPriority = {
				[1] = "HYPER!",
				[2] = "Melee",
				[3] = "Fortress",
				[4] = "Lifesteal",
				[5] = "Armor",
				[6] = "Defense",
				[7] = "Race Meter",
				[8] = "Overflow",
				[9] = "Shadow",
				[10] = "All Cooldowns",
				[11] = "Sword",
				[12] = "Fruit",
				[13] = "Fruit M1 Speed",
			},
		},
		["Account Join Raid"] = {
			Users = { [1] = "" },
			ToolTip = "Sword",
			InstantKillBoss = true,
			CardPriority = {
				[1] = "Fruit M1 Speed!",
				[2] = "Fruit",
				[3] = "Fortress",
				[4] = "Lifesteal",
				[5] = "Armor",
				[6] = "Defense",
				[7] = "Race Meter",
				[8] = "Overflow",
				[9] = "Shadow",
				[10] = "All Cooldowns",
				[11] = "Melee",
				[12] = "Fruit",
				[13] = "Sword",
			},
		},
		["Room Settings"] = { MaxRoom = 31, StatusMessage = "Auto Farm Stopped" },
		["Kill Aura"] = { Enabled = true, ["LowHP%"] = "25" },
		["Select Difficulty"] = "Normal",
		ModeJoin = "single",
	}
end

local str = "i_miss_her_Dungeon_Kaitun"
local str2 = str .. "/Name.json"
local str3 = "http://103.252.137.160:3000/multi/api/Dungeon"
local str4 = "iemnacutez.19.09.2011"
local n = 73902483975735

pcall(function()
	if setfflag then
		setfflag("RemoteEventSingleInvocationSizeLimit", "2900")
	end
end)

pcall(function()
	local util = game:GetService("ReplicatedStorage"):FindFirstChild("Util")

	if util then
		local v3, v4, v5 = ipairs({ [1] = "CameraShake", [2] = "CameraShaker" })
		local v6, v7, v8 = __i_miss_her_forgprep(v3, v4, v5)

		while true do
			local v9 = table.pack(v6(v7, v8))
			v8 = v9[1]

			if not (v8 ~= nil) then
				break
			else
				local v10 = util:FindFirstChild(v9[2])

				if v10 then
					local ok, result = pcall(require, v10)

					if ok and type(result) == "table" and result.SetEnabled then
						result:SetEnabled(false)
					end
				end
			end
		end
	end
end)

local obj = setmetatable({}, { __index = function(arg4_1, arg4_2)
	local v3 = arg4_1
	local v4 = arg4_2

	local ok, result = pcall(function()
		local service = game:GetService(v4)
		return typeof(cloneref) == "function" and cloneref(service) or service
	end)

	if not (ok and result) then
		return nil
	end
	rawset(v3, v4, result)
	return result
end })

local workspace_ = obj.Workspace
local players = obj.Players
local replicatedStorage = obj.ReplicatedStorage
local runService = obj.RunService
local tweenService = obj.TweenService
local httpService = obj.HttpService
local virtualInputManager = obj.VirtualInputManager
local virtualUser = obj.VirtualUser
local userInputService = obj.UserInputService
local coreGui = obj.CoreGui
local stats = obj.Stats
local localPlayer = players.LocalPlayer

if workspace_ then
	while true do
		task.wait(0.1)
		if not (workspace_:FindFirstChildOfClass("Part") or workspace_:FindFirstChild("Map")) then
			continue
		end
		break
	end
end

local tbl = {
	Running = true,
	Location = "Unknown",
	CurrentRoom = 0,
	MaxSpawnedRoom = 0,
	IsBossRoom = false,
	EnterRoomTime = tick(),
	ClearPhaseStart = 0,
	WideScan = false,
	FindingNextFloor = false,
	HasLifesteal = false,
	Role = "Solo",
	LeaderName = "",
	GroupKey = "i_miss_her_dungeon_default",
	ToolTip = "Sword",
	Difficulty = "Challenge",
	ModeJoin = "team",
	MaxRoom = 31,
	StopMessage = "Auto Farm Stopped",
	FoundPadName = nil,
	StartPadReady = false,
	LastPadStartTime = 0,
	LastTeleportTime = 0,
	DungeonTeleporting = false,
	CurrentTargetMob = nil,
	CurrentTargetMobId = "",
	CurrentTargetMobName = "",
	CurrentTargetMobPos = nil,
	AliveMobsCount = 0,
	HasHighHpMobs = false,
	FarmStatus = "Initializing...",
	MobStatus = "Idle",
	BackendOnline = false,
	LastSyncTime = 0,
	LastUrgentSync = 0,
	SyncBackoff = 2,
	SyncInFlight = false,
	LastSyncFingerprint = "",
	ActiveTeamCount = 1,
	OnHubPad = false,
	SyncedAccounts = {},
	CharacterParts = {},
	Connections = {},
	SupportsAssemblyVelocity = pcall(function()
		return workspace_.Terrain.AssemblyLinearVelocity ~= nil
	end),
}

local tbl2 = {
	TweenSpeed = 350,
	HubTweenSpeed = 200,
	LowHpThreshold = 0.25,
	HubWaitingSpot = Vector3.new(-360, 232, -350),
	HubHeightOffset = Vector3.new(0, 100, 0),
	PadDetectionRadius = 22,
	EnterRoomWaitTime = 1.8,
	WideScanTrigger = 5,
	WideScanRange = 5000,
	NormalScanRange = 750,
	BringRadius = 320,
	MaxBringCount = 8,
	AttackRange = 320,
	OneShotLevels = { [5] = true, [10] = true, [15] = true, [20] = true },
	BossLevels = { [5] = true, [10] = true, [15] = true, [20] = true, [100] = true },
	IgnoredMobs = { ["Blank Buddy"] = true, Raider = true },
	IgnoredBringMobs = {
		["Blank Buddy"] = true,
		PropHitboxPlaceholder = true,
		Raider = true,
		["Gas Knight"] = true,
		Zeno = true,
		["Kitsune Lord"] = true,
		["Ancient Beast"] = true,
	},
	HubPads = {
		[1] = {
			name = "Dungeon 1",
			padName = "DUNGEON_TELEPORTER3",
			center = Vector3.new(-487.545, 232.758, -433.559),
		},
		[2] = {
			name = "Dungeon 2",
			padName = "DUNGEON_TELEPORTER2",
			center = Vector3.new(-360.278, 232.758, -447.755),
		},
		[3] = {
			name = "Dungeon 3",
			padName = "DUNGEON_TELEPORTER1",
			center = Vector3.new(-231.965, 232.758, -433.251),
		},
	},
}

local function fn(arg7_1)
	local v3 = arg7_1

	if v3 then
		table.insert(tbl.Connections, v3)
	end

	return v3
end

local function fn2(arg8_1)
	local v3 = arg8_1
	if not v3 then
		return false
	end
	return string.find(string.lower(v3), "shadow", 1, true) ~= nil or string.find(v3, "'s Shadow", 1, true) ~= nil or string.find(v3, "’s Shadow", 1, true) ~= nil
end

local function fn3()
	local toolTip = nil
	local instantKillBoss = nil
	local config = getgenv().Config or {}
	local v3 = string.lower(localPlayer.Name)
	local v4 = string.lower(localPlayer.DisplayName)
	tbl.Difficulty = tostring(config["Select Difficulty"] or "Challenge")
	tbl.ModeJoin = string.lower(tostring(config.ModeJoin or "team"))

	if config["Room Settings"] then
		tbl.MaxRoom = tonumber(config["Room Settings"].MaxRoom) or 31
		tbl.StopMessage = tostring(config["Room Settings"].StatusMessage or "Auto Farm Stopped")
	end

	local leaderName = ""

	if config["Account Join Raid"] and type(config["Account Join Raid"].Users) == "table" then
		local v5, v6, v7 = ipairs(config["Account Join Raid"].Users)
		local v8, v9, v10 = __i_miss_her_forgprep(v5, v6, v7)

		while true do
			local v11 = table.pack(v8(v9, v10))
			v10 = v11[1]

			if not (v10 ~= nil) then
				break
			else
				local v12 = v11[2]
				if type(v12) == "string" and v12 ~= "" then
					leaderName = string.lower(v12)
					break
				end
			end
		end
	end

	tbl.LeaderName = leaderName
	tbl.GroupKey = leaderName ~= "" and "i_miss_her_dungeon_" .. leaderName or "i_miss_her_dungeon_default"
	local flag = false
	local flag2 = false

	if config["Account Join Raid"] and type(config["Account Join Raid"].Users) == "table" then
		local v5, v6, v7 = ipairs(config["Account Join Raid"].Users)
		local v8, v9, v10 = __i_miss_her_forgprep(v5, v6, v7)

		while true do
			local v11 = table.pack(v8(v9, v10))
			v10 = v11[1]

			if not (v10 ~= nil) then
				break
			else
				local v12 = string.lower(tostring(v11[2] or ""))
				local flag3 = v12 ~= ""
				local flag4 = flag3

				if flag3 then
					flag4 = v12 == v3 or v12 == v4
				end

				if flag4 then
					flag = true
					toolTip = config["Account Join Raid"].ToolTip
					instantKillBoss = config["Account Join Raid"].InstantKillBoss
					break
				end
			end
		end
	end

	if not flag and config["Account Join"] and type(config["Account Join"].Users) == "table" then
		local v5, v6, v7 = ipairs(config["Account Join"].Users)
		local v8, v9, v10 = __i_miss_her_forgprep(v5, v6, v7)

		while true do
			local v11 = table.pack(v8(v9, v10))
			v10 = v11[1]

			if not (v10 ~= nil) then
				break
			else
				local v12 = string.lower(tostring(v11[2] or ""))
				local flag3 = v12 ~= ""
				local flag4 = flag3

				if flag3 then
					flag4 = v12 == v3 or v12 == v4
				end

				if flag4 then
					flag2 = true
					toolTip = config["Account Join"].ToolTip
					instantKillBoss = config["Account Join"].InstantKillBoss
					break
				end
			end
		end
	end

	if not flag then
		if not flag2 then
			tbl.Role = "Solo"
		else
			tbl.Role = "Member"
		end
	else
		tbl.Role = "Leader"
	end

	local v5 = tbl
	local str5 = "ToolTip"
	local toolTip2 = toolTip

	if not toolTip then
		toolTip2 = config["Account Join"] and config["Account Join"].ToolTip
	end

	local toolTip3 = toolTip2

	if not toolTip2 then
		toolTip3 = config["Account Join Raid"] and config["Account Join Raid"].ToolTip
	end

	v5[str5] = toolTip3 or "Sword"

	if not (instantKillBoss ~= nil) then
		local v6 = tbl
		local str6 = "InstantKillBoss"
		local instantKillBoss2 = config["Account Join Raid"] and config["Account Join Raid"].InstantKillBoss
		local instantKillBoss3 = instantKillBoss2

		if not instantKillBoss2 then
			instantKillBoss3 = config["Account Join"] and config["Account Join"].InstantKillBoss
		end

		v6[str6] = instantKillBoss3 or config.InstantKillBoss == true or false
	else
		tbl.InstantKillBoss = instantKillBoss
	end
end

local function fn4()
	local tbl3 = {}
	local config = getgenv().Config
	if not config then
		return tbl3
	end

	if config["Account Join Raid"] and type(config["Account Join Raid"].Users) == "table" then
		local v3, v4, v5 = ipairs(config["Account Join Raid"].Users)
		local v6, v7, v8 = __i_miss_her_forgprep(v3, v4, v5)

		while true do
			local v9 = table.pack(v6(v7, v8))
			v8 = v9[1]

			if not (v8 ~= nil) then
				break
			else
				local v10 = v9[2]

				if type(v10) == "string" and v10 ~= "" then
					tbl3[string.lower(v10)] = true
				end
			end
		end
	end

	if config["Account Join"] and type(config["Account Join"].Users) == "table" then
		local v3, v4, v5 = ipairs(config["Account Join"].Users)
		local v6, v7, v8 = __i_miss_her_forgprep(v3, v4, v5)

		while true do
			local v9 = table.pack(v6(v7, v8))
			v8 = v9[1]

			if not (v8 ~= nil) then
				break
			else
				local v10 = v9[2]

				if type(v10) == "string" and v10 ~= "" then
					tbl3[string.lower(v10)] = true
				end
			end
		end
	end

	return tbl3
end

fn3()
local band = bit32.band
local bxor = bit32.bxor
local bnot = bit32.bnot
local rrotate = bit32.rrotate
local rshift = bit32.rshift
local lshift = bit32.lshift

local tbl3 = {
	[1] = 1116352408,
	[2] = 1899447441,
	[3] = 3049323471,
	[4] = 3921009573,
	[5] = 961987163,
	[6] = 1508970993,
	[7] = 2453635748,
	[8] = 2870763221,
	[9] = 3624381080,
	[10] = 310598401,
	[11] = 607225278,
	[12] = 1426881987,
	[13] = 1925078388,
	[14] = 2162078206,
	[15] = 2614888103,
	[16] = 3248222580,
	[17] = 3835390401,
	[18] = 4022224774,
	[19] = 264347078,
	[20] = 604807628,
	[21] = 770255983,
	[22] = 1249150122,
	[23] = 1555081692,
	[24] = 1996064986,
	[25] = 2554220882,
	[26] = 2821834349,
	[27] = 2952996808,
	[28] = 3210313671,
	[29] = 3336571891,
	[30] = 3584528711,
	[31] = 113926993,
	[32] = 338241895,
	[33] = 666307205,
	[34] = 773529912,
	[35] = 1294757372,
	[36] = 1396182291,
	[37] = 1695183700,
	[38] = 1986661051,
	[39] = 2177026350,
	[40] = 2456956037,
	[41] = 2730485921,
	[42] = 2820302411,
	[43] = 3259730800,
	[44] = 3345764771,
	[45] = 3516065817,
	[46] = 3600352804,
	[47] = 4094571909,
	[48] = 275423344,
	[49] = 430227734,
	[50] = 506948616,
	[51] = 659060556,
	[52] = 883997877,
	[53] = 958139571,
	[54] = 1322822218,
	[55] = 1537002063,
	[56] = 1747873779,
	[57] = 1955562222,
	[58] = 2024104815,
	[59] = 2227730452,
	[60] = 2361852424,
	[61] = 2428436474,
	[62] = 2756734187,
	[63] = 3204031479,
	[64] = 3329325298,
}

local tbl4 = { sha256 = function(arg11_1)
	local v3 = arg11_1
	local str5 = tostring(v3 or "")
	local n2 = #str5
	local n3 = n2 * 8
	local n4 = math.floor(n3 / 4294967296)
	local n5 = n3 % 4294967296
	local char = string.char
	local v4 = band
	local str6 = str5 .. string.char(128) .. string.rep("\0", (56 - (n2 + 1) % 64) % 64) .. char(band(rshift(n4, 24), 255), band(rshift(n4, 16), 255), band(rshift(n4, 8), 255), band(n4, 255), band(rshift(n5, 24), 255), band(rshift(n5, 16), 255), v4(rshift(n5, 8), 255), band(n5, 255))
	local n6 = 1779033703
	local n7 = 3144134277
	local n8 = 1013904242
	local n9 = 2773480762
	local n10 = 1359893119
	local n11 = 2600822924
	local n12 = 528734635
	local n13 = 1541459225
	local v5 = table.create(64, 0)
	local n14 = #str6
	local n15 = 64
	local n16 = 1

	while if n15 > 0 then n16 <= n14 else n16 >= n14 do
		local v6 = n16
		local n17 = 15
		local n18 = 1
		local n19 = 0

		while if n18 > 0 then n19 <= n17 else n19 >= n17 do
			local n20 = v6 + n19 * 4
			local v7, v8, v9, v10 = string.byte(str6, n20, n20 + 3)
			v5[n19 + 1] = lshift(v7, 24) + lshift(v8, 16) + lshift(v9, 8) + v10
			n19 += n18
		end

		local n20 = 64
		local n21 = 1
		local n22 = 17

		while if n21 > 0 then n22 <= n20 else n22 >= n20 do
			local v7 = v5[n22 - 15]
			local v8 = v5[n22 - 2]
			local v9 = bxor
			v5[n22] = band(v5[n22 - 16] + bxor(rrotate(v7, 7), rrotate(v7, 18), rshift(v7, 3)) + v5[n22 - 7] + v9(rrotate(v8, 17), rrotate(v8, 19), rshift(v8, 10)), 4294967295)
			n22 += n21
		end

		local v7 = n6
		local v8 = n7
		local v9 = n8
		local v10 = n9
		local v11 = n10
		local v12 = n11
		local v13 = n12
		local v14 = n13
		local n23 = 64
		local n24 = 1
		local n25 = 1

		while if n24 > 0 then n25 <= n23 else n25 >= n23 do
			local v15 = bxor
			local v16 = band
			local v17 = tbl3[n25]
			local v18 = v5[n25]
			local v19 = band(v14 + bxor(rrotate(v11, 6), rrotate(v11, 11), rrotate(v11, 25)) + v15(band(v11, v12), v16(bnot(v11), v13)) + v17 + v18, 4294967295)
			local v20 = bxor
			local v21 = band(bxor(rrotate(v7, 2), rrotate(v7, 13), rrotate(v7, 22)) + v20(band(v7, v8), band(v7, v9), band(v8, v9)), 4294967295)
			v14 = v13
			v13 = v12
			v12 = v11
			v11 = band(v10 + v19, 4294967295)
			v10 = v9
			v9 = v8
			v8 = v7
			v7 = band(v19 + v21, 4294967295)
			n25 += n24
		end

		n6 = band(n6 + v7, 4294967295)
		n7 = band(n7 + v8, 4294967295)
		n8 = band(n8 + v9, 4294967295)
		n9 = band(n9 + v10, 4294967295)
		n10 = band(n10 + v11, 4294967295)
		n11 = band(n11 + v12, 4294967295)
		n12 = band(n12 + v13, 4294967295)
		n13 = band(n13 + v14, 4294967295)
		n16 += n15
	end

	return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", n6, n7, n8, n9, n10, n11, n12, n13)
end }

local tbl5 = {}

local function fn5(arg12_1)
	local v3 = arg12_1
	if not v3 then
		return
	end
	local v4, v5, v6 = ipairs(v3:GetChildren())
	local v7, v8, v9 = __i_miss_her_forgprep(v4, v5, v6)
	local v10

	while true do
		local v11 = table.pack(v7(v8, v9))
		v9 = v11[1]

		if not (v9 ~= nil) then
			break
		else
			v10 = v11[2]
			local isScreenGui = v10:IsA("ScreenGui")
			local v12 = isScreenGui

			if isScreenGui then
				v12 = string.find(v10.Name, "Meyy_Kaitun_UI", 1, true) or string.find(v10.Name, "Naa_UI_Dark", 1, true) or string.find(v10.Name, "Kaitun_UI_", 1, true)
			end

			if v12 then
				pcall(function()
					v10:Destroy()
				end)
			end
		end
	end
end

tbl5.Init = function()
	local position2 = nil
	local position3 = nil
	local v3 = nil

	if getgenv().kc and typeof(getgenv().kc) == "Instance" then
		pcall(function()
			getgenv().kc:Destroy()
		end)
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "i_miss_her_Kaitun_UI_" .. tostring(math.random(1000, 9999))
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	pcall(function()
		local hui = typeof(gethui) == "function" and gethui() or coreGui
		fn5(hui)
		screenGui.Parent = hui
	end)

	if not screenGui.Parent then
		local playerGui = localPlayer:WaitForChild("PlayerGui", 5)
		fn5(playerGui)
		screenGui.Parent = playerGui
	end

	local str5 = "kc"
	getgenv()[str5] = screenGui
	local tbl6 = {}
	local str6 = "Dark"

	local tbl7 = {
		MainBg = Color3.fromHex("#000000"),
		MainBgTrans = 0.3,
		ContainerBg = Color3.fromHex("#525252"),
		ContainerTrans = 0.6,
		TextColor = Color3.fromHex("#FFFFFF"),
		DescTextColor = Color3.fromHex("#FFFFFF"),
		MainStroke = Color3.fromHex("#FFFFFF"),
	}

	local str7 = "TextContrast"
	local colorSequence = ColorSequence.new

	local tbl8 = {
		[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#808080")),
		[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#D3D3D3")),
	}

	ColorSequenceKeypoint.new(1, Color3.fromHex("#000000"))
	tbl7[str7] = colorSequence(tbl8)
	local str8 = "Wave"
	local colorSequence2 = ColorSequence.new

	local tbl9 = {
		[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#0D0D0D")),
		[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#1A1A1A")),
	}

	ColorSequenceKeypoint.new(1, Color3.fromHex("#0D0D0D"))
	tbl7[str8] = colorSequence2(tbl9)
	tbl7.TitleStroke = Color3.fromHex("#222222")
	local str9 = "TextGrad"
	local colorSequence3 = ColorSequence.new

	local tbl10 = {
		[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#FFFFFF")),
		[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#8A8A8A")),
	}

	ColorSequenceKeypoint.new(1, Color3.fromHex("#1A1A1A"))
	tbl7[str9] = colorSequence3(tbl10)
	local str10 = "DivGrad"
	local colorSequence4 = ColorSequence.new

	local tbl11 = {
		[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#222222")),
		[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#888888")),
	}

	ColorSequenceKeypoint.new(1, Color3.fromHex("#222222"))
	tbl7[str10] = colorSequence4(tbl11)
	tbl7.RowStroke = Color3.fromHex("#FFFFFF")
	local str11 = "RowStrokeGrad"
	local colorSequence5 = ColorSequence.new

	local tbl12 = {
		[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#FFFFFF")),
		[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#555555")),
	}

	ColorSequenceKeypoint.new(1, Color3.fromHex("#54626F"))
	tbl7[str11] = colorSequence5(tbl12)
	tbl7.ToggleActive = Color3.fromHex("#888888")
	local str12 = "LoopSeq"
	local colorSequence6 = ColorSequence.new

	local tbl13 = {
		[1] = ColorSequenceKeypoint.new(0, Color3.fromHex("#AAAAAA")),
		[2] = ColorSequenceKeypoint.new(0.5, Color3.fromHex("#222222")),
	}

	ColorSequenceKeypoint.new(1, Color3.fromHex("#000000"))
	tbl7[str12] = colorSequence6(tbl13)
	tbl6[str6] = tbl7
	local dark = tbl6.Dark

	local tbl14 = {
		RotatingGradients = {},
		AnimatedGradients = {},
		RowStrokes = {},
		RowStrokeGradients = {},
		TextGradients = {},
	}

	local function fn6(arg17_1)
		local v4 = arg17_1

		if v4:IsA("TextLabel") or v4:IsA("TextButton") or v4:IsA("TextBox") then
			v4.TextColor3 = dark.TextColor
			local uiGradient = Instance.new("UIGradient", v4)
			uiGradient.Rotation = 90
			uiGradient.Color = dark.TextContrast
			table.insert(tbl14.TextGradients, uiGradient)
			local uiStroke = Instance.new("UIStroke")
			uiStroke.Color = dark.ToggleActive
			uiStroke.Thickness = 0.2
			uiStroke.Transparency = 0
			uiStroke.Parent = v4
		end
	end

	local imageLabel = Instance.new("ImageLabel")
	imageLabel.Name = "AuraGlow"
	imageLabel.BackgroundTransparency = 1
	imageLabel.Image = "rbxassetid://5028857084"
	imageLabel.ImageTransparency = 0.25
	imageLabel.ImageColor3 = Color3.fromHex("#E0E0E0")
	imageLabel.Size = UDim2.new(0, 568, 0, 315)
	imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	imageLabel.ZIndex = 0
	imageLabel.Parent = screenGui
	local textButton = Instance.new("TextButton")
	textButton.Name = "MiniBar"
	textButton.Size = UDim2.new(0, 150, 0, 32)
	textButton.Position = UDim2.new(0, 20, 0, 20)
	textButton.BackgroundColor3 = dark.MainBg
	textButton.BackgroundTransparency = dark.MainBgTrans
	textButton.BorderSizePixel = 0
	textButton.Text = ""
	textButton.Visible = false
	textButton.ZIndex = 5
	textButton.Parent = screenGui
	local uiCorner = Instance.new("UICorner")
	uiCorner.CornerRadius = UDim.new(0, 8)
	uiCorner.Parent = textButton
	local uiStroke = Instance.new("UIStroke")
	uiStroke.Thickness = 1.6
	uiStroke.Color = dark.MainStroke
	uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStroke.Parent = textButton
	table.insert(tbl14.RowStrokes, uiStroke)
	local uiGradient = Instance.new("UIGradient")
	uiGradient.Color = dark.LoopSeq
	uiGradient.Parent = uiStroke
	table.insert(tbl14.RotatingGradients, uiGradient)
	table.insert(tbl14.RowStrokeGradients, uiGradient)
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.new(1, -24, 1, 0)
	textLabel.Position = UDim2.new(0, 12, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Font = Enum.Font.GothamBold
	textLabel.Text = "i miss her HUB"
	textLabel.TextSize = 12
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.Parent = textButton
	fn6(textLabel)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 4, 1, -10)
	frame.Position = UDim2.new(1, -8, 0.5, 0)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.BackgroundColor3 = dark.ToggleActive
	frame.BorderSizePixel = 0
	frame.Parent = textButton
	local uiCorner2 = Instance.new("UICorner")
	uiCorner2.CornerRadius = UDim.new(1, 0)
	uiCorner2.Parent = frame
	local frame2 = Instance.new("Frame")
	frame2.Name = "Main"
	frame2.BackgroundColor3 = dark.MainBg
	frame2.BackgroundTransparency = dark.MainBgTrans
	frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
	frame2.Size = UDim2.new(0, 480, 0, 245)
	frame2.AnchorPoint = Vector2.new(0.5, 0.5)
	frame2.ClipsDescendants = true
	frame2.ZIndex = 1
	frame2.Parent = screenGui
	local uiGradient2 = Instance.new("UIGradient", frame2)
	uiGradient2.Color = dark.Wave
	local uiCorner3 = Instance.new("UICorner")
	uiCorner3.CornerRadius = UDim.new(0, 10)
	uiCorner3.Parent = frame2
	local uiStroke2 = Instance.new("UIStroke")
	uiStroke2.Thickness = 2
	uiStroke2.Color = dark.MainStroke
	uiStroke2.Parent = frame2
	local uiGradient3 = Instance.new("UIGradient")
	uiGradient3.Color = dark.LoopSeq
	uiGradient3.Parent = uiStroke2
	table.insert(tbl14.RotatingGradients, uiGradient3)
	local frame3 = Instance.new("Frame")
	frame3.Name = "TopBar"
	frame3.Size = UDim2.new(1, -28, 0, 34)
	frame3.Position = UDim2.new(0, 14, 0, 12)
	frame3.BackgroundColor3 = dark.ContainerBg
	frame3.BackgroundTransparency = dark.ContainerTrans
	frame3.BorderSizePixel = 0
	frame3.Parent = frame2
	local uiCorner4 = Instance.new("UICorner")
	uiCorner4.CornerRadius = UDim.new(0, 8)
	uiCorner4.Parent = frame3
	local uiStroke3 = Instance.new("UIStroke")
	uiStroke3.Thickness = 1.2
	uiStroke3.Color = dark.RowStroke
	uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStroke3.Parent = frame3
	table.insert(tbl14.RowStrokes, uiStroke3)
	local uiGradient4 = Instance.new("UIGradient", uiStroke3)
	uiGradient4.Color = dark.RowStrokeGrad
	table.insert(tbl14.RowStrokeGradients, uiGradient4)
	table.insert(tbl14.AnimatedGradients, uiGradient4)
	local frame4 = Instance.new("Frame")
	frame4.Size = UDim2.fromOffset(5, 16)
	frame4.Position = UDim2.fromOffset(10, 9)
	frame4.BackgroundColor3 = dark.ToggleActive
	frame4.BorderSizePixel = 0
	frame4.Parent = frame3
	local uiCorner5 = Instance.new("UICorner")
	uiCorner5.CornerRadius = UDim.new(1, 0)
	uiCorner5.Parent = frame4
	local textLabel2 = Instance.new("TextLabel")
	textLabel2.Text = "i miss her HUB"
	textLabel2.Font = Enum.Font.GothamBold
	textLabel2.TextSize = 13
	textLabel2.BackgroundTransparency = 1
	textLabel2.Position = UDim2.fromOffset(22, 7)
	textLabel2.Size = UDim2.fromOffset(80, 20)
	textLabel2.TextXAlignment = Enum.TextXAlignment.Left
	textLabel2.Parent = frame3
	fn6(textLabel2)
	local textLabel3 = Instance.new("TextLabel")
	textLabel3.Text = "|  Kaitun Dungeon [Premium]"
	textLabel3.Font = Enum.Font.Gotham
	textLabel3.TextSize = 11
	textLabel3.TextColor3 = dark.DescTextColor
	textLabel3.BackgroundTransparency = 1
	textLabel3.Position = UDim2.fromOffset(102, 7)
	textLabel3.Size = UDim2.fromOffset(150, 20)
	textLabel3.TextXAlignment = Enum.TextXAlignment.Left
	textLabel3.Parent = frame3
	local textLabel4 = Instance.new("TextLabel")
	textLabel4.Name = "RoleBadge"
	textLabel4.Text = "SOLO"
	textLabel4.Font = Enum.Font.GothamBold
	textLabel4.TextSize = 10
	textLabel4.BackgroundTransparency = 1
	textLabel4.Size = UDim2.fromOffset(55, 20)
	textLabel4.Position = UDim2.new(1, -65, 0, 7)
	textLabel4.BorderSizePixel = 0
	textLabel4.Parent = frame3
	fn6(textLabel4)

	local function createFrame(arg18_1, arg18_2, arg18_3)
		local v4 = arg18_1
		local v5 = arg18_2
		local v6 = arg18_3
		local frame5 = Instance.new("Frame")
		frame5.Name = v4
		frame5.Position = v5
		frame5.Size = v6
		frame5.BackgroundColor3 = dark.ContainerBg
		frame5.BackgroundTransparency = dark.ContainerTrans
		frame5.BorderSizePixel = 0
		frame5.Parent = frame2
		local uiCorner6 = Instance.new("UICorner")
		uiCorner6.CornerRadius = UDim.new(0, 8)
		uiCorner6.Parent = frame5
		local uiStroke4 = Instance.new("UIStroke")
		uiStroke4.Thickness = 1.2
		uiStroke4.Color = dark.RowStroke
		uiStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		uiStroke4.Parent = frame5
		table.insert(tbl14.RowStrokes, uiStroke4)
		local uiGradient5 = Instance.new("UIGradient", uiStroke4)
		uiGradient5.Color = dark.RowStrokeGrad
		table.insert(tbl14.RowStrokeGradients, uiGradient5)
		table.insert(tbl14.AnimatedGradients, uiGradient5)
		return frame5
	end

	local udim2 = UDim2.new
	local CardFarm = createFrame("CardFarm", UDim2.new(0, 14, 0, 58), udim2(0, 220, 0, 76))
	local udim22 = UDim2.new
	local CardMob = createFrame("CardMob", UDim2.new(1, -234, 0, 58), udim22(0, 220, 0, 76))
	local udim23 = UDim2.new
	local CardSync = createFrame("CardSync", UDim2.new(0, 14, 0, 142), udim23(0, 220, 0, 76))
	local udim24 = UDim2.new
	local CardConfig = createFrame("CardConfig", UDim2.new(1, -234, 0, 142), udim24(0, 220, 0, 76))

	local function fn7(arg19_1, arg19_2, arg19_3, arg19_4)
		local v4 = arg19_1
		local v5 = arg19_2
		local v6 = arg19_3
		local v7 = arg19_4
		local textLabel5 = Instance.new("TextLabel")
		textLabel5.Text = v5
		textLabel5.Font = Enum.Font.GothamBold
		textLabel5.TextSize = 10
		textLabel5.BackgroundTransparency = 1
		textLabel5.Position = UDim2.fromOffset(8, 6)
		textLabel5.Size = UDim2.new(1, -16, 0, 14)
		textLabel5.TextXAlignment = Enum.TextXAlignment.Left
		textLabel5.Parent = v4
		fn6(textLabel5)
		local textLabel6 = Instance.new("TextLabel")
		textLabel6.Name = "Line1"
		textLabel6.Text = v6
		textLabel6.Font = Enum.Font.GothamBold
		textLabel6.TextSize = 12
		textLabel6.BackgroundTransparency = 1
		textLabel6.Position = UDim2.fromOffset(8, 24)
		textLabel6.Size = UDim2.new(1, -16, 0, 20)
		textLabel6.TextXAlignment = Enum.TextXAlignment.Left
		textLabel6.TextTruncate = Enum.TextTruncate.AtEnd
		textLabel6.Parent = v4
		fn6(textLabel6)
		local textLabel7 = Instance.new("TextLabel")
		textLabel7.Name = "Line2"
		textLabel7.Text = v7
		textLabel7.Font = Enum.Font.GothamBold
		textLabel7.TextSize = 10
		textLabel7.TextColor3 = dark.DescTextColor
		textLabel7.BackgroundTransparency = 1
		textLabel7.Position = UDim2.fromOffset(8, 46)
		textLabel7.Size = UDim2.new(1, -16, 0, 18)
		textLabel7.TextXAlignment = Enum.TextXAlignment.Left
		textLabel7.TextTruncate = Enum.TextTruncate.AtEnd
		textLabel7.Parent = v4
		return textLabel6, textLabel7
	end

	local dungeonProgress, v4 = fn7(CardFarm, "DUNGEON PROGRESS", "Floor 0 [Challenge]", "Status: Initializing...")
	local targetMob, v5 = fn7(CardMob, "TARGET MOB", "Target: N/A", "Mobs Alive: 0 | Range: 320")
	local v6, v7 = fn7(CardSync, "MULTI-ACC SYNC", "Backend: Connecting...", "Role: Solo | Team: 1 acc")
	local v8, v9 = fn7(CardConfig, "CONFIG & PERFORMANCE", "Weapon: Sword | Mode: single", "FPS: 60 | Ping: 0ms")
	local frame5 = Instance.new("Frame")
	frame5.Name = "Footer"
	frame5.Size = UDim2.new(1, -28, 0, 16)
	frame5.Position = UDim2.new(0, 14, 1, -19)
	frame5.BackgroundTransparency = 1
	frame5.Parent = frame2
	local textLabel5 = Instance.new("TextLabel")
	textLabel5.Text = "Account: " .. localPlayer.Name
	textLabel5.Font = Enum.Font.GothamBold
	textLabel5.TextSize = 10
	textLabel5.TextColor3 = dark.DescTextColor
	textLabel5.BackgroundTransparency = 1
	textLabel5.Size = UDim2.new(0.6, 0, 1, 0)
	textLabel5.TextXAlignment = Enum.TextXAlignment.Left
	textLabel5.Parent = frame5
	local textLabel6 = Instance.new("TextLabel")
	textLabel6.Text = "tomo the skidder"
	textLabel6.Font = Enum.Font.GothamBold
	textLabel6.TextSize = 10
	textLabel6.BackgroundTransparency = 1
	textLabel6.Size = UDim2.new(0.4, 0, 1, 0)
	textLabel6.Position = UDim2.new(0.6, 0, 0, 0)
	textLabel6.TextXAlignment = Enum.TextXAlignment.Right
	textLabel6.Parent = frame5
	fn6(textLabel6)
	tbl5.RoleBadge = textLabel4
	tbl5.FloorLabel = dungeonProgress
	tbl5.FarmLabel = v4
	tbl5.MobLabel = targetMob
	tbl5.MobDetailLabel = v5
	tbl5.SyncLabel = v6
	tbl5.TeamDetailLabel = v7
	tbl5.ConfigLabel = v8
	tbl5.PerfLabel = v9
	_G.StatusItemLabel = dungeonProgress
	_G.StatusFarmLabel = v4
	_G.StatusMobLabel = targetMob
	local udim25 = UDim2.new(0.5, 0, 0.5, 0)
	local flag = false

	local function fn8()
		if not flag then
			flag = true
			udim25 = frame2.Position
			tweenService:Create(frame2, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0, 20, 0, 20) }):Play()
			tweenService:Create(imageLabel, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0, 20, 0, 20) }):Play()

			task.delay(0.4, function()
				if flag then
					frame2.Visible = false
					imageLabel.Visible = false
					textButton.Visible = true
					textButton.Size = UDim2.new(0, 0, 0, 32)
					tweenService:Create(textButton, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 150, 0, 32) }):Play()
				end
			end)

			return
		end
	end

	textButton.MouseButton1Click:Connect(function()
		if flag then
			flag = false
			local tween2 = tweenService:Create(textButton, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), { Size = UDim2.new(0, 0, 0, 32) })
			tween2:Play()
			tween2.Completed:Wait()
			textButton.Visible = false
			frame2.Position = UDim2.new(0, 20, 0, 20)
			frame2.Size = UDim2.new(0, 0, 0, 0)
			frame2.Visible = true
			imageLabel.Position = UDim2.new(0, 20, 0, 20)
			imageLabel.Size = UDim2.new(0, 0, 0, 0)
			imageLabel.Visible = true
			tweenService:Create(frame2, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 480, 0, 245), Position = udim25 }):Play()
			tweenService:Create(imageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.new(0, 568, 0, 315), Position = udim25 }):Play()
			return
		end
	end)

	local flag2 = false
	local flag3 = false

	frame3.InputBegan:Connect(function(arg23_1)
		local v10 = arg23_1

		if v10.UserInputType == Enum.UserInputType.MouseButton1 or v10.UserInputType == Enum.UserInputType.Touch then
			flag2 = true
			flag3 = false
			position2 = v10.Position
			position3 = frame2.Position
		end
	end)

	userInputService.InputChanged:Connect(function(arg24_1)
		local v10 = arg24_1
		local flag4 = flag2

		if flag2 then
			flag4 = v10.UserInputType == Enum.UserInputType.MouseMovement or v10.UserInputType == Enum.UserInputType.Touch
		end

		if flag4 then
			local n2 = v10.Position - position2

			if n2.Magnitude > 5 then
				flag3 = true
			end

			local udim26 = UDim2.new(position3.X.Scale, position3.X.Offset + n2.X, position3.Y.Scale, position3.Y.Offset + n2.Y)
			frame2.Position = udim26
			imageLabel.Position = udim26
		end
	end)

	userInputService.InputEnded:Connect(function(arg25_1)
		local v10 = arg25_1

		if not (not (v10.UserInputType == Enum.UserInputType.MouseButton1 or v10.UserInputType == Enum.UserInputType.Touch) or not flag2) then
			flag2 = false

			if not flag3 and not flag then
				fn8()
			end
		end
	end)

	local rotation = 0

	runService.RenderStepped:Connect(function()
		if not screenGui.Parent or not tbl.Running then
			if v3 then
				v3:Disconnect()
			end

			return
		end

		rotation = (rotation + 1.5) % 360
		local v10, v11, v12 = ipairs(tbl14.RotatingGradients)
		local v13, v14, v15 = __i_miss_her_forgprep(v10, v11, v12)

		while true do
			local v16 = table.pack(v13(v14, v15))
			v15 = v16[1]

			if not (v15 ~= nil) then
				break
			else
				local v17 = v16[2]

				if v17 and v17.Parent then
					v17.Rotation = rotation
				end
			end
		end

		local vector2 = Vector2.new(math.sin(tick() * 2) * 0.4, 0)
		local v16, v17, v18 = ipairs(tbl14.AnimatedGradients)
		local v19, v20, v21 = __i_miss_her_forgprep(v16, v17, v18)

		while true do
			local v22 = table.pack(v19(v20, v21))
			v21 = v22[1]

			if not (v21 ~= nil) then
				break
			else
				local v23 = v22[2]

				if v23 and v23.Parent then
					v23.Offset = vector2
				end
			end
		end

		if uiGradient2 and uiGradient2.Parent then
			uiGradient2.Offset = Vector2.new(math.sin(tick() * 1.5) * 0.3, 0)
		end
	end)

	task.spawn(function()
		local now = tick()
		local n2 = 0
		local n3 = 60

		runService.RenderStepped:Connect(function()
			n2 += 1
			local now2 = tick()

			if now2 - now >= 1 then
				n3 = n2
				n2 = 0
				now = now2
			end
		end)

		while tbl.Running and screenGui.Parent do
			local n4 = 0

			pcall(function()
				n4 = math.floor(tonumber(stats.Network.ServerStatsItem["Data Ping"]:GetValueString():match("%d+")) or 0)
			end)

			if tbl5.RoleBadge then
				tbl5.RoleBadge.Text = string.upper(tostring(tbl.Role or "SOLO"))
			end

			if tbl5.FloorLabel then
				tbl5.FloorLabel.Text = string.format("Floor %d%s [%s]", tbl.CurrentRoom or 0, tbl.IsBossRoom and " [BOSS]" or "", tbl.Difficulty or "Challenge")
			end

			if tbl5.MobDetailLabel then
				local currentTargetMobName = tbl.CurrentTargetMobName

				if not (currentTargetMobName and currentTargetMobName ~= "") then
					tbl5.MobDetailLabel.Text = string.format("Alive Mobs: %d", tbl.AliveMobsCount or 0)
				else
					tbl5.MobDetailLabel.Text = string.format("%s | Alive: %d", currentTargetMobName, tbl.AliveMobsCount or 0)
				end
			end

			if tbl5.TeamDetailLabel then
				local n5 = 0

				if type(tbl.SyncedAccounts) == "table" then
					local v10, v11, v12 = pairs(tbl.SyncedAccounts)
					local v13, v14, v15 = __i_miss_her_forgprep(v10, v11, v12)

					while true do
						local v16 = table.pack(v13(v14, v15))
						v15 = v16[1]

						if not (v15 ~= nil) then
							break
						else
							local v17 = v16[2]
							local flag4 = type(v17) == "table"
							local flag5 = flag4

							if flag4 then
								flag5 = os.time() - (tonumber(v17.LastTime) or 0) <= 45
							end

							if flag5 then
								n5 += 1
							end
						end
					end
				end

				tbl5.TeamDetailLabel.Text = string.format("Active: %d accs | Lead: %s", math.max(1, n5), tbl.LeaderName ~= "" and tbl.LeaderName or "None")
			end

			if tbl5.ConfigLabel then
				tbl5.ConfigLabel.Text = string.format("Wep: %s | Mode: %s", tostring(tbl.ToolTip or "Sword"), tostring(tbl.ModeJoin or "team"))
			end

			if tbl5.PerfLabel then
				tbl5.PerfLabel.Text = string.format("FPS: %d | Ping: %dms", n3, n4)
			end

			task.wait(0.3)
		end
	end)
end

tbl5.SetFarmStatus = function(arg30_1)
	local status = tostring(arg30_1 or "N/A")

	if tbl.FarmStatus ~= status then
		tbl.FarmStatus = status

		if tbl5.FarmLabel then
			tbl5.FarmLabel.Text = "Status: " .. status
		end
	end
end

tbl5.SetMobStatus = function(arg31_1)
	local target = tostring(arg31_1 or "N/A")

	if tbl.MobStatus ~= target then
		tbl.MobStatus = target

		if tbl5.MobLabel then
			tbl5.MobLabel.Text = "Target: " .. target
		end
	end
end

tbl5.SetSyncStatus = function(arg32_1)
	local v3 = arg32_1

	if tbl5.SyncLabel then
		tbl5.SyncLabel.Text = tostring(v3 or "")
	end
end

_G.SetFarmStatus = tbl5.SetFarmStatus
_G.SetMobStatus = tbl5.SetMobStatus
tbl5.Init()
local tbl6 = {}
local request_ = syn and syn.request
local request_2 = request_

if not request_ then
	request_2 = http and http.request
end

local v3 = request_2 or http_request
local request_3 = v3

if not v3 then
	request_3 = fluxus and fluxus.request
end

local v4 = request_3 or request

local function fn6()
	if typeof(isfolder) == "function" and typeof(makefolder) == "function" then
		pcall(function()
			if not isfolder(str) then
				makefolder(str)
			end
		end)
	end
end

tbl6.BuildPayload = function()
	local character = localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local position2 = humanoidRootPart and humanoidRootPart.Position or Vector3.zero
	local currentTargetMobPos = tbl.CurrentTargetMobPos
	local n2 = 0

	pcall(function()
		n2 = math.floor(tonumber(stats.Network.ServerStatsItem["Data Ping"]:GetValueString():match("%d+")) or 0)
	end)

	return {
		Name = localPlayer.Name,
		DisplayName = localPlayer.DisplayName,
		UserId = localPlayer.UserId,
		Role = tbl.Role,
		Leader = tbl.LeaderName,
		Weapon = tbl.ToolTip,
		ModeJoin = tbl.ModeJoin,
		Difficulty = tbl.Difficulty,
		PlaceId = game.PlaceId,
		JobId = game.JobId,
		job_id = game.JobId,
		Location = tbl.Location,
		Room = tbl.CurrentRoom,
		MaxSpawnedRoom = tbl.MaxSpawnedRoom,
		IsBossRoom = tbl.IsBossRoom,
		PadName = tbl.FoundPadName or "",
		TargetMobId = tbl.CurrentTargetMobId or "",
		TargetMobName = tbl.CurrentTargetMobName or "",
		TargetMobPos = currentTargetMobPos and { X = math.floor(currentTargetMobPos.X), Y = math.floor(currentTargetMobPos.Y), Z = math.floor(currentTargetMobPos.Z) } or nil,
		Position = { X = math.floor(position2.X), Y = math.floor(position2.Y), Z = math.floor(position2.Z) },
		AliveMobs = tbl.AliveMobsCount,
		Health = humanoid and math.floor(humanoid.Health) or 0,
		MaxHealth = humanoid and math.floor(humanoid.MaxHealth) or 0,
		PlayerCount = #players:GetPlayers(),
		FarmStatus = tbl.FarmStatus,
		MobStatus = tbl.MobStatus,
		Ping = n2,
		LastTime = os.time(),
	}
end

tbl6.ReadWorkspaceFallback = function()
	if typeof(isfile) ~= "function" or typeof(readfile) ~= "function" then
		return {}
	end

	local ok, result = pcall(function()
		if not isfile(str2) then
			return nil
		end
		return readfile(str2)
	end)

	if ok and result and result ~= "" then
		local ok2, result2 = pcall(function()
			return httpService:JSONDecode(result)
		end)

		if ok2 and type(result2) == "table" then
			return result2
		end
	end

	return {}
end

tbl6.WriteWorkspaceFallback = function(arg40_1, arg40_2)
	local v5 = arg40_1
	local v6 = arg40_2
	if typeof(writefile) ~= "function" then
		return {}
	end
	fn6()
	local now = os.time()
	local v7 = tbl6.ReadWorkspaceFallback()

	if type(v6) == "table" then
		local v8, v9, v10 = pairs(v6)
		local v11, v12, v13 = __i_miss_her_forgprep(v8, v9, v10)

		while true do
			local v14 = table.pack(v11(v12, v13))
			v13 = v14[1]

			if not (v13 ~= nil) then
				break
			else
				local v15 = v14[1]
				local v16 = v14[2]

				if type(v16) == "table" then
					v7[v15] = v16
				end
			end
		end
	end

	v7[localPlayer.Name] = v5
	local tbl7 = {}
	local v8, v9, v10 = pairs(v7)
	local v11, v12, v13 = __i_miss_her_forgprep(v8, v9, v10)

	while true do
		local v14 = table.pack(v11(v12, v13))
		v13 = v14[1]

		if not (v13 ~= nil) then
			break
		else
			local v15 = v14[1]
			local v16 = v14[2]

			if type(v16) == "table" then
				if now - (tonumber(v16.LastTime) or 0) <= 300 then
					tbl7[v15] = v16
				end
			end
		end
	end

	pcall(function()
		writefile(str2, httpService:JSONEncode(tbl7))
	end)

	return tbl7
end

local n2 = localPlayer.UserId % 11 * 0.09

local function fn7()
	return string.format("%s|%d|%s|%s|%s|%s", tostring(tbl.Location or ""), tonumber(tbl.CurrentRoom) or 0, tostring(tbl.FoundPadName or ""), tostring(game.JobId or ""), tostring(tbl.Role or ""), tostring(tbl.ModeJoin or ""))
end

local function fn8()
	local v5 = fn4()
	local n3 = 0
	local v6, v7, v8 = pairs(v5)
	local v9, v10, v11 = __i_miss_her_forgprep(v6, v7, v8)

	while true do
		local v12 = table.pack(v9(v10, v11))
		v11 = v12[1]

		if not (v11 ~= nil) then
			break
		else
			n3 += 1
		end
	end

	if n3 <= 1 then
		return true, 1, 1
	end
	local n4 = 0
	local v12, v13, v14 = ipairs(players:GetPlayers())
	local v15, v16, v17 = __i_miss_her_forgprep(v12, v13, v14)

	while true do
		local v18 = table.pack(v15(v16, v17))
		v17 = v18[1]

		if not (v17 ~= nil) then
			break
		elseif v5[string.lower((v18[2]).Name)] then
			n4 += 1
		end
	end

	return n4 >= n3, n4, n3
end

local function fn9()
	if tbl.ModeJoin == "single" or tbl.ModeJoin == "solo" or tbl.Role == "Solo" then
		return 12 + n2
	end
	local v5, v6, v7 = fn8()
	local n3 = math.min(5, math.max(0, (tbl.ActiveTeamCount or v7) - 2) * 0.45)
	if tbl.Location == "NormalSea" then
		return 2.2 + n2
	end

	if not (tbl.Location == "DungeonHub") then
		if not (tbl.Location == "InDungeon") then
			return 5 + n2
		end

		if tick() - (tbl.EnterRoomTime or 0) <= 3 then
			return 2 + n2
		end

		if not (tbl.IsBossRoom or tbl.FindingNextFloor) then
			return 6.2 + n3 + n2
		end
		return 7.5 + n3 + n2
	end

	if v5 then
		if not (not tbl.FoundPadName or tbl.FoundPadName == "") then
			return 5.2 + n3 * 0.5 + n2
		end
		return 2.4 + n2
	end

	return (tbl.Role == "Leader" and 1.6 or 2.2) + n2
end

tbl6.PushAndPull = function(arg45_1)
	local v5 = arg45_1

	if not tbl.SyncInFlight then
		tbl.SyncInFlight = true

		local ok, result = pcall(function()
			local v6 = nil
			fn3()
			local v7 = tbl6.BuildPayload()
			local v8 = fn7()
			local flag = v8 ~= tbl.LastSyncFingerprint
			local now = tick()
			local v9 = fn9()

			if not v5 and not flag and now - tbl.LastSyncTime < v9 then
				local v10 = tbl6.WriteWorkspaceFallback(v7, tbl.SyncedAccounts)

				if type(v10) == "table" and next(v10) ~= nil then
					tbl.SyncedAccounts = v10
				end

				return
			end

			local json = httpService:JSONEncode(v7)
			local str5 = tostring(os.time())
			local groupKey = tbl.GroupKey
			local v10 = tbl4.sha256(str5 .. groupKey .. localPlayer.Name .. str4)
			local flag2 = false

			if v4 then
				local ok, result = pcall(function()
					return v4({
						Url = str3,
						Method = "POST",
						Headers = {
							["Content-Type"] = "application/json",
							["x-group"] = groupKey,
							["x-timestamp"] = str5,
							["x-signature"] = v10,
						},
						Body = json,
					})
				end)

				if ok and type(result) == "table" and result.StatusCode == 200 and result.Body then
					local ok2, result2 = pcall(function()
						return httpService:JSONDecode(result.Body)
					end)

					if ok2 and type(result2) == "table" then
						flag2 = true
						v6 = result2
					end
				end
			end

			if not (flag2 and v6) then
				tbl.BackendOnline = false
				tbl.SyncBackoff = math.min((tbl.SyncBackoff or 3) + 1.5, 12) + n2
				local v11 = tbl6.WriteWorkspaceFallback(v7, nil)
				tbl.SyncedAccounts = v11
				local n3 = 0
				local v12, v13, v14 = pairs(v11)
				local v15, v16, v17 = __i_miss_her_forgprep(v12, v13, v14)

				while true do
					local v18 = table.pack(v15(v16, v17))
					v17 = v18[1]

					if not (v17 ~= nil) then
						break
					else
						local v19 = v18[2]
						local flag3 = type(v19) == "table"
						local flag4 = flag3

						if flag3 then
							flag4 = os.time() - (tonumber(v19.LastTime) or 0) <= 90
						end

						if flag4 then
							n3 += 1
						end
					end
				end

				tbl.ActiveTeamCount = math.max(1, n3)
				tbl5.SetSyncStatus(string.format("Sync: Workspace Fallback (%d acc | Room %d)", tbl.ActiveTeamCount, tbl.CurrentRoom))
			else
				tbl.BackendOnline = true
				tbl.LastSyncFingerprint = v8
				tbl.SyncedAccounts = tbl6.WriteWorkspaceFallback(v7, v6) or v6
				local n3 = 0
				local v11, v12, v13 = pairs(tbl.SyncedAccounts)
				local v14, v15, v16 = __i_miss_her_forgprep(v11, v12, v13)

				while true do
					local v17 = table.pack(v14(v15, v16))
					v16 = v17[1]

					if not (v16 ~= nil) then
						break
					else
						local v18 = v17[2]
						local flag3 = type(v18) == "table"
						local flag4 = flag3

						if flag3 then
							flag4 = os.time() - (tonumber(v18.LastTime) or 0) <= 90
						end

						if flag4 then
							n3 += 1
						end
					end
				end

				tbl.ActiveTeamCount = math.max(1, n3)
				tbl.SyncBackoff = fn9()
				tbl5.SetSyncStatus(string.format("Sync: Backend OK (%d acc | Room %d)", tbl.ActiveTeamCount, tbl.CurrentRoom))
			end

			tbl.LastSyncTime = tick()
		end)

		tbl.SyncInFlight = false
		return
	end
end

tbl6.TriggerUrgentSync = function()
	local now = tick()
	if tbl.SyncInFlight then
		return
	end

	if now - tbl.LastUrgentSync >= 1.6 then
		tbl.LastUrgentSync = now

		task.spawn(function()
			tbl6.PushAndPull(true)
		end)
	end
end

tbl6.GetLeaderServerInfo = function()
	local leaderName = tbl.LeaderName
	if leaderName == "" then
		return nil
	end
	local now = os.time()
	local v5, v6, v7 = pairs(tbl.SyncedAccounts)
	local v8, v9, v10 = __i_miss_her_forgprep(v5, v6, v7)
	local v11, str5, n3

	while true do
		local v12 = table.pack(v8(v9, v10))
		v10 = v12[1]

		if not (v10 ~= nil) then
			return nil
		else
			local v13 = v12[1]
			v11 = v12[2]
			if not (type(v11) == "table") then
				continue
			end
			local v14 = string.lower(tostring(v11.Name or v13))
			local v15 = string.lower(tostring(v11.DisplayName or ""))
			local n4 = now - (tonumber(v11.LastTime) or 0)
			if not ((v14 == leaderName or v15 == leaderName or v11.Role == "Leader") and n4 <= 120) then
				continue
			end
			str5 = tostring(v11.JobId or v11.job_id or "")
			n3 = tonumber(v11.PlaceId) or 0
			if not (str5 ~= "") then
				continue
			end
			break
		end
	end

	return {
		JobId = str5,
		PlaceId = n3,
		Location = tostring(v11.Location or ""),
		PadName = tostring(v11.PadName or ""),
		Room = tonumber(v11.Room) or 0,
		PlayerCount = tonumber(v11.PlayerCount) or 1,
	}
end

tbl6.GetActiveRoomTeammates = function()
	local tbl7 = {}
	local tbl8 = {}
	local now = os.time()
	local jobId = game.JobId
	local currentRoom = tbl.CurrentRoom
	local v5 = fn4()
	local flag = next(v5) ~= nil
	local v6, v7, v8 = pairs(tbl.SyncedAccounts)
	local v9, v10, v11 = __i_miss_her_forgprep(v6, v7, v8)

	while true do
		local v12 = table.pack(v9(v10, v11))
		v11 = v12[1]

		if not (v11 ~= nil) then
			break
		else
			local v13 = v12[1]
			local v14 = v12[2]

			if type(v14) == "table" then
				local str5 = tostring(v14.Name or v13)
				local v15 = string.lower(str5)
				local n3 = now - (tonumber(v14.LastTime) or 0)
				local flag2 = tostring(v14.JobId or v14.job_id or "") == jobId
				local flag3 = tonumber(v14.Room) == currentRoom or currentRoom == 0

				if n3 <= 60 and flag2 and flag3 and not tbl8[v15] then
					if not flag or v5[v15] or v15 == string.lower(localPlayer.Name) then
						tbl8[v15] = true

						table.insert(tbl7, {
							Name = str5,
							LowerName = v15,
							TargetMobId = tostring(v14.TargetMobId or ""),
							TargetMobPos = v14.TargetMobPos,
						})
					end
				end
			end
		end
	end

	local v12 = string.lower(localPlayer.Name)

	if not tbl8[v12] then
		tbl8[v12] = true

		table.insert(tbl7, {
			Name = localPlayer.Name,
			LowerName = v12,
			TargetMobId = tbl.CurrentTargetMobId or "",
			TargetMobPos = tbl.CurrentTargetMobPos and {
				X = tbl.CurrentTargetMobPos.X,
				Y = tbl.CurrentTargetMobPos.Y,
				Z = tbl.CurrentTargetMobPos.Z,
			} or nil,
		})
	end

	local v13, v14, v15 = ipairs(players:GetPlayers())
	local v16, v17, v18 = __i_miss_her_forgprep(v13, v14, v15)

	while true do
		local v19 = table.pack(v16(v17, v18))
		v18 = v19[1]

		if not (v18 ~= nil) then
			break
		else
			local v20 = v19[2]
			local v21 = string.lower(v20.Name)
			local flag2 = not tbl8[v21]
			local flag3 = flag2

			if flag2 then
				flag3 = not flag or v5[v21]
			end

			if flag3 then
				tbl8[v21] = true
				table.insert(tbl7, { Name = v20.Name, LowerName = v21, TargetMobId = "", TargetMobPos = nil })
			end
		end
	end

	table.sort(tbl7, function(arg53_1, arg53_2)
		return arg53_1.LowerName < arg53_2.LowerName
	end)

	local n3 = 1
	local v19, v20, v21 = ipairs(tbl7)
	local v22, v23, v24 = __i_miss_her_forgprep(v19, v20, v21)

	while true do
		local v25 = table.pack(v22(v23, v24))
		v24 = v25[1]

		if not (v24 ~= nil) then
			break
		else
			local v26 = v25[1]
			if (v25[2]).LowerName == v12 then
				n3 = v26
				break
			end
		end
	end

	return tbl7, n3
end

task.spawn(function()
	while tbl.Running do
		pcall(tbl6.PushAndPull, false)
		task.wait(0.5)
	end
end)

local tbl7 = {}
local linear = Enum.EasingStyle.Linear
local out = Enum.EasingDirection.Out
local vector = Vector3.zero

local function fn10(arg55_1)
	local v5 = arg55_1
	table.clear(tbl.CharacterParts)
	if not v5 then
		return
	end
	local v6, v7, v8 = ipairs(v5:GetDescendants())
	local v9, v10, v11 = __i_miss_her_forgprep(v6, v7, v8)

	while true do
		local v12 = table.pack(v9(v10, v11))
		v11 = v12[1]

		if not (v11 ~= nil) then
			break
		else
			local v13 = v12[2]

			if v13:IsA("BasePart") then
				table.insert(tbl.CharacterParts, v13)
			end
		end
	end
end

if localPlayer.Character then
	fn10(localPlayer.Character)
end

fn(localPlayer.CharacterAdded:Connect(function(arg56_1)
	local v5 = arg56_1
	task.wait(0.2)
	fn10(v5)
end))

fn(runService.Stepped:Connect(function()
	if not localPlayer.Character then
		return
	end
	local n3 = #tbl.CharacterParts
	local n4 = 1
	local n5 = 1

	while if n4 > 0 then n5 <= n3 else n5 >= n3 do
		local v5 = tbl.CharacterParts[n5]

		if v5 and v5.Parent and v5.CanCollide then
			v5.CanCollide = false
		end

		n5 += n4
	end
end))

local n3 = 0
local n4 = 0

fn(runService.Heartbeat:Connect(function()
	if tbl.Location ~= "InDungeon" and tbl.Location ~= "DungeonHub" then
		return
	end
	local character = localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")

	if humanoidRootPart and humanoid and humanoid.Health > 0 then
		if not (tbl.Location == "DungeonHub" and tbl.OnHubPad) then
			humanoidRootPart.Velocity = vector
			humanoidRootPart.RotVelocity = vector

			if tbl.SupportsAssemblyVelocity then
				humanoidRootPart.AssemblyLinearVelocity = vector
				humanoidRootPart.AssemblyAngularVelocity = vector
			end
		else
			n3 = (n3 + 1) % 2
			local vector2 = Vector3.new(0, n3 == 0 and 0.08 or -0.08, 0)
			humanoidRootPart.Velocity = vector2
			humanoidRootPart.RotVelocity = vector

			if tbl.SupportsAssemblyVelocity then
				humanoidRootPart.AssemblyLinearVelocity = vector2
				humanoidRootPart.AssemblyAngularVelocity = vector
			end
		end
	end
end))

tbl7.EnsureFlyVelocity = function()
	local character = localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then
		return
	end

	if not humanoidRootPart:FindFirstChild("i_miss_her_FlyVelocity") then
		local bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.Name = "i_miss_her_FlyVelocity"
		bodyVelocity.Velocity = vector
		bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bodyVelocity.Parent = humanoidRootPart
	end
end

tbl7.StopFly = function()
	if tween then
		pcall(function()
			tween:Cancel()
		end)

		tween = nil
	end

	local character = localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

	if humanoidRootPart then
		local meyyFlyVelocity = humanoidRootPart:FindFirstChild("i_miss_her_FlyVelocity")

		if meyyFlyVelocity then
			meyyFlyVelocity:Destroy()
		end
	end
end

tbl7.CreateSafePlatform = function(arg62_1)
	local v5 = arg62_1
	local meyySafePlatform = workspace_:FindFirstChild("i_miss_her_SafePlatform")

	if not meyySafePlatform then
		meyySafePlatform = Instance.new("Part")
		meyySafePlatform.Name = "i_miss_her_SafePlatform"
		meyySafePlatform.Size = Vector3.new(30, 1, 30)
		meyySafePlatform.Anchored = true
		meyySafePlatform.CanCollide = true
		meyySafePlatform.Transparency = 0.75
		meyySafePlatform.Color = Color3.fromRGB(110, 70, 240)
		meyySafePlatform.Parent = workspace_
	end

	meyySafePlatform.CFrame = CFrame.new(v5 - Vector3.new(0, 3.5, 0))
end

tbl7.WakeServerReplication = function(arg63_1, arg63_2)
	local v5 = arg63_1
	local v6 = arg63_2
	local character = localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
		return
	end
	tbl.OnHubPad = true
	local now = tick()
	if now - n4 < 0.18 then
		return
	end
	n4 = now
	local n5 = math.floor(now * 10) % 2 == 0 and 1 or -1
	local n6 = v6 + Vector3.new(0.03 * n5, 3.5, -0.03 * n5)
	tbl7.CreateSafePlatform(v6 + Vector3.new(0, 3.5, 0))

	if ((humanoidRootPart.Position - n6)).Magnitude <= 6 then
		if tween then
			pcall(function()
				tween:Cancel()
			end)

			tween = nil
		end

		local str5 = "CFrame"
		local cframe = CFrame.Angles
		humanoidRootPart[str5] = CFrame.new(n6) * cframe(0, math.rad(n5 * 0.4), 0)
	end

	pcall(function()
		if typeof(sethiddenproperty) == "function" then
			sethiddenproperty(localPlayer, "SimulationRadius", math.huge)
			sethiddenproperty(localPlayer, "MaxSimulationRadius", math.huge)
			sethiddenproperty(humanoidRootPart, "NetworkIsSleeping", false)
		end
	end)

	pcall(function()
		local meyyFlyVelocity = humanoidRootPart:FindFirstChild("i_miss_her_FlyVelocity")

		if meyyFlyVelocity then
			meyyFlyVelocity.Velocity = Vector3.new(0, 0.08 * n5, 0)
		end

		humanoid:ChangeState(Enum.HumanoidStateType.Running)
		humanoid:Move(Vector3.new(0.001 * n5, 0, 0), true)
	end)

	if v5 and typeof(firetouchinterest) == "function" then
		pcall(function()
			local v7, v8, v9 = ipairs(v5:GetDescendants())
			local v10, v11, v12 = __i_miss_her_forgprep(v7, v8, v9)

			while true do
				local v13 = table.pack(v10(v11, v12))
				v12 = v13[1]

				if not (v12 ~= nil) then
					break
				else
					local v14 = v13[2]

					if v14:IsA("BasePart") then
						firetouchinterest(humanoidRootPart, v14, 0)
						firetouchinterest(humanoidRootPart, v14, 1)
					end
				end
			end
		end)
	end
end

tbl7.FlyTo = function(arg68_1, arg68_2)
	local v5 = arg68_1
	local v6 = arg68_2
	local character = localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart or not v5 then
		return
	end
	tbl7.EnsureFlyVelocity()
	local position2 = v5.Position
	local magnitude = ((humanoidRootPart.Position - position2)).Magnitude
	local hubTweenSpeed = v6 or (tbl.Location == "DungeonHub" and tbl2.HubTweenSpeed or tbl2.TweenSpeed)

	if not (magnitude <= 2.5) then
		if tween then
			pcall(function()
				tween:Cancel()
			end)
		end

		tween = tweenService:Create(humanoidRootPart, TweenInfo.new(math.max(0.05, magnitude / hubTweenSpeed), linear, out), { CFrame = CFrame.new(position2) })
		tween:Play()
		return
	end

	if tween then
		pcall(function()
			tween:Cancel()
		end)

		tween = nil
	end

	humanoidRootPart.CFrame = CFrame.new(position2)
end

local n5 = 0
local n6 = 0
local tbl8 = {}

local function fn11()
	local now = tick()

	if not (now - n5 < 0.25) then
		n5 = now

		pcall(function()
			if settings then
				local str5 = "AllowSleep"
				settings().Physics[str5] = false
				local str6 = "PhysicsEnvironmentalThrottle"
				local disabled = Enum.EnviromentalPhysicsThrottle.Disabled
				settings().Physics[str6] = disabled
			end
		end)

		pcall(function()
			if not (typeof(sethiddenproperty) == "function") then
				localPlayer.SimulationRadius = math.huge
			else
				sethiddenproperty(localPlayer, "SimulationRadius", math.huge)
				sethiddenproperty(localPlayer, "MaxSimulationRadius", math.huge)
			end
		end)

		pcall(function()
			local character = localPlayer.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart and typeof(sethiddenproperty) == "function" then
				sethiddenproperty(humanoidRootPart, "NetworkIsSleeping", false)
			end
		end)

		return
	end
end

local tbl9

tbl9 = {
	EnsureNotGhost = function(arg75_1, arg75_2, arg75_3)
		local v5 = arg75_1
		local v6 = arg75_2
		local v7 = arg75_3
		if not v5 or not v5.Parent then
			return false
		end
		local humanoidRootPart = v6 or v5:FindFirstChild("HumanoidRootPart") or v5.PrimaryPart
		local humanoid = v7 or v5:FindFirstChildOfClass("Humanoid")
		if not humanoidRootPart or not humanoid or not humanoidRootPart.Parent or not humanoid.Parent then
			return false
		end
		local maxHealth = humanoid.MaxHealth > 0 and humanoid.MaxHealth or 100
		if humanoid.Health > 0 then
			v5:SetAttribute("i_miss_her_RealHP", humanoid.Health)
			return true
		end
		local n7 = tonumber(v5:GetAttribute("i_miss_her_KillPulseAt")) or 0
		local now = tick()
		if not (n7 > 0 and now - n7 >= 0.12) then
			return false
		end
		local health = tonumber(v5:GetAttribute("i_miss_her_RealHP")) or math.max(1, maxHealth * 0.05)

		if health <= 0 then
			health = math.max(1, maxHealth * 0.05)
		end

		pcall(function()
			humanoid.Health = health
			humanoid:ChangeState(Enum.HumanoidStateType.Running)
		end)

		return humanoid.Health > 0
	end,
	ClaimNetworkOwnership = function(arg77_1, arg77_2, arg77_3)
		local v5 = arg77_1
		local v6 = arg77_2
		if not v5 or not v5.Parent or not v6 or not v6.Parent then
			return false
		end
		fn11()
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

		pcall(function()
			if typeof(sethiddenproperty) == "function" then
				sethiddenproperty(v6, "NetworkIsSleeping", false)
			end
		end)

		if typeof(firetouchinterest) == "function" and humanoidRootPart then
			pcall(function()
				firetouchinterest(humanoidRootPart, v6, 0)
				firetouchinterest(humanoidRootPart, v6, 1)
			end)
		end

		if typeof(isnetworkowner) == "function" then
			local ok, result = pcall(isnetworkowner, v6)
			if ok then
				return result
			end
		end

		return humanoidRootPart ~= nil and ((v6.Position - humanoidRootPart.Position)).Magnitude <= 320
	end,
	ClaimNetworkAndExpandHitbox = function(arg80_1, arg80_2, arg80_3)
		return tbl9.ClaimNetworkOwnership(arg80_1, arg80_2, arg80_3)
	end,
}

local function fn12(arg81_1, arg81_2, arg81_3)
	local v5 = arg81_2
	local v6 = arg81_3
	local syncedAccounts = tbl.SyncedAccounts
	if type(syncedAccounts) ~= "table" then
		return false
	end
	local now = os.time()
	local v7 = string.lower(localPlayer.Name)
	local v8, v9, v10 = pairs(syncedAccounts)
	local v11, v12, v13 = __i_miss_her_forgprep(v8, v9, v10)

	while true do
		local v14 = table.pack(v11(v12, v13))
		v13 = v14[1]

		if not (v13 ~= nil) then
			local v15, v16, v17 = ipairs(players:GetPlayers())
			local v18, v19, v20 = __i_miss_her_forgprep(v15, v16, v17)

			while true do
				local v21 = table.pack(v18(v19, v20))
				v20 = v21[1]

				if not (v20 ~= nil) then
					return false
				else
					local v22 = v21[2]
					if not (v22 ~= localPlayer and v22.Character) then
						continue
					end
					local humanoidRootPart = v22.Character:FindFirstChild("HumanoidRootPart")
					if not (humanoidRootPart and ((humanoidRootPart.Position - v6)).Magnitude <= 50) then
						continue
					end
					break
				end
			end

			return true
		else
			local v15 = v14[1]
			local v16 = v14[2]
			if not (type(v16) == "table") then
				continue
			end
			local flag = string.lower(tostring(v16.Name or v15)) ~= v7
			local flag2 = flag

			if flag then
				flag2 = now - (tonumber(v16.LastTime) or 0) <= 20
			end

			if not flag2 then
				continue
			end
			local v17 = tostring
			local jobId = v16.JobId or v16.job_id or ""
			local jobId2 = game.JobId
			local flag3 = v17(jobId) == jobId2
			local flag4 = flag3

			if flag3 then
				local currentRoom = tbl.CurrentRoom
				flag4 = tonumber(v16.Room) == currentRoom
			end

			if not flag4 then
				continue
			end
			local flag5 = v5 ~= ""
			local flag6 = flag5

			if flag5 then
				flag6 = tostring(v16.TargetMobId or "") == v5
			end

			if flag6 then
				break
			end
			local targetMobPos = v16.TargetMobPos
			if not (type(targetMobPos) == "table" and targetMobPos.X and targetMobPos.Z) or not (((Vector3.new(targetMobPos.X, v6.Y, targetMobPos.Z) - v6)).Magnitude <= 45) then
				continue
			end
			return true
		end
	end

	return true
end

local function fn13(arg82_1, arg82_2, arg82_3)
	local v5 = arg82_1
	local v6 = arg82_2
	local v7 = arg82_3

	if not tbl8[v5] then
		tbl8[v5] = true

		task.spawn(function()
			local meyyBringBP = v6:FindFirstChild("i_miss_her_BringBP")

			if not meyyBringBP then
				meyyBringBP = Instance.new("BodyPosition")
				meyyBringBP.Name = "i_miss_her_BringBP"
				meyyBringBP.MaxForce = Vector3.new(1000000, 1000000, 1000000)
				meyyBringBP.P = 8500
				meyyBringBP.D = 600
				meyyBringBP.Position = v6.Position
				meyyBringBP.Parent = v6
			end

			local n7 = tick() + 22
			local n8 = 0

			while true do
				if tbl.Running and tbl.Location == "InDungeon" and not tbl.IsBossRoom and tick() < n7 then
					if not (not v5.Parent or not v6.Parent or not v7.Parent) and tbl9.EnsureNotGhost(v5, v6, v7) then
						local killAura = getgenv().Config and getgenv().Config["Kill Aura"]

						if killAura and killAura.Enabled == true then
							if v7.Health / (v7.MaxHealth > 0 and v7.MaxHealth or 100) <= (tonumber(killAura["LowHP%"]) or 25) / 100 then
								tbl9.KillAuraMob(v5, v6, v7)
							end
						end

						local character = localPlayer.Character
						local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
						local v8 = position

						if not (humanoidRootPart and v8) then
							n8 += 1
						elseif not (((v6.Position - v8)).Magnitude <= tbl2.BringRadius + 60) then
							n8 += 1
						else
							pcall(function()
								v6.CanCollide = true
								v7.WalkSpeed = 0
								v7.JumpPower = 0
							end)

							if tbl.SupportsAssemblyVelocity then
								v6.AssemblyLinearVelocity = Vector3.zero
								v6.AssemblyAngularVelocity = Vector3.zero
							end

							v6.Velocity = Vector3.zero
							v6.RotVelocity = Vector3.zero
							meyyBringBP.Position = v8
							n8 = 0
						end

						if not (n8 > 15) then
							task.wait(0.04)
							continue
						end
					end
				end

				break
			end

			pcall(function()
				if v6 and v6.Parent then
					v6.CanCollide = true
				end

				if meyyBringBP and meyyBringBP.Parent then
					meyyBringBP:Destroy()
				end
			end)

			tbl8[v5] = nil
		end)

		return
	end
end

local obj2 = setmetatable({}, { __mode = "k" })

tbl9.KillAuraMob = function(arg86_1, arg86_2, arg86_3)
	local v5 = arg86_1
	local v6 = arg86_2
	local v7 = arg86_3
	local killAura = getgenv().Config and getgenv().Config["Kill Aura"]
	if not killAura or killAura.Enabled ~= true then
		return false
	end

	if not v5 or not v5.Parent or tbl.Location ~= "InDungeon" or tbl.IsBossRoom then
		return false
	end

	if tbl2.BossLevels[tbl.CurrentRoom] or tbl2.IgnoredMobs[v5.Name] or v5.Name == "PropHitboxPlaceholder" or fn2(v5.Name) then
		return false
	end
	local humanoidRootPart = v6 or v5:FindFirstChild("HumanoidRootPart") or v5.PrimaryPart
	local humanoid = v7 or v5:FindFirstChildOfClass("Humanoid")
	if not humanoidRootPart or not humanoid then
		return false
	end

	if not tbl9.EnsureNotGhost(v5, humanoidRootPart, humanoid) then
		return false
	end
	local n7 = (tonumber(killAura["LowHP%"]) or 25) / 100
	local maxHealth = humanoid.MaxHealth > 0 and humanoid.MaxHealth or 100
	local health = humanoid.Health
	if health / maxHealth > n7 then
		return false
	end
	v5:SetAttribute("i_miss_her_RealHP", health)
	local v8 = tbl9.ClaimNetworkOwnership(v5, humanoidRootPart, humanoid)
	local now = tick()
	if obj2[v5] and now - obj2[v5] < 0.14 then
		return false
	end
	obj2[v5] = now
	if not v8 then
		return false
	end
	v5:SetAttribute("i_miss_her_KillPulseAt", now)
	local health2 = math.max(1, health)

	pcall(function()
		humanoidRootPart.CanCollide = true
		humanoid:TakeDamage(maxHealth * 10)
		humanoid:ChangeState(Enum.HumanoidStateType.Dead)
		humanoid.Health = 0
	end)

	task.delay(0.11, function()
		pcall(function()
			if v5 and v5.Parent and humanoidRootPart and humanoidRootPart.Parent and humanoid and humanoid.Parent then
				humanoidRootPart.CanCollide = true

				if humanoid.Health <= 0 then
					humanoid.Health = health2
					humanoid:ChangeState(Enum.HumanoidStateType.Running)
				end
			end
		end)
	end)

	return true
end

tbl9.GetMobId = function(arg90_1)
	local v5 = arg90_1
	if not v5 then
		return ""
	end
	local attribute2 = v5:GetAttribute("i_miss_her_StableId")
	if attribute2 and attribute2 ~= "" then
		return tostring(attribute2)
	end
	local attribute3 = v5:GetAttribute("NetworkedUID") or v5:GetAttribute("Id") or v5:GetAttribute("MOB_ID")

	if attribute3 then
		local str5 = tostring(v5.Name) .. "_" .. tostring(attribute3)

		pcall(function()
			v5:SetAttribute("i_miss_her_StableId", str5)
		end)

		return str5
	end

	local humanoidRootPart = v5:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart then
		return tostring(v5.Name)
	end
	local floor = math.floor
	local n7 = humanoidRootPart.Position.Z / 15
	local str5 = string.format("%s_%d_%d", v5.Name, math.floor(humanoidRootPart.Position.X / 15), floor(n7))

	pcall(function()
		v5:SetAttribute("i_miss_her_StableId", str5)
	end)

	return str5
end

tbl9.IsClaimedByOther = function(arg93_1)
	local v5 = arg93_1
	local humanoidRootPart = v5 and v5:FindFirstChild("HumanoidRootPart")
	if humanoidRootPart then
		local position2 = humanoidRootPart.Position
		return fn12(v5, tbl9.GetMobId(v5), position2)
	end
	return false
end

tbl9.BringAroundTarget = function(arg94_1)
	local v5 = arg94_1
	if tbl.IsBossRoom or not v5 then
		position = nil
		return
	end
	local humanoidRootPart = v5:FindFirstChild("HumanoidRootPart")
	local character = localPlayer.Character
	local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
	if not humanoidRootPart or not humanoidRootPart2 then
		return
	end
	position = humanoidRootPart.Position
	fn11()
	local now = tick()
	if now - n6 < 0.25 then
		return
	end
	n6 = now
	local killAura = getgenv().Config and getgenv().Config["Kill Aura"]
	local flag = killAura and killAura.Enabled == true
	local n7 = (tonumber(killAura and killAura["LowHP%"]) or 25) / 100
	local n8 = 0
	local v6, v7, v8 = pairs(tbl8)
	local v9, v10, v11 = __i_miss_her_forgprep(v6, v7, v8)

	while true do
		local v12 = table.pack(v9(v10, v11))
		v11 = v12[1]

		if not (v11 ~= nil) then
			break
		else
			local v13 = v12[1]
			local parent = v13 and v13.Parent
			local humanoidRootPart3 = parent

			if parent then
				humanoidRootPart3 = v13:FindFirstChild("HumanoidRootPart") or v13.PrimaryPart
			end

			local v14 = humanoidRootPart3
			local humanoid = v13 and v13.Parent and v13:FindFirstChildOfClass("Humanoid")

			if not (v14 and humanoid and tbl9.EnsureNotGhost(v13, v14, humanoid)) then
				tbl8[v13] = nil
			else
				if flag and humanoid.Health / (humanoid.MaxHealth > 0 and humanoid.MaxHealth or 100) <= n7 then
					tbl9.KillAuraMob(v13, v14, humanoid)
				end

				n8 += 1
			end
		end
	end

	if n8 >= tbl2.MaxBringCount then
		return
	end
	local enemies = workspace_:FindFirstChild("Enemies")
	if not enemies then
		return
	end
	local n9 = 0
	local v12, v13, v14 = ipairs(enemies:GetChildren())
	local v15, v16, v17 = __i_miss_her_forgprep(v12, v13, v14)
	local humanoidRootPart3, flag2

	while true do
		local v18 = table.pack(v15(v16, v17))
		v17 = v18[1]

		if not (v17 ~= nil) then
			break
		else
			local v19 = v18[2]

			if not (v19 ~= v5 and not tbl2.IgnoredBringMobs[v19.Name] and not fn2(v19.Name)) then
				continue
			else
				humanoidRootPart3 = v19:FindFirstChild("HumanoidRootPart") or v19.PrimaryPart
				local humanoid = v19:FindFirstChildOfClass("Humanoid")

				if not (humanoidRootPart3 and humanoid and tbl9.EnsureNotGhost(v19, humanoidRootPart3, humanoid) and not tbl8[v19]) then
					continue
				else
					if flag and humanoid.Health / (humanoid.MaxHealth > 0 and humanoid.MaxHealth or 100) <= n7 then
						tbl9.KillAuraMob(v19, humanoidRootPart3, humanoid)
					end

					if not (((humanoidRootPart3.Position - position)).Magnitude <= tbl2.BringRadius and ((humanoidRootPart3.Position - humanoidRootPart2.Position)).Magnitude <= tbl2.BringRadius) then
						continue
					else
						flag2 = true

						if typeof(isnetworkowner) == "function" then
							pcall(function()
								flag2 = isnetworkowner(humanoidRootPart3)
							end)
						end

						local flag3 = flag2

						if flag2 then
							local position2 = humanoidRootPart3.Position
							flag3 = not fn12(v19, tbl9.GetMobId(v19), position2)
						end

						if not flag3 then
							continue
						else
							fn13(v19, humanoidRootPart3, humanoid)
							n9 += 1
							if not (n8 + n9 >= tbl2.MaxBringCount or n9 >= 4) then
								continue
							end
						end
					end
				end
			end

			break
		end
	end
end

local tbl10 = {}
local modules = replicatedStorage:WaitForChild("Modules", 10)
local net = modules and modules:WaitForChild("Net", 10)
local reRegisterAttack = net and net:FindFirstChild("RE/RegisterAttack")
local reRegisterHit = net and net:FindFirstChild("RE/RegisterHit")
local reShootGunEvent = net and net:FindFirstChild("RE/ShootGunEvent")
local remotes = replicatedStorage:FindFirstChild("Remotes")
local validator2 = remotes and remotes:FindFirstChild("Validator2")

local tbl11 = {
	[1] = replicatedStorage:FindFirstChild("Util"),
	[2] = replicatedStorage:FindFirstChild("Common"),
	[3] = replicatedStorage:FindFirstChild("Remotes"),
	[4] = replicatedStorage:FindFirstChild("Assets"),
}

replicatedStorage:FindFirstChild("FX")
local v5, v6, v7 = ipairs(tbl11)
local v8, v9, v10 = __i_miss_her_forgprep(v5, v6, v7)
local v11

while true do
	local v12 = table.pack(v8(v9, v10))
	v10 = v12[1]

	if not (v10 ~= nil) then
		break
	else
		v11 = v12[2]

		if v11 then
			pcall(function()
				local v13, v14, v15 = ipairs(v11:GetChildren())
				local v16, v17, v18 = __i_miss_her_forgprep(v13, v14, v15)

				while true do
					local v19 = table.pack(v16(v17, v18))
					v18 = v19[1]

					if not (v18 ~= nil) then
						break
					else
						local v20 = v19[2]

						if v20:IsA("RemoteEvent") and v20:GetAttribute("Id") then
							attribute = v20:GetAttribute("Id")
							v = v20
						end
					end
				end

				v11.ChildAdded:Connect(function(arg97_1)
					local v19 = arg97_1

					if v19:IsA("RemoteEvent") and v19:GetAttribute("Id") then
						attribute = v19:GetAttribute("Id")
						v = v19
					end
				end)
			end)
		end
	end
end

local getupvalue_ = debug.getupvalue or getupvalue
local setupvalue_ = debug.setupvalue or setupvalue
local getupvalues_ = debug.getupvalues or getupvalues
local tbl12 = { v21 = nil, v22 = nil, v23 = nil, v24 = nil, v25 = nil, v26 = nil, v27 = nil }

local function fn14()
	local modules2 = replicatedStorage:FindFirstChild("Modules")
	local net2 = modules2 and modules2:FindFirstChild("Net")

	if net2 then
		if not reRegisterAttack or not reRegisterAttack.Parent then
			reRegisterAttack = net2:FindFirstChild("RE/RegisterAttack")
		end

		if not reRegisterHit or not reRegisterHit.Parent then
			reRegisterHit = net2:FindFirstChild("RE/RegisterHit")
		end

		if not reShootGunEvent or not reShootGunEvent.Parent then
			reShootGunEvent = net2:FindFirstChild("RE/ShootGunEvent")

			if not reShootGunEvent then
				local v12, v13, v14 = ipairs(net2:GetChildren())
				local v15, v16, v17 = __i_miss_her_forgprep(v12, v13, v14)

				while true do
					local v18 = table.pack(v15(v16, v17))
					v17 = v18[1]

					if not (v17 ~= nil) then
						break
					else
						local v19 = v18[2]
						if v19:IsA("RemoteEvent") and string.find(v19.Name, "ShootGun", 1, true) then
							reShootGunEvent = v19
							break
						end
					end
				end
			end
		end
	end

	if not validator2 or not validator2.Parent then
		local remotes2 = replicatedStorage:FindFirstChild("Remotes")
		validator2 = remotes2 and remotes2:FindFirstChild("Validator2")
	end
end

local function fn15(arg99_1)
	local v12 = arg99_1
	local tbl13 = nil
	if type(v12) ~= "function" or not getupvalues_ then
		return nil
	end
	local ok, result = pcall(getupvalues_, v12)
	if not ok or type(result) ~= "table" or #result < 7 then
		return nil
	end
	local n7 = #result - 3
	local n8 = 1
	local n9 = 4

	while if n8 > 0 then n9 <= n7 else n9 >= n7 do
		local v13 = n9
		local v14 = result[v13]
		local v15 = result[v13 - 2]
		local v16 = result[v13 + 1]
		local v17 = result[v13 + 2]
		local v18 = result[v13 - 1]
		local v19 = result[v13 - 3]
		local v20 = result[v13 + 3]

		if type(v14) == "number" and type(v15) == "number" and type(v16) == "number" and type(v17) == "number" and type(v18) == "number" and type(v19) == "number" and type(v20) == "number" and v16 > 1 and v17 > 1 and v14 ~= 0 and v15 ~= 0 and v19 == math.floor(v19) and v18 == math.floor(v18) and v20 == math.floor(v20) and v19 >= 0 and v19 < v16 and v18 >= 0 and v20 >= 0 then
			local n10 = math.floor(((v18 * v15 + v19 * v14) % v16 * v16 + v19 * v15) % v17 / v17 * 16777215)

			if n10 >= 0 and n10 <= 16777215 then
				local n11 = 0

				if v16 > 1000 then
					n11 += 1
				end

				if v17 > 1000 then
					n11 += 1
				end

				if v15 > 1000 then
					n11 += 1
				end

				if v20 > 0 then
					n11 += 1
				end

				if #result >= 19 then
					n11 += 1
				end

				if not tbl13 or n11 > tbl13.score then
					tbl13 = {
						score = n11,
						idx = {
							v21 = v13,
							v22 = v13 - 2,
							v25 = v13 - 1,
							v26 = v13 - 3,
							v23 = v13 + 1,
							v24 = v13 + 2,
							v27 = v13 + 3,
						},
					}
				end
			end
		end

		n9 += n8
	end

	return tbl13
end

local function fn16()
	local v12 = nil
	local v13 = nil
	if v2 and tbl12.v21 then
		return
	end

	if not getupvalues_ then
		return
	end
	local controllers = replicatedStorage:FindFirstChild("Controllers")
	local combatController = controllers and controllers:FindFirstChild("CombatController")
	if not combatController then
		return
	end
	local ok, result = pcall(require, combatController)
	if not ok or type(result) ~= "table" or type(result.Attack) ~= "function" then
		return
	end
	local tbl13 = { [1] = result.Attack }
	local tbl14 = {}
	local ok2, result2 = pcall(getupvalues_, result.Attack)

	if ok2 and type(result2) == "table" then
		local v14, v15, v16 = ipairs(result2)
		local v17, v18, v19 = __i_miss_her_forgprep(v14, v15, v16)

		while true do
			local v20 = table.pack(v17(v18, v19))
			v19 = v20[1]

			if not (v19 ~= nil) then
				break
			else
				local v21 = v20[2]

				if type(v21) == "function" then
					table.insert(tbl14, v21)
					table.insert(tbl13, v21)
				end
			end
		end
	end

	local v14, v15, v16 = ipairs(tbl14)
	local v17, v18, v19 = __i_miss_her_forgprep(v14, v15, v16)

	while true do
		local v20 = table.pack(v17(v18, v19))
		v19 = v20[1]

		if not (v19 ~= nil) then
			break
		else
			local ok3, result3 = pcall(getupvalues_, v20[2])

			if ok3 and type(result3) == "table" then
				local v21, v22, v23 = ipairs(result3)
				local v24, v25, v26 = __i_miss_her_forgprep(v21, v22, v23)

				while true do
					local v27 = table.pack(v24(v25, v26))
					v26 = v27[1]

					if not (v26 ~= nil) then
						break
					else
						local v28 = v27[2]

						if type(v28) == "function" then
							table.insert(tbl13, v28)
						end
					end
				end
			end
		end
	end

	local n7 = -1
	local v20, v21, v22 = ipairs(tbl13)
	local v23, v24, v25 = __i_miss_her_forgprep(v20, v21, v22)

	while true do
		local v26 = table.pack(v23(v24, v25))
		v25 = v26[1]

		if not (v25 ~= nil) then
			break
		else
			local v27 = v26[2]
			local v28 = fn15(v27)

			if v28 and v28.score > n7 then
				v12 = v27
				v13 = v28
				n7 = v28.score
			end
		end
	end

	if not (v12 and v13) then
		if getupvalue_ then
			v2 = getupvalue_(result.Attack, 9)

			if v2 then
				tbl12 = { v21 = 15, v22 = 13, v23 = 16, v24 = 17, v25 = 14, v26 = 12, v27 = 18 }
			end
		end
	else
		v2 = v12
		tbl12 = v13.idx
	end
end

local function fn17()
	if not v2 or not tbl12.v21 then
		fn16()
	end

	if not v2 or not tbl12.v21 or not getupvalue_ or not setupvalue_ then
		return nil, nil
	end

	local v12 = table.pack(pcall(function()
		local v27 = tbl12.v27
		return getupvalue_(v2, tbl12.v21), getupvalue_(v2, tbl12.v22), getupvalue_(v2, tbl12.v23), getupvalue_(v2, tbl12.v24), getupvalue_(v2, tbl12.v25), getupvalue_(v2, tbl12.v26), getupvalue_(v2, v27)
	end))

	local v13 = v12[2]
	local v14 = v12[3]
	local v15 = v12[4]
	local v16 = v12[5]
	local v17 = v12[6]
	local v18 = v12[7]
	local v19 = v12[8]

	if not (not v12[1] or type(v13) ~= "number" or type(v14) ~= "number" or type(v15) ~= "number" or type(v16) ~= "number" or type(v17) ~= "number" or type(v18) ~= "number" or type(v19) ~= "number" or v15 == 0 or v16 == 0) then
		local n7 = ((v17 * v14 + v18 * v13) % v15 * v15 + v18 * v14) % v16
		local n8 = math.floor(n7 / v15)
		local n9 = n7 - n8 * v15
		local n10 = v19 + 1

		pcall(function()
			setupvalue_(v2, tbl12.v25, n8)
			setupvalue_(v2, tbl12.v26, n9)
			setupvalue_(v2, tbl12.v27, n10)
		end)

		return math.floor(n7 / v16 * 16777215), n10
	end

	v2 = nil
	tbl12 = {}
	return nil, nil
end

local function fn18()
	return tostring(localPlayer.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15)
end

local vector2 = Vector3.new(-9e30, -9e30, -9e30)
local str5 = "IsTrex"

tbl10[str5] = function(arg105_1)
	local v12 = arg105_1
	local flag = v12 ~= nil
	local flag2 = flag

	if flag then
		flag2 = v12.Name == "T-Rex-T-Rex" or string.find(string.lower(v12.Name), "trex", 1, true) ~= nil or string.find(string.lower(v12.Name), "t-rex", 1, true) ~= nil
	end

	return flag2
end

tbl10.IsDragon = function(arg106_1)
	local v12 = arg106_1
	local flag = v12 ~= nil
	local flag2 = flag

	if flag then
		flag2 = v12.Name == "Dragon-Dragon" or string.find(string.lower(v12.Name), "dragon", 1, true) ~= nil
	end

	return flag2
end

tbl10.IsBlade = function(arg107_1)
	local v12 = arg107_1
	local flag = v12 ~= nil
	local flag2 = flag

	if flag then
		flag2 = v12.Name == "Blade-Blade" or string.find(string.lower(v12.Name), "blade", 1, true) ~= nil
	end

	return flag2
end

tbl10.IsPain = function(arg108_1)
	local v12 = arg108_1
	local flag = v12 ~= nil
	local flag2 = flag

	if flag then
		flag2 = v12.Name == "Pain-Pain" or string.find(string.lower(v12.Name), "pain", 1, true) ~= nil
	end

	return flag2
end

tbl10.IsControl = function(arg109_1)
	local v12 = arg109_1
	local flag = v12 ~= nil
	local flag2 = flag

	if flag then
		flag2 = v12.Name == "Control-Control" or string.find(string.lower(v12.Name), "control", 1, true) ~= nil
	end

	return flag2
end

tbl10.IsGas = function(arg110_1)
	local v12 = arg110_1
	local flag = v12 ~= nil
	local flag2 = flag

	if flag then
		flag2 = v12.Name == "Gas-Gas" or string.find(string.lower(v12.Name), "gas", 1, true) ~= nil
	end

	return flag2
end

tbl10.GetFruitMaxCombo = function(arg111_1)
	local v12 = arg111_1
	if not v12 then
		return 5
	end

	if tbl10.IsTrex(v12) then
		return 4
	end

	if tbl10.IsBlade(v12) then
		return 2
	end

	if tbl10.IsPain(v12) then
		return 4
	end

	if tbl10.IsControl(v12) then
		return 4
	end

	if tbl10.IsGas(v12) then
		return 5
	end

	if not tbl10.IsDragon(v12) then
		return 5
	end
	local character = localPlayer.Character
	return character and character:FindFirstChild("DragonHybrid") and 5 or 3
end

tbl10.ScanTapFn = function(arg112_1, arg112_2)
	local v12 = arg112_1
	local v13 = arg112_2
	local v14 = nil
	local v15 = nil
	local v16 = nil
	local flag = nil
	local v17 = nil
	if not getupvalue_ then
		return nil
	end
	local n7 = 30
	local n8 = 1
	local n9 = 1
	local result

	while if n8 > 0 then n9 <= n7 else n9 >= n7 do
		local v18 = n9
		local ok
		ok, result = pcall(getupvalue_, v13, v18)

		if ok then
			if result == v12 then
				flag = true
			end

			if not (type(result) == "number") then
				if not (type(result) == "thread" and not v16) then
					if type(result) == "table" and not v17 then
						local ok2, result2 = pcall(function()
							return result.thisAbility
						end)

						if ok2 and type(result2) == "number" and type(result.lastUseTime) == "number" then
							v17 = result
						end
					end
				else
					v16 = v18
				end
			elseif not (not v14 and result >= 1 and result <= 5 and result == math.floor(result)) then
				if not v15 and result > 1 then
					v15 = v18
				end
			else
				v14 = v18
			end

			n9 += n8
			continue
		end

		break
	end

	if v17 then
		return { tbl = v17, fn = v13 }
	end

	if not (flag and v14 and v15 and v16) then
		return nil
	end
	return { fn = v13, combo = v14, next = v15, timer = v16 }
end

tbl10.GetTapState = function(arg114_1)
	local v12 = arg114_1
	if typeof(getconnections) ~= "function" or not v12 then
		return nil
	end
	local ok, result = pcall(getconnections, v12.Activated)
	if not ok or type(result) ~= "table" then
		return nil
	end
	local v13, v14, v15 = ipairs(result)
	local v16, v17, v18 = __i_miss_her_forgprep(v13, v14, v15)
	local v19

	while true do
		local v20 = table.pack(v16(v17, v18))
		v18 = v20[1]

		if not (v18 ~= nil) then
			return nil
		else
			local function_ = (v20[2]).Function
			if not function_ then
				continue
			end
			v19 = tbl10.ScanTapFn(v12, function_)
			if v19 then
				break
			end

			if not getupvalue_ then
				continue
			end
			local n7 = 8
			local n8 = 1
			local n9 = 1

			while if n8 > 0 then n9 <= n7 else n9 >= n7 do
				local ok2, result2 = pcall(getupvalue_, function_, n9)
				if not ok2 then
					break
				end

				if type(result2) == "function" then
					local v21 = tbl10.ScanTapFn(v12, result2)
					if v21 then
						return v21
					end
				end

				n9 += n8
			end
		end
	end

	return v19
end

tbl10.FindM1FruitTool = function()
	local character = localPlayer.Character

	if character then
		local v12, v13, v14 = ipairs(character:GetChildren())
		local v15, v16, v17 = __i_miss_her_forgprep(v12, v13, v14)
		local exitTo = nil
		local v18

		while true do
			local v19 = table.pack(v15(v16, v17))
			v17 = v19[1]

			if not (v17 ~= nil) then
				exitTo = 1
				break
			else
				v18 = v19[2]
				local isTool = v18:IsA("Tool")
				local leftClickRemote = isTool

				if isTool then
					leftClickRemote = v18.ToolTip == "Blox Fruit" or v18:GetAttribute("WeaponType") == "Demon Fruit" or v18:FindFirstChild("LeftClickRemote")
				end

				if not leftClickRemote then
					continue
				end
				break
			end
		end

		if exitTo ~= 1 then
			return v18
		end
	end

	local backpack = localPlayer:FindFirstChild("Backpack")

	if backpack then
		local v12, v13, v14 = ipairs(backpack:GetChildren())
		local v15, v16, v17 = __i_miss_her_forgprep(v12, v13, v14)
		local v18

		while true do
			local v19 = table.pack(v15(v16, v17))
			v17 = v19[1]

			if not (v17 ~= nil) then
				return nil
			else
				v18 = v19[2]
				local isTool = v18:IsA("Tool")
				local leftClickRemote = isTool

				if isTool then
					leftClickRemote = v18.ToolTip == "Blox Fruit" or v18:GetAttribute("WeaponType") == "Demon Fruit" or v18:FindFirstChild("LeftClickRemote")
				end

				if not leftClickRemote then
					continue
				end
				break
			end
		end

		return v18
	end

	return nil
end

tbl10.EquipConfiguredWeapon = function()
	local character = localPlayer.Character
	if not character then
		return
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then
		return
	end
	local instantKillBoss = (tbl.IsBossRoom or tbl2.BossLevels[tbl.CurrentRoom] == true) and tbl.InstantKillBoss
	local str6 = instantKillBoss and "Blox Fruit"
	local toolTip = str6

	if not str6 then
		toolTip = tbl.ToolTip or "Sword"
	end

	local v12 = toolTip
	local tool = character:FindFirstChildOfClass("Tool")

	if tool then
		if not instantKillBoss then
			if tool.ToolTip == v12 then
				return tool
			end
		elseif tool.ToolTip == "Blox Fruit" or tool:GetAttribute("WeaponType") == "Demon Fruit" or tool:FindFirstChild("LeftClickRemote") then
			return tool
		end
	end

	local backpack = localPlayer:FindFirstChild("Backpack")

	if backpack then
		if not instantKillBoss then
			local v13, v14, v15 = ipairs(backpack:GetChildren())
			local v16, v17, v18 = __i_miss_her_forgprep(v13, v14, v15)
			local v19

			while true do
				local v20 = table.pack(v16(v17, v18))
				v18 = v20[1]

				if not (v18 ~= nil) then
					return tool
				else
					v19 = v20[2]
					if not (v19:IsA("Tool") and v19.ToolTip == v12) then
						continue
					end
					break
				end
			end

			pcall(function()
				humanoid:EquipTool(v19)
			end)

			return v19
		else
			local v13 = tbl10.FindM1FruitTool()

			if v13 and v13.Parent == backpack then
				pcall(function()
					humanoid:EquipTool(v13)
				end)

				return v13
			end
		end
	end

	return tool
end

tbl10.InstantKillBoss = function(arg119_1, arg119_2)
	local v12 = arg119_1
	local v13 = arg119_2
	local v14 = v12 or tbl10.FindM1FruitTool()
	if not v14 then
		return false
	end
	local leftClickRemote = v14:FindFirstChild("LeftClickRemote") or v14:FindFirstChildWhichIsA("RemoteEvent")
	if not leftClickRemote then
		return false
	end
	local v15 = tbl10.GetFruitMaxCombo(v14)
	local v16 = tbl10.IsTrex(v14) or tbl10.IsDragon(v14) or tbl10.IsBlade(v14) or tbl10.IsGas(v14)

	if not (v13 and #v13 > 0) then
		pcall(function()
			if not v16 then
				leftClickRemote:FireServer(vector2, v15, true)
			else
				leftClickRemote:FireServer(vector2, v15)
			end
		end)
	else
		local v17, v18, v19 = ipairs(v13)
		local v20, v21, v22 = __i_miss_her_forgprep(v17, v18, v19)

		while true do
			local v23 = table.pack(v20(v21, v22))
			v22 = v23[1]

			if not (v22 ~= nil) then
				break
			else
				local v24 = (v23[2])[2]

				if v24 and v24.Parent then
					pcall(function()
						if not v16 then
							leftClickRemote:FireServer(vector2, v15, true)
						else
							leftClickRemote:FireServer(vector2, v15)
						end
					end)
				end
			end
		end
	end

	return true
end

tbl10.TryOneShotBoss = function(arg122_1)
	local v12 = arg122_1
	local tbl13 = nil
	if not tbl.InstantKillBoss then
		return false
	end

	if not (tbl.IsBossRoom or tbl2.BossLevels[tbl.CurrentRoom] == true or tbl2.OneShotLevels[tbl.CurrentRoom] == true) then
		return false
	end
	local v13 = tbl10.FindM1FruitTool()
	if not v13 then
		return false
	end

	if v12 then
		local humanoidRootPart = v12:FindFirstChild("HumanoidRootPart") or v12.PrimaryPart

		if humanoidRootPart then
			tbl13 = { [1] = { [1] = v12, [2] = humanoidRootPart } }
		end
	end

	return tbl10.InstantKillBoss(v13, tbl13)
end

task.spawn(function()
	local v12 = nil
	local v13 = nil
	local n7 = 1
	local n8 = 0
	local n9 = 0
	local n10 = 0
	local n11 = 0
	local humanoid, v14, v15, tool, v16, leftClickRemote, remoteFunction, remoteEvent, thisAbility, v17

	while tbl.Running do
		task.wait(0.055)

		if not (tbl.Location ~= "InDungeon") then
			local now = tick()

			if now - n11 > 4 then
				n11 = now
				pcall(fn14)
			end

			local character = localPlayer.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			humanoid = character and character:FindFirstChildOfClass("Humanoid")

			if not (not character or not humanoidRootPart or not humanoid or humanoid.Health <= 0) then
				local stun = character:FindFirstChild("Stun")
				local busy = character:FindFirstChild("Busy")
				local flag = stun and stun.Value > 0
				local value = flag

				if not flag then
					value = busy and busy.Value
				end

				if not value then
					local enemies = workspace_:FindFirstChild("Enemies")

					if enemies then
						local killAura = getgenv().Config and getgenv().Config["Kill Aura"]
						local flag2 = killAura and killAura.Enabled == true
						local n12 = (tonumber(killAura and killAura["LowHP%"]) or 25) / 100
						local tbl13 = {}
						local tbl14 = {}
						local tbl15 = {}
						local v18 = nil
						local attackRange = tbl2.AttackRange
						local v19 = nil
						local attackRange2 = tbl2.AttackRange
						local v20 = nil
						local attackRange3 = tbl2.AttackRange
						local v21, v22, v23 = ipairs(enemies:GetChildren())
						local v24, v25, v26 = __i_miss_her_forgprep(v21, v22, v23)

						while true do
							local v27 = table.pack(v24(v25, v26))
							v26 = v27[1]

							if not (v26 ~= nil) then
								break
							else
								local v28 = v27[2]

								if v28:IsA("Model") and not tbl2.IgnoredMobs[v28.Name] and not fn2(v28.Name) then
									local humanoidRootPart2 = v28:FindFirstChild("HumanoidRootPart") or v28.PrimaryPart
									local humanoid2 = v28:FindFirstChildOfClass("Humanoid")

									if humanoidRootPart2 and humanoid2 and tbl9.EnsureNotGhost(v28, humanoidRootPart2, humanoid2) then
										local flag3 = flag2 and not tbl.IsBossRoom and v28.Name ~= "PropHitboxPlaceholder" and humanoid2.Health / (humanoid2.MaxHealth > 0 and humanoid2.MaxHealth or 100) <= n12
										local magnitude = ((humanoidRootPart2.Position - humanoidRootPart.Position)).Magnitude

										if not (magnitude <= tbl2.AttackRange) then
											if flag3 then
												tbl9.KillAuraMob(v28, humanoidRootPart2, humanoid2)
											end
										else
											if flag3 then
												tbl9.KillAuraMob(v28, humanoidRootPart2, humanoid2)
											end

											local head = v28:FindFirstChild("Head") or humanoidRootPart2
											table.insert(tbl13, { [1] = v28, [2] = head })

											if magnitude < attackRange3 then
												attackRange3 = magnitude
												v20 = head
											end

											if not flag3 then
												table.insert(tbl14, { [1] = v28, [2] = head })

												if magnitude < attackRange then
													attackRange = magnitude
													v18 = head
												end
											else
												table.insert(tbl15, { [1] = v28, [2] = head })

												if magnitude < attackRange2 then
													attackRange2 = magnitude
													v19 = head
												end
											end
										end
									end
								end
							end
						end

						v14 = tbl13
						v15 = v20

						if flag2 and not tbl.IsBossRoom then
							if not (#tbl14 > 0) then
								v14 = tbl15
								v15 = v19
							else
								v14 = tbl14
								v15 = v18
							end
						end

						if not (#v14 == 0 or not v15) then
							local instantKillBoss = (tbl.IsBossRoom or tbl2.BossLevels[tbl.CurrentRoom] == true) and tbl.InstantKillBoss
							tool = tbl10.EquipConfiguredWeapon() or character:FindFirstChildOfClass("Tool")
							local toolTip = tool and tool.ToolTip or ""
							local attribute2 = tool and tool:GetAttribute("WeaponType") or ""

							if not instantKillBoss then
								local flag3 = not tool or toolTip == "Melee" or toolTip == "Sword" or attribute2 == "Melee" or attribute2 == "Sword"
								local v27 = flag3

								if not flag3 then
									local flag4 = tool

									if tool then
										flag4 = tool.Name == "Light-Light" or tool.Name == "Ice-Ice" or string.find(string.lower(tool.Name), "chop", 1, true)
									end

									v27 = flag4
								end

								if v27 then
									local v28 = fn18()

									pcall(function()
										if reRegisterAttack then
											reRegisterAttack:FireServer(0.1)
										end

										if reRegisterHit then
											reRegisterHit:FireServer(v15, v14, {}, v28)
										end
									end)

									if v and attribute then
										task.spawn(function()
											pcall(function()
												require(replicatedStorage.Modules.Net):RemoteEvent("RegisterHit", true)
												local flag4 = typeof(cloneref) == "function" and cloneref(v) or v
												local bxor2 = bit32.bxor
												local n13 = attribute + 909090
												local seed = replicatedStorage.Modules.Net.seed

												flag4:FireServer(string.gsub("RE/RegisterHit", ".", function(arg127_1)
													local floor = math.floor
													return string.char(bit32.bxor(string.byte(arg127_1), floor(workspace_:GetServerTimeNow() / 10 % 10) + 1))
												end), bxor2(n13, seed:InvokeServer() * 2), v15, v14)
											end)
										end)
									end
								end

								local leftClickRemote2 = tool

								if tool then
									leftClickRemote2 = toolTip == "Blox Fruit" or attribute2 == "Demon Fruit" or tool:FindFirstChild("LeftClickRemote")
								end

								local v28 = leftClickRemote2 and tool
								local flag4 = v28

								if not v28 then
									flag4 = tbl.ToolTip == "Blox Fruit" and tbl10.FindM1FruitTool()
								end

								v16 = flag4

								if v16 and v16.Parent ~= character and tbl.ToolTip == "Blox Fruit" then
									pcall(function()
										humanoid:EquipTool(v16)
									end)
								end

								if v16 and v16.Parent == character then
									leftClickRemote = v16:FindFirstChild("LeftClickRemote")
									remoteFunction = v16:FindFirstChild("RemoteFunction")
									remoteEvent = v16:FindFirstChild("RemoteEvent")

									if not (not leftClickRemote and remoteFunction) then
										if not (leftClickRemote and v16.Name == "Mammoth-Mammoth" and v15) then
											if leftClickRemote then
												local v29 = tbl10.IsDragon(v16)
												local easternBloxfruitsDragon = v29

												if v29 then
													easternBloxfruitsDragon = character:FindFirstChild("EasternBloxfruitsDragon") or character:FindFirstChild("WesternDragonRig")
												end

												if not easternBloxfruitsDragon then
													if v12 ~= v16 then
														tbl10.lastVuClick = 0
													end

													if now - (tbl10.lastVuClick or 0) >= 5 then
														tbl10.lastVuClick = now

														pcall(function()
															virtualUser:Button1Down(Vector2.new(1280, 672))
														end)
													end

													local flag5 = v12 ~= v16
													local flag6 = flag5

													if not flag5 then
														flag6 = not v13 and now - n9 > 1
													end

													if flag6 then
														v12 = v16
														n9 = now
														v13 = tbl10.GetTapState(v16)
													end

													thisAbility = nil
													local lastUseTime = nil

													if v13 then
														if not v13.tbl then
															if getupvalue_ then
																local ok, result = pcall(getupvalue_, v13.fn, v13.combo)
																local ok2, result2 = pcall(getupvalue_, v13.fn, v13.next)

																if ok and type(result) == "number" then
																	thisAbility = result
																end

																if ok2 and type(result2) == "number" then
																	lastUseTime = result2
																end
															end
														else
															if type(v13.tbl.thisAbility) == "number" then
																thisAbility = v13.tbl.thisAbility
															end

															if type(v13.tbl.lastUseTime) == "number" then
																lastUseTime = v13.tbl.lastUseTime
															end
														end
													end

													if not thisAbility or not lastUseTime then
														if now - n8 > 1 then
															n7 = 1
														end

														thisAbility = n7 or 1
														lastUseTime = tbl10.fbNext or 0
													end

													if thisAbility and lastUseTime and time() >= lastUseTime then
														local n13 = tbl10.GetFruitMaxCombo(v16) - 1

														if n13 < 1 then
															n13 = 1
														end

														if v13 and thisAbility > n13 then
															thisAbility = n13

															if not v13.tbl then
																if setupvalue_ then
																	pcall(setupvalue_, v13.fn, v13.combo, thisAbility)
																end
															else
																v13.tbl.thisAbility = thisAbility
															end
														end

														v17 = tbl10.IsTrex(v16) or v29 or tbl10.IsBlade(v16) or tbl10.IsGas(v16)
														local v30, v31, v32 = ipairs(v14)
														local v33, v34, v35 = __i_miss_her_forgprep(v30, v31, v32)

														while true do
															local v36 = table.pack(v33(v34, v35))
															v35 = v36[1]

															if not (v35 ~= nil) then
																break
															else
																local v37 = (v36[2])[2]

																if v37 and v37.Parent then
																	local unit = ((v37.Position - humanoidRootPart.Position)).Unit

																	pcall(function()
																		if not v17 then
																			leftClickRemote:FireServer(unit, thisAbility, true)
																		else
																			leftClickRemote:FireServer(unit, thisAbility)
																		end
																	end)
																end
															end
														end

														local n14 = 0.2 - (character:GetAttribute("FruitTAPCooldown") or 0)
														local thisAbility2 = thisAbility < n13 and thisAbility + 1 or 1
														n7 = thisAbility2
														n8 = now

														if not v13 then
															tbl10.fbNext = time() + math.max(n14, 0.05)
														else
															local lastUseTime2 = time() + n14

															if not v13.tbl then
																if setupvalue_ then
																	pcall(setupvalue_, v13.fn, v13.combo, thisAbility2)
																	pcall(setupvalue_, v13.fn, v13.next, lastUseTime2)

																	if getupvalue_ then
																		local ok, result = pcall(getupvalue_, v13.fn, v13.timer)

																		if ok and result then
																			pcall(task.cancel, result)
																		end
																	end

																	pcall(setupvalue_, v13.fn, v13.timer, task.delay(1, function()
																		pcall(setupvalue_, v13.fn, v13.combo, 1)
																	end))
																end
															else
																v13.tbl.thisAbility = thisAbility2
																v13.tbl.lastUseTime = lastUseTime2

																if v13.tbl.prevTask then
																	pcall(task.cancel, v13.tbl.prevTask)
																end

																v13.tbl.prevTask = task.delay(1, function()
																	v13.tbl.thisAbility = 1
																end)
															end
														end
													end
												end
											end
										else
											pcall(function()
												leftClickRemote:FireServer(v15.Position)
											end)
										end
									else
										pcall(function()
											if remoteEvent and v15 then
												remoteEvent:FireServer(v15.Position)
											end

											remoteFunction:InvokeServer("TAP")
										end)
									end
								end

								local flag5 = tool

								if tool then
									flag5 = tool.Name == "Dragonstorm" or toolTip == "Gun" or attribute2 == "Gun"
								end

								if not (not flag5 or not (now - n10 >= 0.08)) then
									n10 = now

									pcall(function()
										tool:SetAttribute("LocalOverheat", 0)
										tool:SetAttribute("LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + 1)
										local v29, v30 = fn17()

										if v29 and v30 and validator2 then
											validator2:FireServer(v29, v30)
										end

										if not reShootGunEvent then
											if tool:FindFirstChild("RemoteEvent") then
												tool.RemoteEvent:FireServer("TAP", v15.Position)
											end
										else
											reShootGunEvent:FireServer(v15.Position, { [1] = v15 })
										end
									end)
								end
							else
								local leftClickRemote2 = tool

								if tool then
									leftClickRemote2 = toolTip == "Blox Fruit" or attribute2 == "Demon Fruit" or tool:FindFirstChild("LeftClickRemote")
								end

								local v27 = leftClickRemote2 and tool or tbl10.FindM1FruitTool()

								if not (not v27 or not (now - n8 >= 0.12)) then
									n8 = now
									tbl10.InstantKillBoss(v27, v14)
								end
							end
						end
					end
				end
			end
		else
			task.wait(0.25)
		end
	end
end)

fn(localPlayer.Idled:Connect(function()
	pcall(function()
		local cFrame = workspace_.CurrentCamera.CFrame
		virtualUser:Button2Down(Vector2.new(0, 0), cFrame)
		task.wait(1)
		local cFrame2 = workspace_.CurrentCamera.CFrame
		virtualUser:Button2Up(Vector2.new(0, 0), cFrame2)
	end)
end))

task.spawn(function()
	while tbl.Running do
		task.wait(1.2)

		if tbl.Location == "InDungeon" then
			pcall(function()
				local character = localPlayer.Character

				if character and not character:FindFirstChild("HasBuso") then
					replicatedStorage.Remotes.CommF_:InvokeServer("Buso")
				end
			end)

			pcall(function()
				replicatedStorage.Remotes.CommE:FireServer("ActivateAbility")
			end)

			pcall(function()
				local character = localPlayer.Character

				if character and character:FindFirstChild("RaceEnergy") and character.RaceEnergy.Value >= 1 then
					local backpack = localPlayer:FindFirstChild("Backpack")
					local awakening = backpack and backpack:FindFirstChild("Awakening")
					local awakening2 = awakening

					if not awakening then
						awakening2 = character and character:FindFirstChild("Awakening")
					end

					local v12 = awakening2
					local remoteFunction = v12 and v12:FindFirstChild("RemoteFunction")

					if not remoteFunction then
						virtualInputManager:SendKeyEvent(true, "Y", false, game)
						task.wait(0.08)
						virtualInputManager:SendKeyEvent(false, "Y", false, game)
					else
						remoteFunction:InvokeServer(true)
					end
				end
			end)

			pcall(tbl10.EquipConfiguredWeapon)
		end
	end
end)

local tbl13

tbl13 = {
	GetPriorityList = function()
		local v12 = string.lower(localPlayer.Name)
		local v13 = string.lower(localPlayer.DisplayName)
		local config = getgenv().Config

		if config then
			local v14, v15, v16 = pairs(config)
			local v17, v18, v19 = __i_miss_her_forgprep(v14, v15, v16)
			local exitTo = nil
			local v20

			while true do
				local v21 = table.pack(v17(v18, v19))
				v19 = v21[1]

				if not (v19 ~= nil) then
					exitTo = 1
					break
				else
					v20 = v21[2]

					if not (type(v20) == "table" and type(v20.Users) == "table") then
						continue
					else
						local v22, v23, v24 = ipairs(v20.Users)
						local v25, v26, v27 = __i_miss_her_forgprep(v22, v23, v24)
						local exitTo2 = nil

						while true do
							local v28 = table.pack(v25(v26, v27))
							v27 = v28[1]

							if not (v27 ~= nil) then
								exitTo2 = 1
								break
							else
								local v29 = string.lower(tostring(v28[2] or ""))

								if not (v29 == v12 or v29 == v13) then
									continue
								elseif not (type(v20.CardPriority) == "table" and #v20.CardPriority > 0) then
									continue
								end

								break
							end
						end

						if exitTo2 == 1 then
							continue
						end
					end

					break
				end
			end

			if exitTo ~= 1 then
				return v20.CardPriority
			end
		end

		if tbl.ToolTip == "Sword" then
			return {
				[1] = "HYPER!",
				[2] = "Sword",
				[3] = "Fortress",
				[4] = "Lifesteal",
				[5] = "Armor",
				[6] = "Defense",
				[7] = "Race Meter",
				[8] = "Overflow",
				[9] = "Shadow",
				[10] = "All Cooldowns",
				[11] = "Melee",
				[12] = "Fruit",
				[13] = "Fruit M1 Speed",
			}
		end

		if not (tbl.ToolTip == "Melee") then
			return {
				[1] = "Fruit M1 Speed",
				[2] = "Fruit",
				[3] = "Fortress",
				[4] = "Lifesteal",
				[5] = "Armor",
				[6] = "Defense",
				[7] = "Race Meter",
				[8] = "Overflow",
				[9] = "Shadow",
				[10] = "All Cooldowns",
				[11] = "Melee",
				[12] = "Sword",
				[13] = "HYPER!",
			}
		end

		return {
			[1] = "HYPER!",
			[2] = "Melee",
			[3] = "Fortress",
			[4] = "Lifesteal",
			[5] = "Armor",
			[6] = "Defense",
			[7] = "Race Meter",
			[8] = "Overflow",
			[9] = "Shadow",
			[10] = "All Cooldowns",
			[11] = "Sword",
			[12] = "Fruit",
			[13] = "Fruit M1 Speed",
		}
	end,
	SelectBestBuff = function(arg143_1)
		local v12 = arg143_1
		if type(v12) ~= "table" or #v12 == 0 then
			return nil
		end
		local v13 = tbl13.GetPriorityList()
		local v14, v15, v16 = ipairs(v13)
		local v17, v18, v19 = __i_miss_her_forgprep(v14, v15, v16)

		while true do
			local v20 = table.pack(v17(v18, v19))
			v19 = v20[1]

			if not (v19 ~= nil) then
				local v21 = v12[1]
				local flag = type(v21) == "table"
				local buffName = flag

				if flag then
					buffName = v21.buffName or v21.Name or v21.key
				end

				return buffName or tostring(v21)
			else
				local v21 = string.lower(tostring(v20[2]))
				local v22, v23, v24 = ipairs(v12)
				local v25, v26, v27 = __i_miss_her_forgprep(v22, v23, v24)

				while true do
					local v28 = table.pack(v25(v26, v27))
					v27 = v28[1]

					if not (v27 ~= nil) then
						break
					else
						local v29 = v28[2]
						local flag = type(v29) == "table"
						local buffName = flag

						if flag then
							buffName = v29.buffName or v29.Name or v29.key
						end

						local str6 = buffName or tostring(v29)
						if not string.find(string.lower(tostring(str6)), v21, 1, true) then
							continue
						end
						return str6
					end
				end
			end
		end
	end,
}

local str6 = "_ourBuffCallback"

getgenv()[str6] = function(arg144_1)
	local v12 = arg144_1
	local v13 = tbl13.SelectBestBuff(v12)
	if v13 then
		return v13
	end

	if not getgenv()._originalBuffCallback then
		return
	end
	return getgenv()._originalBuffCallback(v12)
end

task.spawn(function()
	while tbl.Running do
		pcall(function()
			local v12 = nil
			local dungeonShared = replicatedStorage:FindFirstChild("DungeonShared")
			local buffSelector = dungeonShared and dungeonShared:FindFirstChild("BuffSelector")

			if buffSelector then
				if typeof(getcallbackvalue) == "function" then
					pcall(function()
						v12 = getcallbackvalue(buffSelector, "OnClientInvoke")
					end)
				end

				if v12 and v12 ~= getgenv()._ourBuffCallback then
					local str7 = "_originalBuffCallback"
					getgenv()[str7] = v12
				end

				buffSelector.OnClientInvoke = getgenv()._ourBuffCallback
			end
		end)

		if tbl.Location == "InDungeon" and tbl.FindingNextFloor then
			pcall(function()
				local playerGui = localPlayer:FindFirstChild("PlayerGui")
				if not playerGui then
					return
				end
				local v12 = tbl13.GetPriorityList()
				local tbl14 = {}
				local v13, v14, v15 = ipairs(playerGui:GetChildren())
				local v16, v17, v18 = __i_miss_her_forgprep(v13, v14, v15)

				while true do
					local v19 = table.pack(v16(v17, v18))
					v18 = v19[1]

					if not (v18 ~= nil) then
						break
					else
						local v20 = v19[2]

						if v20:IsA("ScreenGui") then
							local v21, v22, v23 = ipairs(v20:GetDescendants())
							local v24, v25, v26 = __i_miss_her_forgprep(v21, v22, v23)

							while true do
								local v27 = table.pack(v24(v25, v26))
								v26 = v27[1]

								if not (v26 ~= nil) then
									break
								else
									local v28 = v27[2]

									if v28:IsA("Frame") and v28.Visible and v28.Parent == v20 and tonumber(v28.Name) then
										local tbl15 = {}
										local v29, v30, v31 = ipairs(v28:GetDescendants())
										local v32, v33, v34 = __i_miss_her_forgprep(v29, v30, v31)

										while true do
											local v35 = table.pack(v32(v33, v34))
											v34 = v35[1]

											if not (v34 ~= nil) then
												break
											else
												local v36 = v35[2]

												if v36:IsA("TextLabel") and v36.Visible and v36.Text ~= "" then
													local str7 = v36.Text:gsub("<[^>]+>", "")

													if str7 ~= "" then
														table.insert(tbl15, str7)
													end
												end
											end
										end

										if #tbl15 > 0 then
											table.insert(tbl14, {
												Frame = v28,
												Text = string.lower(table.concat(tbl15, " ")),
											})
										end
									end
								end
							end
						end
					end
				end

				if #tbl14 > 0 then
					local frame = tbl14[1].Frame
					local v19, v20, v21 = ipairs(v12)
					local v22, v23, v24 = __i_miss_her_forgprep(v19, v20, v21)

					while true do
						local v25 = table.pack(v22(v23, v24))
						v24 = v25[1]

						if not (v24 ~= nil) then
							break
						else
							local v26 = string.lower(tostring(v25[2]))
							local frame2 = nil
							local v27, v28, v29 = ipairs(tbl14)
							local v30, v31, v32 = __i_miss_her_forgprep(v27, v28, v29)

							while true do
								local v33 = table.pack(v30(v31, v32))
								v32 = v33[1]

								if not (v32 ~= nil) then
									break
								else
									local v34 = v33[2]
									if string.find(v34.Text, v26, 1, true) then
										frame2 = v34.Frame
										break
									end
								end
							end

							if frame2 then
								frame = frame2
								break
							end
						end
					end

					if frame and typeof(firesignal) == "function" then
						pcall(function()
							firesignal(frame.InputBegan)
							firesignal(frame.Activated)
							firesignal(frame.MouseButton1Click)
						end)

						local v25, v26, v27 = ipairs(frame:GetDescendants())
						local v28, v29, v30 = __i_miss_her_forgprep(v25, v26, v27)
						local v31

						while true do
							local v32 = table.pack(v28(v29, v30))
							v30 = v32[1]

							if not (v30 ~= nil) then
								break
							else
								v31 = v32[2]

								if v31:IsA("TextButton") or v31:IsA("ImageButton") then
									pcall(function()
										firesignal(v31.Activated)
										firesignal(v31.MouseButton1Click)
									end)
								end
							end
						end
					end
				end
			end)
		end

		task.wait(0.6)
	end
end)

local function fn19()
	local map = workspace_:FindFirstChild("Map")
	local simulationHub = map and map:FindFirstChild("Simulation Hub")
	return simulationHub and simulationHub:FindFirstChild("Pads")
end

local function fn20(arg156_1)
	local v12 = arg156_1
	local v13 = fn4()
	local flag = next(v13) ~= nil
	local n7 = 0
	local v14, v15, v16 = ipairs(players:GetPlayers())
	local v17, v18, v19 = __i_miss_her_forgprep(v14, v15, v16)

	while true do
		local v20 = table.pack(v17(v18, v19))
		v19 = v20[1]

		if not (v19 ~= nil) then
			return true, n7
		else
			local v21 = v20[2]
			local character = v21.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				continue
			end
			local padDetectionRadius = tbl2.PadDetectionRadius
			if not (((Vector2.new(humanoidRootPart.Position.X, humanoidRootPart.Position.Z) - Vector2.new(v12.X, v12.Z))).Magnitude <= padDetectionRadius) then
				continue
			end

			if flag and not v13[string.lower(v21.Name)] and v21 ~= localPlayer then
				break
			end
			n7 += 1
		end
	end

	return false, 0
end

local function fn21(arg157_1)
	local v12 = arg157_1
	tbl.OnHubPad = false
	tbl7.CreateSafePlatform(v12)
	local hubTweenSpeed = tbl2.HubTweenSpeed
	tbl7.FlyTo(CFrame.new(v12), hubTweenSpeed)
end

local tbl14 = {
	DetectLocationAndRoom = function()
		if game.PlaceId ~= n then
			tbl.Location = "NormalSea"
			tbl.CurrentRoom = 0
			tbl.MaxSpawnedRoom = 0
			tbl.IsBossRoom = false
			return tbl.Location
		end

		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		local map = workspace_:FindFirstChild("Map")
		if not map or not humanoidRootPart then
			return tbl.Location
		end
		local dungeon = map:FindFirstChild("Dungeon")
		local simulationHub = map:FindFirstChild("Simulation Hub")
		local pads = simulationHub and simulationHub:FindFirstChild("Pads")
		local currentRoom = 0
		local n7 = 1200
		local maxSpawnedRoom = 0

		if dungeon then
			local v12, v13, v14 = ipairs(dungeon:GetChildren())
			local v15, v16, v17 = __i_miss_her_forgprep(v12, v13, v14)

			while true do
				local v18 = table.pack(v15(v16, v17))
				v17 = v18[1]

				if not (v17 ~= nil) then
					break
				else
					local v19 = v18[2]
					local num = tonumber(v19.Name)

					if num then
						if num > maxSpawnedRoom then
							maxSpawnedRoom = num
						end

						local floor = v19:FindFirstChild("Floor")
						local root = floor

						if not floor then
							root = v19:FindFirstChild("ExitTeleporter") and v19.ExitTeleporter:FindFirstChild("Root")
						end

						local root2 = root

						if not root then
							root2 = v19:FindFirstChild("EntranceTeleporter") and v19.EntranceTeleporter:FindFirstChild("Root")
						end

						local basePart = root2 or v19:FindFirstChildWhichIsA("BasePart", true)

						if basePart then
							local magnitude = ((humanoidRootPart.Position - basePart.Position)).Magnitude

							if magnitude < n7 then
								n7 = magnitude
								currentRoom = num
							end
						end
					end
				end
			end
		end

		local magnitude = ((humanoidRootPart.Position - tbl2.HubWaitingSpot)).Magnitude
		local flag = currentRoom > 0
		local flag2 = flag

		if flag then
			flag2 = n7 < 850 or magnitude > 600
		end

		if flag2 then
			tbl.Location = "InDungeon"

			if tbl.CurrentRoom ~= currentRoom then
				tbl.CurrentRoom = currentRoom
				tbl.EnterRoomTime = tick()
				tbl.ClearPhaseStart = 0
				tbl.WideScan = false
				tbl6.TriggerUrgentSync()
			end

			tbl.MaxSpawnedRoom = maxSpawnedRoom
			tbl.IsBossRoom = tbl2.BossLevels[currentRoom] == true or tbl2.BossLevels[maxSpawnedRoom] == true
			return "InDungeon"
		end

		if pads or magnitude <= 600 then
			tbl.Location = "DungeonHub"
			tbl.CurrentRoom = 0
			tbl.MaxSpawnedRoom = 0
			tbl.IsBossRoom = false
			return "DungeonHub"
		end

		if not (maxSpawnedRoom > 0) then
			tbl.Location = "DungeonHub"
			return "DungeonHub"
		end
		tbl.Location = "InDungeon"
		tbl.CurrentRoom = maxSpawnedRoom
		tbl.MaxSpawnedRoom = maxSpawnedRoom
		tbl.IsBossRoom = tbl2.BossLevels[maxSpawnedRoom] == true
		return "InDungeon"
	end,
	HandleNormalSea = function()
		tbl5.SetFarmStatus("Normal Sea -> Teleporting to Dungeon Hub")
		tbl5.SetMobStatus("Role: " .. tbl.Role)

		if not (localPlayer.Team == nil or tostring(localPlayer.Team) == "Neutral") then
			pcall(function()
				local net2 = replicatedStorage:WaitForChild("Modules", 5):WaitForChild("Net", 5)
				local rfDungeonNPCNetworkFunction = net2 and net2:FindFirstChild("RF/DungeonNPCNetworkFunction")

				if rfDungeonNPCNetworkFunction then
					rfDungeonNPCNetworkFunction:InvokeServer("TeleportToDungeonHub", false)
				end
			end)

			task.wait(2.5)
			return
		end

		pcall(function()
			local commF = replicatedStorage:FindFirstChild("Remotes") and replicatedStorage.Remotes:FindFirstChild("CommF_")

			if commF then
				commF:InvokeServer("SetTeam", "Pirates")
			end
		end)

		task.wait(1)
	end,
	HandleDungeonHub = function()
		local v12 = nil
		local data = nil
		local data2 = nil
		local data3 = nil
		local v13 = nil
		local v14 = nil
		local position2 = nil
		local v15 = nil
		fn3()
		tbl5.SetMobStatus("Hub | " .. tbl.Role .. " | " .. tbl.ModeJoin .. " | " .. tbl.Difficulty)
		local v16 = fn19()
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			tbl.OnHubPad = false
			return
		end

		if tbl.ModeJoin == "single" or tbl.ModeJoin == "solo" then
			local tbl14 = {}
			local v17, v18, v19 = ipairs(tbl2.HubPads)
			local v20, v21, v22 = __i_miss_her_forgprep(v17, v18, v19)

			while true do
				local v23 = table.pack(v20(v21, v22))
				v22 = v23[1]

				if not (v22 ~= nil) then
					break
				else
					local v24 = v23[2]
					local v25 = v16 and v16:FindFirstChild(v24.padName)
					local attribute2 = v25 and v25:GetAttribute("Difficulty")
					local n7 = 0
					local flag = false
					local v26, v27, v28 = ipairs(players:GetPlayers())
					local v29, v30, v31 = __i_miss_her_forgprep(v26, v27, v28)

					while true do
						local v32 = table.pack(v29(v30, v31))
						v31 = v32[1]

						if not (v31 ~= nil) then
							break
						else
							local v33 = v32[2]
							local humanoidRootPart2 = v33.Character and v33.Character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart2 then
								local padDetectionRadius = tbl2.PadDetectionRadius

								if ((Vector2.new(humanoidRootPart2.Position.X, humanoidRootPart2.Position.Z) - Vector2.new(v24.center.X, v24.center.Z))).Magnitude <= padDetectionRadius then
									n7 += 1

									if v33 == localPlayer then
										flag = true
									end
								end
							end
						end
					end

					tbl14[v24.name] = {
						data = v24,
						count = n7,
						amIHere = flag,
						diff = attribute2 or "Normal",
					}
				end
			end

			if tbl.FoundPadName then
				local v23, v24, v25 = ipairs(tbl2.HubPads)
				local v26, v27, v28 = __i_miss_her_forgprep(v23, v24, v25)

				while true do
					local v29 = table.pack(v26(v27, v28))
					v28 = v29[1]

					if not (v28 ~= nil) then
						break
					else
						local v30 = v29[2]
						if v30.name == tbl.FoundPadName then
							v12 = v30
							break
						end
					end
				end

				if v12 then
					local v29 = v16 and v16:FindFirstChild(v12.padName)
					local attribute2 = v29 and v29:GetAttribute("Difficulty")
					local difficulty = tbl.Difficulty

					if attribute2 and attribute2 ~= difficulty and tbl14[v12.name].count > 1 then
						tbl5.SetFarmStatus("Status: Difficulty changed! Finding new pad...")
						tbl.FoundPadName = nil
						fn21(tbl2.HubWaitingSpot + tbl2.HubHeightOffset)
						task.wait(0.5)
						return
					end

					local v30 = tbl14[v12.name]

					if v30 then
						if not v30.amIHere then
							if not (v30.count >= 5) then
								fn21(v12.center + Vector3.new(0, 3.5, 0))
							else
								tbl5.SetFarmStatus("Status: Pad Full! Changing...")
								tbl.FoundPadName = nil
								task.wait(0.5)
							end
						else
							if not (((Vector2.new(humanoidRootPart.Position.X, humanoidRootPart.Position.Z) - Vector2.new(v12.center.X, v12.center.Z))).Magnitude > 3.5) then
								tbl7.WakeServerReplication(v29, v12.center)
							else
								fn21(v12.center + Vector3.new(0, 3.5, 0))
							end

							local count = v30.count
							local v31, v32, v33 = pairs(tbl14)
							local v34, v35, v36 = __i_miss_her_forgprep(v31, v32, v33)

							while true do
								local v37 = table.pack(v34(v35, v36))
								v36 = v37[1]

								if not (v36 ~= nil) then
									break
								else
									local v38 = v37[2]

									if v37[1] ~= tbl.FoundPadName and v38.count > 0 and v38.count < 5 then
										if v38.diff == difficulty and v38.count > count then
											count = v38.count
											data = v38.data
										end
									end
								end
							end

							if data then
								tbl5.SetFarmStatus("Status: Switching to more crowded pad...")
								tbl.FoundPadName = data.name
								fn21(data.center + Vector3.new(0, 3.5, 0))
								task.wait(0.5)
								return
							end

							tbl5.SetFarmStatus("Status: Secured! Waiting Start...")
							local dungeonSettingsChanged = v29 and v29:FindFirstChild("DungeonSettingsChanged")

							if dungeonSettingsChanged then
								if v29:GetAttribute("Difficulty") ~= difficulty then
									pcall(function()
										dungeonSettingsChanged:FireServer("Difficulty", difficulty)
									end)

									task.wait(0.2)
								end

								local lastPadStartTime = tbl.LastPadStartTime

								if tick() - lastPadStartTime > 3 then
									tbl.LastPadStartTime = tick()

									pcall(function()
										dungeonSettingsChanged:FireServer("Start")
									end)
								end
							end
						end
					end
				end
			end

			if not tbl.FoundPadName then
				local difficulty = tbl.Difficulty
				local n7 = 0
				local v23, v24, v25 = pairs(tbl14)
				local v26, v27, v28 = __i_miss_her_forgprep(v23, v24, v25)

				while true do
					local v29 = table.pack(v26(v27, v28))
					v28 = v29[1]

					if not (v28 ~= nil) then
						break
					else
						local v30 = v29[2]

						if not (v30.count > 0 and v30.count < 5 and v30.diff == difficulty) then
							if v30.count == 0 and not data3 then
								data3 = v30.data
							end
						elseif v30.count > n7 then
							n7 = v30.count
							data2 = v30.data
						end
					end
				end

				if not data2 then
					if not data3 then
						tbl5.SetFarmStatus("Status: Pads full! Waiting area...")
						fn21(tbl2.HubWaitingSpot + tbl2.HubHeightOffset)
					else
						tbl5.SetFarmStatus("Status: Entering " .. data3.name)
						tbl.FoundPadName = data3.name
						fn21(data3.center + Vector3.new(0, 3.5, 0))
						task.wait(0.5)
					end
				else
					tbl5.SetFarmStatus("Status: Entering " .. data2.name)
					tbl.FoundPadName = data2.name
					fn21(data2.center + Vector3.new(0, 3.5, 0))
					task.wait(0.5)
				end
			end

			return
		end

		local v17 = fn4()
		local n7 = 0
		local v18, v19, v20 = pairs(v17)
		local v21, v22, v23 = __i_miss_her_forgprep(v18, v19, v20)

		while true do
			local v24 = table.pack(v21(v22, v23))
			v23 = v24[1]

			if not (v23 ~= nil) then
				break
			else
				n7 += 1
			end
		end

		if n7 > 1 then
			local n8 = 0
			local n9 = 0
			local v24, v25, v26 = ipairs(players:GetPlayers())
			local v27, v28, v29 = __i_miss_her_forgprep(v24, v25, v26)

			while true do
				local v30 = table.pack(v27(v28, v29))
				v29 = v30[1]

				if not (v29 ~= nil) then
					break
				else
					local v31 = v30[2]

					if v17[string.lower(v31.Name)] then
						n8 += 1
						local humanoidRootPart2 = v31.Character and v31.Character:FindFirstChild("HumanoidRootPart")

						if not (not humanoidRootPart2 or not (((Vector2.new(humanoidRootPart2.Position.X, humanoidRootPart2.Position.Z) - Vector2.new(tbl2.HubWaitingSpot.X, tbl2.HubWaitingSpot.Z))).Magnitude <= 35)) then
							n9 += 1
						end
					end
				end
			end

			if n8 < n7 then
				tbl5.SetFarmStatus(string.format("Syncing Server (%d/%d in server)...", n8, n7))

				if ((Vector2.new(humanoidRootPart.Position.X, humanoidRootPart.Position.Z) - Vector2.new(tbl2.HubWaitingSpot.X, tbl2.HubWaitingSpot.Z))).Magnitude > 25 then
					fn21(tbl2.HubWaitingSpot + tbl2.HubHeightOffset)
				end

				if tbl.Role ~= "Leader" then
					local v30 = tbl6.GetLeaderServerInfo()

					if v30 and v30.PlaceId == n and v30.JobId ~= "" and v30.JobId ~= game.JobId then
						local lastTeleportTime = tbl.LastTeleportTime

						if tick() - lastTeleportTime > 6 then
							tbl.LastTeleportTime = tick()
							tbl5.SetFarmStatus("Joining Leader Server: " .. string.sub(v30.JobId, 1, 8))

							pcall(function()
								replicatedStorage:WaitForChild("__ServerBrowser", 3):InvokeServer("teleport", v30.JobId)
							end)
						end
					end
				end

				return
			end
		end

		if tbl.Role == "Member" and tbl.LeaderName ~= "" then
			local v24, v25, v26 = ipairs(players:GetPlayers())
			local v27, v28, v29 = __i_miss_her_forgprep(v24, v25, v26)

			while true do
				local v30 = table.pack(v27(v28, v29))
				v29 = v30[1]

				if not (v29 ~= nil) then
					break
				else
					local v31 = v30[2]
					local leaderName = tbl.LeaderName
					if string.lower(v31.Name) == leaderName then
						v13 = v31
						break
					end
				end
			end

			if v13 and v13.Character and v13.Character:FindFirstChild("HumanoidRootPart") then
				position2 = v13.Character.HumanoidRootPart.Position
				local v30, v31, v32 = ipairs(tbl2.HubPads)
				local v33, v34, v35 = __i_miss_her_forgprep(v30, v31, v32)

				while true do
					local v36 = table.pack(v33(v34, v35))
					v35 = v36[1]

					if not (v35 ~= nil) then
						break
					else
						local v37 = v36[2]
						local padDetectionRadius = tbl2.PadDetectionRadius
						if ((Vector2.new(position2.X, position2.Z) - Vector2.new(v37.center.X, v37.center.Z))).Magnitude <= padDetectionRadius then
							v14 = v37
							break
						end
					end
				end
			end

			if not v14 then
				local v30 = tbl6.GetLeaderServerInfo()

				if v30 and v30.JobId == game.JobId and v30.PadName ~= "" then
					local v31, v32, v33 = ipairs(tbl2.HubPads)
					local v34, v35, v36 = __i_miss_her_forgprep(v31, v32, v33)

					while true do
						local v37 = table.pack(v34(v35, v36))
						v36 = v37[1]

						if not (v36 ~= nil) then
							break
						else
							local v38 = v37[2]
							if v38.name == v30.PadName or v38.padName == v30.PadName then
								v14 = v38
								break
							end
						end
					end
				end
			end

			if not v14 then
				if not position2 then
					tbl.OnHubPad = false
					tbl5.SetFarmStatus("Waiting for Leader Character...")
				else
					tbl.FoundPadName = nil
					tbl5.SetFarmStatus("Waiting for Leader to pick Pad...")
					fn21(position2 + Vector3.new(2, 3, 2))
				end
			else
				tbl.FoundPadName = v14.name
				tbl5.SetFarmStatus("Following Leader into " .. v14.name)

				if not (((Vector2.new(humanoidRootPart.Position.X, humanoidRootPart.Position.Z) - Vector2.new(v14.center.X, v14.center.Z))).Magnitude > 3.5) then
					tbl7.WakeServerReplication(v16 and v16:FindFirstChild(v14.padName), v14.center)
				else
					fn21(v14.center + Vector3.new(0, 3.5, 0))
				end
			end

			return
		end

		if tbl.FoundPadName then
			local v24, v25, v26 = ipairs(tbl2.HubPads)
			local v27, v28, v29 = __i_miss_her_forgprep(v24, v25, v26)

			while true do
				local v30 = table.pack(v27(v28, v29))
				v29 = v30[1]

				if not (v29 ~= nil) then
					break
				else
					local v31 = v30[2]

					if v31.name == tbl.FoundPadName then
						local v32, v33 = fn20(v31.center)

						if not v32 then
							tbl.FoundPadName = nil
						else
							v15 = v31
						end

						break
					end
				end
			end
		end

		if not v15 then
			local v24, v25, v26 = ipairs(tbl2.HubPads)
			local v27, v28, v29 = __i_miss_her_forgprep(v24, v25, v26)

			while true do
				local v30 = table.pack(v27(v28, v29))
				v29 = v30[1]

				if not (v29 ~= nil) then
					break
				else
					local v31 = v30[2]
					local v32, v33 = fn20(v31.center)

					if v32 and v33 == 0 then
						v15 = v31
						tbl.FoundPadName = v31.name
						tbl6.TriggerUrgentSync()
						break
					end
				end
			end
		end

		if not v15 then
			tbl5.SetFarmStatus("All Pads Busy -> Waiting at Spot")
			fn21(tbl2.HubWaitingSpot + tbl2.HubHeightOffset)
			return
		end

		local v24 = v16 and v16:FindFirstChild(v15.padName)

		if ((Vector2.new(humanoidRootPart.Position.X, humanoidRootPart.Position.Z) - Vector2.new(v15.center.X, v15.center.Z))).Magnitude > 3.5 then
			tbl5.SetFarmStatus("Moving to " .. v15.name)
			fn21(v15.center + Vector3.new(0, 3.5, 0))
			return
		end

		tbl7.WakeServerReplication(v24, v15.center)
		local dungeonSettingsChanged = v24 and v24:FindFirstChild("DungeonSettingsChanged")

		if v24 and dungeonSettingsChanged then
			local difficulty = tbl.Difficulty

			if v24:GetAttribute("Difficulty") ~= difficulty then
				tbl5.SetFarmStatus("Setting Difficulty: " .. tbl.Difficulty)

				pcall(function()
					dungeonSettingsChanged:FireServer("Difficulty", tbl.Difficulty)
				end)

				task.wait(0.3)
				return
			end

			local v25, v26 = fn20(v15.center)

			if not v25 then
				tbl.FoundPadName = nil
				tbl.OnHubPad = false
				return
			end

			local n8 = n7 > 1 and math.min(n7, #players:GetPlayers()) or 1
			local flag = v26 >= n8
			local flag2 = flag

			if flag then
				local lastPadStartTime = tbl.LastPadStartTime
				flag2 = tick() - lastPadStartTime > 4
			end

			if not flag2 then
				tbl5.SetFarmStatus(string.format("Waiting Team on Pad (%d/%d)", v26, n8))
			else
				tbl.LastPadStartTime = tick()
				tbl5.SetFarmStatus("Starting Dungeon (" .. v15.name .. ")")

				pcall(function()
					dungeonSettingsChanged:FireServer("Start")
				end)
			end
		end
	end,
	FindNearestExitPortal = function()
		local v12 = nil
		local map = workspace_:FindFirstChild("Map")
		local dungeon = map and map:FindFirstChild("Dungeon")
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not dungeon or not humanoidRootPart then
			return nil
		end
		local n7 = tbl.CurrentRoom == 15 and 2600 or 1200
		local huge = math.huge
		local v13, v14, v15 = ipairs(dungeon:GetChildren())
		local v16, v17, v18 = __i_miss_her_forgprep(v13, v14, v15)

		while true do
			local v19 = table.pack(v16(v17, v18))
			v18 = v19[1]

			if not (v18 ~= nil) then
				break
			else
				local v20 = v19[2]

				if tonumber(v20.Name) then
					local exitTeleporter = v20:FindFirstChild("ExitTeleporter")

					if exitTeleporter then
						local root = exitTeleporter:FindFirstChild("Root") or exitTeleporter:FindFirstChildWhichIsA("BasePart")

						if root then
							local magnitude = ((humanoidRootPart.Position - root.Position)).Magnitude

							if magnitude < huge and magnitude <= n7 then
								huge = magnitude
								v12 = root
							end
						end
					end
				end
			end
		end

		return v12
	end,
	SelectAssignedMob = function(arg165_1, arg165_2)
		local v12 = arg165_1
		local v13 = arg165_2
		local v14 = nil
		local wideScanRange = tbl.WideScan and tbl2.WideScanRange or tbl2.NormalScanRange
		local tbl14 = {}
		local tbl15 = {}
		local tbl16 = {}
		local tbl17 = {}
		local v15, v16, v17 = ipairs(v12:GetChildren())
		local v18, v19, v20 = __i_miss_her_forgprep(v15, v16, v17)

		while true do
			local v21 = table.pack(v18(v19, v20))
			v20 = v21[1]

			if not (v20 ~= nil) then
				break
			else
				local v22 = v21[2]

				if v22:IsA("Model") and not tbl2.IgnoredMobs[v22.Name] and not fn2(v22.Name) then
					local humanoidRootPart = v22:FindFirstChild("HumanoidRootPart") or v22.PrimaryPart
					local humanoid = v22:FindFirstChildOfClass("Humanoid")

					if not (not (humanoidRootPart and humanoid and tbl9.EnsureNotGhost(v22, humanoidRootPart, humanoid)) or not (((humanoidRootPart.Position - v13.Position)).Magnitude <= wideScanRange)) then
						if not (v22.Name == "PropHitboxPlaceholder") then
							table.insert(tbl17, v22)
							local killAura = getgenv().Config and getgenv().Config["Kill Aura"]

							if killAura and killAura.Enabled == true then
								if not (humanoid.Health / (humanoid.MaxHealth > 0 and humanoid.MaxHealth or 100) > (tonumber(killAura["LowHP%"]) or 25) / 100) then
									table.insert(tbl16, v22)

									if not tbl.IsBossRoom then
										tbl9.KillAuraMob(v22, humanoidRootPart, humanoid)
									end
								else
									table.insert(tbl15, v22)
								end
							end
						else
							table.insert(tbl14, v22)
						end
					end
				end
			end
		end

		local killAura = getgenv().Config and getgenv().Config["Kill Aura"]
		local flag = killAura and killAura.Enabled == true
		tbl.AliveMobsCount = #tbl17 + #tbl14
		tbl.HasHighHpMobs = flag and not tbl.IsBossRoom and #tbl15 > 0
		local flag2 = #tbl14 > 0
		local flag3 = flag2

		if flag2 then
			flag3 = tbl.CurrentRoom == 10 or tbl.CurrentRoom == 15 or tbl.CurrentRoom == 20 or #tbl17 == 0
		end

		if flag3 then
			return tbl14[1]
		end

		if tbl.IsBossRoom then
			local n7 = -1
			local v21, v22, v23 = ipairs(tbl17)
			local v24, v25, v26 = __i_miss_her_forgprep(v21, v22, v23)

			while true do
				local v27 = table.pack(v24(v25, v26))
				v26 = v27[1]

				if not (v26 ~= nil) then
					break
				else
					local v28 = v27[2]
					local humanoid = v28:FindFirstChildOfClass("Humanoid")

					if humanoid and humanoid.MaxHealth > n7 then
						n7 = humanoid.MaxHealth
						v14 = v28
					end
				end
			end

			return v14 or tbl14[1]
		end

		local v21 = tbl17

		if flag and not tbl.IsBossRoom then
			if not (#tbl15 > 0) then
				v21 = tbl16
			else
				v21 = tbl15
			end
		end

		if #v21 == 0 then
			return tbl14[1]
		end

		table.sort(v21, function(arg166_1, arg166_2)
			local v22 = arg166_2
			local humanoidRootPart = arg166_1:FindFirstChild("HumanoidRootPart")
			local humanoidRootPart2 = v22:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart or not humanoidRootPart2 then
				return false
			end
			local floor = math.floor
			local n7 = humanoidRootPart.Position.Z / 15
			local n8 = math.floor(humanoidRootPart.Position.X / 15)
			local v23 = floor(n7)
			local floor2 = math.floor
			local n9 = humanoidRootPart2.Position.Z / 15
			local n10 = math.floor(humanoidRootPart2.Position.X / 15)
			local v24 = floor2(n9)
			if not (n8 ~= n10) then
				return v23 < v24
			end
			return n8 < n10
		end)

		local v22, v23 = tbl6.GetActiveRoomTeammates()
		local n7 = math.max(1, #v22)

		if n7 > 1 then
			local tbl18 = {}
			local tbl19 = {}
			local v24, v25, v26 = ipairs(v21)
			local v27, v28, v29 = __i_miss_her_forgprep(v24, v25, v26)

			while true do
				local v30 = table.pack(v27(v28, v29))
				v29 = v30[1]

				if not (v29 ~= nil) then
					break
				else
					local v31 = v30[1]
					local v32 = v30[2]

					if not tbl9.IsClaimedByOther(v32) then
						table.insert(tbl19, v32)

						if (v31 - 1) % n7 == v23 - 1 then
							table.insert(tbl18, v32)
						end
					end
				end
			end

			if #tbl18 > 0 then
				local v30 = tbl18[1]
				local huge = math.huge
				local v31, v32, v33 = ipairs(tbl18)
				local v34, v35, v36 = __i_miss_her_forgprep(v31, v32, v33)

				while true do
					local v37 = table.pack(v34(v35, v36))
					v36 = v37[1]

					if not (v36 ~= nil) then
						break
					else
						local v38 = v37[2]
						local magnitude = ((v38.HumanoidRootPart.Position - v13.Position)).Magnitude

						if magnitude < huge then
							huge = magnitude
							v30 = v38
						end
					end
				end

				return v30
			end

			if #tbl19 > 0 then
				local v30 = tbl19[1]
				local huge = math.huge
				local v31, v32, v33 = ipairs(tbl19)
				local v34, v35, v36 = __i_miss_her_forgprep(v31, v32, v33)

				while true do
					local v37 = table.pack(v34(v35, v36))
					v36 = v37[1]

					if not (v36 ~= nil) then
						break
					else
						local v38 = v37[2]
						local magnitude = ((v38.HumanoidRootPart.Position - v13.Position)).Magnitude

						if magnitude < huge then
							huge = magnitude
							v30 = v38
						end
					end
				end

				return v30
			end
		end

		local v24 = v21[1]
		local huge = math.huge
		local v25, v26, v27 = ipairs(v21)
		local v28, v29, v30 = __i_miss_her_forgprep(v25, v26, v27)

		while true do
			local v31 = table.pack(v28(v29, v30))
			v30 = v31[1]

			if not (v30 ~= nil) then
				break
			else
				local v32 = v31[2]
				local magnitude = ((v32.HumanoidRootPart.Position - v13.Position)).Magnitude

				if magnitude < huge then
					huge = magnitude
					v24 = v32
				end
			end
		end

		return v24
	end,
}

local n7 = 30
local now = tick()

local function fn22(arg167_1)
	local v12 = arg167_1
	local str7 = (tbl.IsBossRoom or tbl2.BossLevels[tbl.CurrentRoom] == true) and tbl.InstantKillBoss and "Blox Fruit"
	local toolTip = str7

	if not str7 then
		toolTip = tbl.ToolTip or "Sword"
	end

	local v13 = toolTip
	local n8 = 30

	if not (v13 == "Blox Fruit") then
		if v13 == "Gun" then
			n8 = 85
		end
	else
		n8 = 4.5
	end

	if tbl.IsBossRoom then
		return v12.Position + Vector3.new(0, v13 == "Blox Fruit" and n8 or n8 + 8, 0)
	end

	if tick() - now > 0.45 then
		now = tick()
		n7 = (n7 + 75) % 360
	end

	local v14 = math.rad(n7)
	local n9 = v13 == "Blox Fruit" and 3.5 or 18
	return v12.Position + Vector3.new(math.cos(v14) * n9, n8, math.sin(v14) * n9)
end

local tbl15 = { normal = 15, hard = 20, challenge = 100 }
local n8 = 0

local function fn23(arg168_1)
	arg168_1:FireServer()
end

local function fn24()
	local dungeonShared = replicatedStorage:FindFirstChild("DungeonShared")
	local returnToHub = dungeonShared and dungeonShared:FindFirstChild("ReturnToHub")
	if not returnToHub or not returnToHub:IsA("RemoteEvent") then
		return false
	end
	local v12 = tbl15[string.lower(tostring(tbl.Difficulty or ""))]
	local playerGui = localPlayer:FindFirstChild("PlayerGui")
	local flag = playerGui and playerGui:FindFirstChild("ReturningToHubShortly") ~= nil
	local flag2 = returnToHub:GetAttribute("Timer") ~= nil
	if not (flag or flag2 or v12 and tbl.CurrentRoom >= v12) then
		return false
	end
	tbl5.SetFarmStatus(string.format("Floor %d Completed -> Skipping Return Timer", tbl.CurrentRoom))
	tbl5.SetMobStatus("Skipping to Hub...")
	local now2 = tick()

	if now2 - n8 >= 1.5 then
		n8 = now2
		pcall(fn23, returnToHub)
	end

	return true
end

tbl14.HandleInDungeon = function()
	tbl.OnHubPad = false
	local character = localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")

	if not character or not humanoidRootPart or not humanoid or humanoid.Health <= 0 then
		tbl.FindingNextFloor = false
		tbl.HasHighHpMobs = false
		tbl5.SetFarmStatus("Waiting for Character Respawn...")
		return
	end

	if fn24() then
		task.wait(0.5)
		return
	end

	if tbl.CurrentRoom >= tbl.MaxRoom then
		tbl5.SetFarmStatus("Room " .. tostring(tbl.MaxRoom) .. " Reached -> Returning to Hub")
		tbl5.SetMobStatus(tbl.StopMessage)
		local dungeonShared = replicatedStorage:FindFirstChild("DungeonShared")
		local returnToHub = dungeonShared and dungeonShared:FindFirstChild("ReturnToHub")

		if returnToHub then
			pcall(fn23, returnToHub)
		end

		task.wait(1.5)
		return
	end

	if tbl.CurrentRoom > 0 and tbl.CurrentRoom < tbl.MaxSpawnedRoom then
		tbl.FindingNextFloor = true
		tbl.HasHighHpMobs = false
		local v12 = tbl14.FindNearestExitPortal()

		if v12 then
			tbl5.SetFarmStatus(string.format("Room %d -> Flying to Portal (Next: %d)", tbl.CurrentRoom, tbl.MaxSpawnedRoom))
			tbl5.SetMobStatus("Moving to Exit Portal")
			local tweenSpeed = tbl2.TweenSpeed
			tbl7.FlyTo(CFrame.new(v12.Position + Vector3.new(0, 3, 0)), tweenSpeed)

			pcall(function()
				if typeof(firetouchinterest) == "function" and ((humanoidRootPart.Position - v12.Position)).Magnitude <= 25 then
					firetouchinterest(v12, humanoidRootPart, 0)
					task.wait(0.05)
					firetouchinterest(v12, humanoidRootPart, 1)
				end
			end)

			return
		end
	end

	local enemies = workspace_:FindFirstChild("Enemies")
	local v12 = enemies and tbl14.SelectAssignedMob(enemies, humanoidRootPart) or nil

	if v12 then
		tbl.FindingNextFloor = false
		tbl.ClearPhaseStart = 0
		local humanoidRootPart2 = v12:FindFirstChild("HumanoidRootPart") or v12.PrimaryPart
		local humanoid2 = v12:FindFirstChildOfClass("Humanoid")

		if humanoidRootPart2 and humanoid2 and humanoid2.Health > 0 then
			local v13 = tbl9.GetMobId(v12)
			tbl.CurrentTargetMob = v12
			tbl.CurrentTargetMobId = v13
			tbl.CurrentTargetMobName = v12.Name
			tbl.CurrentTargetMobPos = humanoidRootPart2.Position
			tbl9.BringAroundTarget(v12)
			local v14 = fn22(humanoidRootPart2)
			local tweenSpeed = tbl2.TweenSpeed
			tbl7.FlyTo(CFrame.new(v14), tweenSpeed)
			local instantKillBoss = tbl.InstantKillBoss
			local isBossRoom = instantKillBoss

			if instantKillBoss then
				isBossRoom = tbl.IsBossRoom or tbl2.BossLevels[tbl.CurrentRoom] or tbl2.OneShotLevels[tbl.CurrentRoom]
			end

			if isBossRoom then
				tbl10.TryOneShotBoss(v12)
			end

			local n9 = math.floor(humanoid2.Health / math.max(1, humanoid2.MaxHealth) * 100)
			tbl5.SetFarmStatus(string.format("Clearing Floor %d%s (%d Mobs)", tbl.CurrentRoom, tbl.IsBossRoom and " [BOSS]" or "", tbl.AliveMobsCount))
			tbl5.SetMobStatus(string.format("%s (%d%% HP)", v12.Name, n9))
			return
		end
	end

	tbl.CurrentTargetMob = nil
	tbl.CurrentTargetMobId = ""
	tbl.CurrentTargetMobName = ""
	tbl.CurrentTargetMobPos = nil
	tbl.AliveMobsCount = 0
	local enterRoomTime = tbl.EnterRoomTime
	local n9 = tick() - enterRoomTime

	if n9 < tbl2.EnterRoomWaitTime then
		tbl.FindingNextFloor = false
		tbl7.EnsureFlyVelocity()
		tbl5.SetFarmStatus(string.format("Floor %d -> Waiting Mobs (%.1fs)", tbl.CurrentRoom, tbl2.EnterRoomWaitTime - n9))
		tbl5.SetMobStatus("Spawning...")
		return
	end

	tbl.FindingNextFloor = true

	if not (tbl.ClearPhaseStart == 0) then
		local flag = not tbl.WideScan
		local flag2 = flag

		if flag then
			local clearPhaseStart = tbl.ClearPhaseStart
			local wideScanTrigger = tbl2.WideScanTrigger
			flag2 = tick() - clearPhaseStart >= wideScanTrigger
		end

		if flag2 then
			tbl.WideScan = true
		end
	else
		tbl.ClearPhaseStart = tick()
	end

	local v13 = tbl14.FindNearestExitPortal()

	if not v13 then
		tbl5.SetFarmStatus(string.format("Floor %d Cleared -> Waiting Next Portal", tbl.CurrentRoom))
		tbl5.SetMobStatus("Selecting Card / Waiting")
	else
		tbl5.SetFarmStatus(string.format("Floor %d Cleared -> Flying to Exit", tbl.CurrentRoom))
		tbl5.SetMobStatus("Transitioning Floor")
		local tweenSpeed = tbl2.TweenSpeed
		tbl7.FlyTo(CFrame.new(v13.Position + Vector3.new(0, 3, 0)), tweenSpeed)

		pcall(function()
			if typeof(firetouchinterest) == "function" and ((humanoidRootPart.Position - v13.Position)).Magnitude <= 25 then
				firetouchinterest(v13, humanoidRootPart, 0)
				task.wait(0.05)
				firetouchinterest(v13, humanoidRootPart, 1)
			end
		end)
	end
end

task.spawn(function()
	while tbl.Running do
		local ok, result = pcall(function()
			local v12 = tbl14.DetectLocationAndRoom()

			if not (v12 == "NormalSea") then
				if not (v12 == "DungeonHub") then
					if v12 == "InDungeon" then
						tbl14.HandleInDungeon()
					end
				else
					tbl14.HandleDungeonHub()
				end
			else
				tbl14.HandleNormalSea()
			end
		end)

		if not ok then
			warn("[i miss her Kaitun Dungeon Error]:", result)
		end

		task.wait(0.12)
	end
end)

