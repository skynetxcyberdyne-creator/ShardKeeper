-- ShardKeeper - keeps your Soul Shards capped at a number you choose.
-- Built for OctoWoW (client 1.18.1, build 7272). Warlock only.
-- Soul Shards stack on this client, so we count stack quantity, not slots.

if UnitClass('player') ~= 'Warlock' then return end

SHARDKEEPER_MAX = SHARDKEEPER_MAX or 10

local function isShard(bag, slot)
    local link = GetContainerItemLink(bag, slot)
    if not link then return false end
    return string.find(string.lower(link), 'soul shard') ~= nil
end

local function shardCount(bag, slot)
    local _, count = GetContainerItemInfo(bag, slot)
    return count or 1
end

local function prune()
    local slots = {}
    local total = 0
    for bag = 0, 4 do
        for slot = 1, GetContainerNumSlots(bag) do
            if isShard(bag, slot) then
                local c = shardCount(bag, slot)
                table.insert(slots, {bag = bag, slot = slot, count = c})
                total = total + c
            end
        end
    end

    local toDelete = total - SHARDKEEPER_MAX
    if toDelete <= 0 then return end

    for i = 1, table.getn(slots) do
        if toDelete <= 0 then break end
        local s = slots[i]
        ClearCursor()
        if s.count <= toDelete then
            PickupContainerItem(s.bag, s.slot)
            if CursorHasItem() then
                DeleteCursorItem()
                ClearCursor()
                toDelete = toDelete - s.count
            end
        else
            SplitContainerItem(s.bag, s.slot, toDelete)
            if CursorHasItem() then
                DeleteCursorItem()
                ClearCursor()
                toDelete = 0
            end
        end
    end
end

local function handler(msg)
    msg = msg or ''
    local arg = string.lower(msg)
    arg = string.gsub(arg, '^%s+', '')
    arg = string.gsub(arg, '%s+$', '')

    local n = tonumber(arg)
    if n then
        SHARDKEEPER_MAX = n
        DEFAULT_CHAT_FRAME:AddMessage('ShardKeeper: keeping ' .. SHARDKEEPER_MAX .. ' shards.')
        prune()
    elseif arg == '' then
        DEFAULT_CHAT_FRAME:AddMessage('ShardKeeper: current cap is ' .. SHARDKEEPER_MAX .. '. Use /sk <number> to change.')
    else
        DEFAULT_CHAT_FRAME:AddMessage('ShardKeeper: please give a number, e.g. /sk 10.')
    end
end

local frame = CreateFrame('frame')
frame:RegisterEvent('BAG_UPDATE')
frame:SetScript('OnEvent', prune)

SLASH_SHARDKEEPER1 = '/shardkeeper'
SLASH_SHARDKEEPER2 = '/sk'
SlashCmdList['SHARDKEEPER'] = handler
