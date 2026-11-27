local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Vide = require(ReplicatedStorage.Packages.vide)

local function useEventListener<T...>(event: RBXScriptSignal<T...>, callback: (T...) -> ()): ()
	Vide.cleanup(event:Connect(callback))
end

return useEventListener