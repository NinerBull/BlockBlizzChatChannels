--[[
===================================================
Block Blizzard Chat Channels
https://github.com/NinerBull/BlockBlizzChatChannels
===================================================
]]--

local _, L = ...;

local BlockBlizzChatChannels_Frame = CreateFrame("Frame")

-- Need to know when the player joins/leaves a channel so we can /leave the channels we don't want to be in.
BlockBlizzChatChannels_Frame:RegisterEvent("CHANNEL_UI_UPDATE")
BlockBlizzChatChannels_Frame:RegisterEvent("ADDON_LOADED")

BlockBlizzChatChannels_Frame.TextName = FRIENDLY_STATUS_COLOR:WrapTextInColorCode("<" ..  L.BLOCKBLIZZ_ADDONNAME_SHORT .. ">")
BlockBlizzChatChannels_Frame.TextSlash = FRIENDLY_STATUS_COLOR:WrapTextInColorCode("/blockchatchannels")

function BlockBlizzChatChannels_Frame.OnSettingChanged(_, setting, value)
	local variable = setting:GetVariable()
	BlockBlizzChatChannelsData[variable] = value
	BlockBlizzChatChannels_Frame.CheckForChatBlock()
end

function BlockBlizzChatChannels_Frame:GetInterfaceVersion()
	local thisInterface, _, _ = select(4, GetBuildInfo())
	return thisInterface
end


BlockBlizzChatChannels_Frame.ChatChannelNames = {}


-- https://wago.tools/db2/ChatChannels

if (WOW_PROJECT_ID == WOW_PROJECT_MAINLINE) then -- Retail

	BlockBlizzChatChannels_Frame.ChatChannelNames.General = C_ChatInfo.GetChannelShortcutForChannelID(1)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Trade = C_ChatInfo.GetChannelShortcutForChannelID(2)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Services = C_ChatInfo.GetChannelShortcutForChannelID(42)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense = C_ChatInfo.GetChannelShortcutForChannelID(22)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup = C_ChatInfo.GetChannelShortcutForChannelID(26)
	
elseif (WOW_PROJECT_ID == WOW_PROJECT_CAMELOT) then --  Forever

	BlockBlizzChatChannels_Frame.ChatChannelNames.General = C_ChatInfo.GetChannelShortcutForChannelID(1)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Trade = C_ChatInfo.GetChannelShortcutForChannelID(2)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Services = C_ChatInfo.GetChannelShortcutForChannelID(42)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense = C_ChatInfo.GetChannelShortcutForChannelID(22)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup = C_ChatInfo.GetChannelShortcutForChannelID(26)
	BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal = C_ChatInfo.GetChannelShortcutForChannelID(46)
	BlockBlizzChatChannels_Frame.ChatChannelNames.OOC = C_ChatInfo.GetChannelShortcutForChannelID(47)

elseif (WOW_PROJECT_ID == WOW_PROJECT_MISTS_CLASSIC) then

	BlockBlizzChatChannels_Frame.ChatChannelNames.General = C_ChatInfo.GetChannelShortcutForChannelID(1)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Trade = C_ChatInfo.GetChannelShortcutForChannelID(2)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense = C_ChatInfo.GetChannelShortcutForChannelID(22)
	BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense = C_ChatInfo.GetChannelShortcutForChannelID(23)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup = C_ChatInfo.GetChannelShortcutForChannelID(26)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Services = C_ChatInfo.GetChannelShortcutForChannelID(45)

elseif (WOW_PROJECT_ID == WOW_PROJECT_WRATH_CLASSIC) then --Wrath

	BlockBlizzChatChannels_Frame.ChatChannelNames.General = C_ChatInfo.GetChannelShortcutForChannelID(1)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Trade = C_ChatInfo.GetChannelShortcutForChannelID(2)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense = C_ChatInfo.GetChannelShortcutForChannelID(22)
	BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense = C_ChatInfo.GetChannelShortcutForChannelID(23)
	BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment = C_ChatInfo.GetChannelShortcutForChannelID(25)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup = C_ChatInfo.GetChannelShortcutForChannelID(26)
	
elseif (WOW_PROJECT_ID == WOW_PROJECT_BURNING_CRUSADE_CLASSIC) then --TBC

	BlockBlizzChatChannels_Frame.ChatChannelNames.General = C_ChatInfo.GetChannelShortcutForChannelID(1)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Trade = C_ChatInfo.GetChannelShortcutForChannelID(2)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Services = C_ChatInfo.GetChannelShortcutForChannelID(45)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense = C_ChatInfo.GetChannelShortcutForChannelID(22)
	BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense = C_ChatInfo.GetChannelShortcutForChannelID(23)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup = C_ChatInfo.GetChannelShortcutForChannelID(24)
	BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths = C_ChatInfo.GetChannelShortcutForChannelID(44)
	BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment = C_ChatInfo.GetChannelShortcutForChannelID(25)

elseif (WOW_PROJECT_ID == WOW_PROJECT_CLASSIC) then --Era

	BlockBlizzChatChannels_Frame.ChatChannelNames.General = C_ChatInfo.GetChannelShortcutForChannelID(1)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Trade = C_ChatInfo.GetChannelShortcutForChannelID(2)
	BlockBlizzChatChannels_Frame.ChatChannelNames.Services = C_ChatInfo.GetChannelShortcutForChannelID(45)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense = C_ChatInfo.GetChannelShortcutForChannelID(22)
	BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense = C_ChatInfo.GetChannelShortcutForChannelID(23)
	BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup = C_ChatInfo.GetChannelShortcutForChannelID(24)
	BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths = C_ChatInfo.GetChannelShortcutForChannelID(44)
	BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment = C_ChatInfo.GetChannelShortcutForChannelID(25)

end


BlockBlizzChatChannels_Frame:SetScript("OnEvent", function(self, event, arg1, arg2)

	if (event == "ADDON_LOADED" and arg1 == "BlockBlizzChatChannels") then
		
		
		-- Create options table and write in chat
		if (type(BlockBlizzChatChannelsData) ~= "table") then
			BlockBlizzChatChannelsData = {}
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_FIRSTIME, BlockBlizzChatChannels_Frame.TextSlash))
		end

		-- Using the new style of options menu for this!
		local category, layout = Settings.RegisterVerticalLayoutCategory(L.BLOCKBLIZZ_ADDONNAME)
		
		BlockBlizzChatChannels_Frame.OptionsPanelFrameCategoryID = category:GetID()

		do
			layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L.BLOCKBLIZZ_OPT_TITLE, L.BLOCKBLIZZ_OPT_TITLE_DESC));
		end


		if (BlockBlizzChatChannels_Frame.ChatChannelNames.General) then
			local variable = "BlockGeneral"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.General)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.General)
			local defaultValue = false
			local setting = nil
		
			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
		
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)

		end


		if (BlockBlizzChatChannels_Frame.ChatChannelNames.Trade) then
			local variable = "BlockTrade"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Trade)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.Trade)
			local defaultValue = false
			local setting = nil

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
		
		
		if (BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal) then
			local variable = "BlockTradeLocal"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal)
			local defaultValue = false
			local setting = nil

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end


		if (BlockBlizzChatChannels_Frame.ChatChannelNames.Services) then
			local variable = "BlockServices"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Services)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.Services)
			local defaultValue = false
			local setting = nil
			
			if (WOW_PROJECT_ID == WOW_PROJECT_MAINLINE) then
				defaultValue = true
			end

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
		
		
		if (BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense) then
			local variable = "BlockLocalDefense"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense)
			local defaultValue = false
			local setting = nil

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
		
		
		if (BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense) then
			local variable = "BlockWorldDefense"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense)
			local defaultValue = false
			local setting = nil

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
		
		
		if (BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup) then
			local variable = "BlockLookingForGroup"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup)
			local defaultValue = false
			local setting = nil


			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
		
		
		if (BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment) then
			local variable = "BlockGuildRecruitment"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment)
			local defaultValue = false
			local setting = nil
			

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
			
			
		if (BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths) then
			local variable = "BlockHardcoreDeaths"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths)
			local defaultValue = false
			local setting = nil
			

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
		
		
		if (BlockBlizzChatChannels_Frame.ChatChannelNames.OOC) then
			local variable = "BlockOOC"
			local name =  string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.OOC)
			local tooltip = string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_DESC, BlockBlizzChatChannels_Frame.ChatChannelNames.OOC)
			local defaultValue = false
			local setting = nil
			

			setting = Settings.RegisterAddOnSetting(category, variable, variable, BlockBlizzChatChannelsData, type(defaultValue), name, (BlockBlizzChatChannelsData[variable] or defaultValue))
			
			
			Settings.SetOnValueChangedCallback(variable, BlockBlizzChatChannels_Frame.OnSettingChanged)
			
			Settings.CreateCheckbox(category, setting, tooltip)
		end
		

		
		
		do
			layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L.BLOCKBLIZZ_OPT_REJOIN_TITLE));
		end
		
		
		-- Join button will try to join all the channels below. It'll auto kick us out of channels we don't wanna be in.
		do
			local function OnButtonClick()
			
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.General) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.General)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.General)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.General) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.Trade) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.Trade)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Trade)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Trade) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.Services) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.Services)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Services)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Services) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment) -- 12.0.0
					end
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths) -- 12.0.0
					end				
				end
				
				if (BlockBlizzChatChannels_Frame.ChatChannelNames.OOC) then
					JoinPermanentChannel(BlockBlizzChatChannels_Frame.ChatChannelNames.OOC)
					if (ChatFrame_AddChannel) then
						ChatFrame_AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.OOC)
					else
						ChatFrameMixin.AddChannel(DEFAULT_CHAT_FRAME, BlockBlizzChatChannels_Frame.ChatChannelNames.OOC) -- 12.0.0
					end				
				end
				
								
				BlockBlizzChatChannels_Frame.CheckForChatBlock()
				print(BlockBlizzChatChannels_Frame.TextName .. " " .. L.BLOCKBLIZZ_OPT_REJOIN_CHATOUTPUT)
			end

			local addSearchTags = true;
			local initializer = CreateSettingsButtonInitializer(L.BLOCKBLIZZ_OPT_REJOIN_BUTTON, L.BLOCKBLIZZ_OPT_REJOIN_BUTTON_SHORT, OnButtonClick, BLOCKBLIZZ_OPT_REJOIN_BUTTON_DESC, addSearchTags);
			layout:AddInitializer(initializer);
		end

		Settings.RegisterAddOnCategory(category)
		
		SLASH_BLOCKBLIZZCHATCHANNELS1 = "/blockblizzchatchannels"
		SLASH_BLOCKBLIZZCHATCHANNELS2 = "/blockchatchannels"
		function SlashCmdList.BLOCKBLIZZCHATCHANNELS(msg)
			Settings.OpenToCategory(BlockBlizzChatChannels_Frame.OptionsPanelFrameCategoryID)
		end
		
	end
	
	-- Remove player from channels if they're blocked
	if (event == "CHANNEL_UI_UPDATE") then
		BlockBlizzChatChannels_Frame.CheckForChatBlock()
	end
			
end)

function BlockBlizzChatChannels_Frame:CheckForChatBlock()

	if (C_ChatInfo and C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown()) then
		return
	end
	
	if (IsInInstance()) then
		return
	end

	if (BlockBlizzChatChannels_Frame.ChatChannelNames.General and BlockBlizzChatChannelsData["BlockGeneral"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.General))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.General)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.General, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
	
	if (BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense and BlockBlizzChatChannelsData["BlockLocalDefense"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
	
	if (BlockBlizzChatChannels_Frame.ChatChannelNames.Trade and BlockBlizzChatChannelsData["BlockTrade"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.Trade))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.Trade)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.Trade, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
	
	if (BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal and BlockBlizzChatChannelsData["BlockTradeLocal"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
	
	if (BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup and BlockBlizzChatChannelsData["BlockLookingForGroup"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
	
	if (BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense and BlockBlizzChatChannelsData["BlockWorldDefense"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end

	if (BlockBlizzChatChannels_Frame.ChatChannelNames.Services and BlockBlizzChatChannelsData["BlockServices"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.Services))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.Services)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.Services, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end

	if (BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment and BlockBlizzChatChannelsData["BlockGuildRecruitment"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.GuildRecruitment, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
		
	if (BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths and BlockBlizzChatChannelsData["BlockHardcoreDeaths"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.HardcoreDeaths, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
	
	if (BlockBlizzChatChannels_Frame.ChatChannelNames.OOC and BlockBlizzChatChannelsData["BlockOOC"] == true) then
		if (GetChannelName((GetChannelName(BlockBlizzChatChannels_Frame.ChatChannelNames.OOC))) > 0) then
			LeaveChannelByName(BlockBlizzChatChannels_Frame.ChatChannelNames.OOC)
			print(BlockBlizzChatChannels_Frame.TextName .. " " ..  string.format(L.BLOCKBLIZZ_LEAVING_CHANNEL, BlockBlizzChatChannels_Frame.ChatChannelNames.OOC, BlockBlizzChatChannels_Frame.TextSlash))
		end
	end
	
end


-- For use in the Addon Compartment Tooltip
function BlockBlizzChatChannels_Frame:IsChatBlockActive(thisChannel)
	if (BlockBlizzChatChannelsData[thisChannel] == true) then
		return("|TInterface\\RaidFrame\\ReadyCheck-Ready:0|t")
	else
		return("|TInterface\\RaidFrame\\ReadyCheck-NotReady:0|t")
	end	
end



--Addon Compartment
if (AddonCompartmentFrame) then

	AddonCompartmentFrame:RegisterAddon({
		text = C_AddOns.GetAddOnMetadata("BlockBlizzChatChannels", "Title"),
		icon = C_AddOns.GetAddOnMetadata("BlockBlizzChatChannels", "IconTexture"),
		notCheckable = true,
		
		func = function(button)
			Settings.OpenToCategory(BlockBlizzChatChannels_Frame.OptionsPanelFrameCategoryID)
		end,
		
		funcOnEnter = function(button)
			if (not BlockBlizzChatChannels_Frame.Tooltip) then
				BlockBlizzChatChannels_Frame.Tooltip = CreateFrame("GameTooltip", "BlockBlizzChatChannels_Frame.Tooltip_Compartment", UIParent, "GameTooltipTemplate")
			end
			
			local classColorString = C_ClassColor.GetClassColor(UnitClass("player")) or NORMAL_FONT_COLOR
			
			BlockBlizzChatChannels_Frame.Tooltip:SetOwner(button, "ANCHOR_LEFT");
			BlockBlizzChatChannels_Frame.Tooltip:SetText(L.BLOCKBLIZZ_ADDONNAME_SHORT)
			
			BlockBlizzChatChannels_Frame.Tooltip:AddLine(" ")
			BlockBlizzChatChannels_Frame.Tooltip:AddLine(L.BLOCKBLIZZ_ADCOM_CURRENT,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			BlockBlizzChatChannels_Frame.Tooltip:AddLine(" ")
			
			if (BlockBlizzChatChannels_Frame.ChatChannelNames.General) then
				BlockBlizzChatChannels_Frame.Tooltip:AddDoubleLine(string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.General) .. ":", BlockBlizzChatChannels_Frame:IsChatBlockActive("BlockGeneral"), nil, nil, nil,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			end
			
			if (BlockBlizzChatChannels_Frame.ChatChannelNames.Trade) then
				BlockBlizzChatChannels_Frame.Tooltip:AddDoubleLine(string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Trade) .. ":", BlockBlizzChatChannels_Frame:IsChatBlockActive("BlockTrade"), nil, nil, nil,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			end
			
			if (BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal) then
				BlockBlizzChatChannels_Frame.Tooltip:AddDoubleLine(string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.TradeLocal) .. ":", BlockBlizzChatChannels_Frame:IsChatBlockActive("BlockTradeLocal"), nil, nil, nil,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			end
			
			if (BlockBlizzChatChannels_Frame.ChatChannelNames.Services) then
				BlockBlizzChatChannels_Frame.Tooltip:AddDoubleLine(string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.Services) .. ":", BlockBlizzChatChannels_Frame:IsChatBlockActive("BlockServices"), nil, nil, nil,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			end
			
			if (BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense) then
			BlockBlizzChatChannels_Frame.Tooltip:AddDoubleLine(string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LocalDefense) .. ":", BlockBlizzChatChannels_Frame:IsChatBlockActive("BlockLocalDefense"), nil, nil, nil,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			end
			
			if (BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense) then
				BlockBlizzChatChannels_Frame.Tooltip:AddDoubleLine(string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.WorldDefense) .. ":", BlockBlizzChatChannels_Frame:IsChatBlockActive("BlockWorldDefense"), nil, nil, nil,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			end
			
			if (BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup) then
				BlockBlizzChatChannels_Frame.Tooltip:AddDoubleLine(string.format(L.BLOCKBLIZZ_OPT_CHECKBOX_NAME, BlockBlizzChatChannels_Frame.ChatChannelNames.LookingForGroup) .. ":", BlockBlizzChatChannels_Frame:IsChatBlockActive("BlockLookingForGroup"), nil, nil, nil,  WHITE_FONT_COLOR.r, WHITE_FONT_COLOR.g, WHITE_FONT_COLOR.b)
			end
			
			BlockBlizzChatChannels_Frame.Tooltip:AddLine(" ")
			BlockBlizzChatChannels_Frame.Tooltip:AddLine(L.BLOCKBLIZZ_ADCOM_CHANGE,  GREEN_FONT_COLOR.r, GREEN_FONT_COLOR.g, GREEN_FONT_COLOR.b)
			
			BlockBlizzChatChannels_Frame.Tooltip:Show()
		end,
		
		funcOnLeave = function(button)
			BlockBlizzChatChannels_Frame.Tooltip:Hide()
		end,
	})

end
