-- Ayden
-- Oct 15th, 2026

const ReplicatedStorage = game:GetService('ReplicatedStorage');
const GuiService = game:GetService('GuiService');

const Vide = require(ReplicatedStorage.Packages.vide)
const useEventListener = require('./useEventListener')

const function useTopbarInset()
    const inset = Vide.source(GuiService.TopbarInset)

    useEventListener(GuiService:GetPropertyChangedSignal('TopbarInset'), function()
        inset(GuiService.TopbarInset)
    end)

    return inset
end

return useTopbarInset