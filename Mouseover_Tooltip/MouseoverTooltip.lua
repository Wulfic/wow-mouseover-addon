-- MouseoverTooltip.lua
-- Lightweight tooltip-to-mouse anchor for WoW 7.3.5

local function AnchorTooltipToCursor(self, parent)
    -- parent is the frame that triggered the tooltip; set owner to cursor
    self:SetOwner(parent, "ANCHOR_CURSOR")
end

-- Hook the default anchor function so all standard tooltips follow the cursor
hooksecurefunc("GameTooltip_SetDefaultAnchor", AnchorTooltipToCursor)

-- Optional: make tooltips hide instantly when you mouse away (no fade)
GameTooltip:HookScript("OnHide", function(self)
    self:Hide()
end)
