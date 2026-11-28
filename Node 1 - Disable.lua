-- Node 1 - Disable.lua
-- Disables node 1 on every clip of the current timeline.
-- DaVinci Resolve 19.1+ | Thomas de Hemptinne - thomasdehemptinne.com

NODE = 1  -- change this number to target another node

local resolve = resolve or Resolve()
local project = resolve:GetProjectManager():GetCurrentProject()
local tl = project and project:GetCurrentTimeline()

if not tl then
  print("Node Toggle: no timeline is open.")
  return
end

local n = 0
for t = 1, tl:GetTrackCount("video") do
  for _, c in pairs(tl:GetItemListInTrack("video", t) or {}) do
    local g = c:GetNodeGraph()
    if g and g:GetNumNodes() >= NODE and g:SetNodeEnabled(NODE, false) then
      n = n + 1
    end
  end
end

print(n .. " clips: node " .. NODE .. " disabled")
