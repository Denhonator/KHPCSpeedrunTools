canExecute = false

file_names = {
	"custom_settings",
	"cheat_settings",
	"settings"
}

function importSettings(file)
	local slashIdx = string.find(file, "/")
	if not pcall(require, file) then
		return file
	end
	ConsolePrint(string.format("Running with %s!", file))
	return true
end

canExecute = true
ConsolePrint("KH1 detected, running script")
for _, file_name in ipairs(file_names) do
	if importSettings(file_name) == true then
		canExecute = true
		break
	end
end

if not canExecute then
	ConsolePrint("\n\n!!!!!!!! ERROR !!!!!!!!\n\nSettings file not found, ensure that one of settings.lua, cheat_settings.lua, or custom_settings.lua are in the io_packages folder.")
end
