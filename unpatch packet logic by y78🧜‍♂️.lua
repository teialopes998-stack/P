--------------------------------------------------------------------------
-- Lagging Logic (kids[6] Öncelikli)
--------------------------------------------------------------------------
local Event
local netRef = nil

-- Net klasörünü bul (bir kez, cache'le)
local function getNet()
    if netRef and netRef.Parent then return netRef end
    local ok, net = pcall(function()
        local pkgs = ReplicatedStorage:WaitForChild("Packages", 5)
        return pkgs and pkgs:WaitForChild("Net", 5)
    end)
    if ok and net then
        netRef = net
        return net
    end
    return nil
end

-- HER ZAMAN önce kids[6] dene
local function findLagEvent()
    local net = getNet()
    if not net then return nil end

    -- 1. ÖNCELİK: kids[6] (orijinal yol)
    local kids = net:GetChildren()
    if kids[6] then
        return kids[6]
    end

    -- 2. Yedek: kids[6] yoksa son RemoteEvent'i al
    for i = #kids, 1, -1 do
        local obj = kids[i]
        if obj and obj:IsA("RemoteEvent") then
            return obj
        end
    end

    return nil
end

Event = findLagEvent()

-- Bulunamadıysa arka planda tekrar dene (kids[6] önceliği korunur)
if not Event then
    task.spawn(function()
        for _ = 1, 30 do
            Event = findLagEvent()
            if Event then break end
            task.wait(1)
        end
    end)
end

local lagging = false
local lagThread

local function startLagging()
    if lagging then return end
    if not Event then
        Event = findLagEvent()
        if not Event then return end
    end
    lagging = true
    local intensity = math.clamp(math.floor(tonumber(cfg.Intensity) or 10000), 1, 100000)
    local payload = table.create(intensity, function() end)
    lagThread = task.spawn(function()
        while lagging do
            for _ = 1, 3 do
                pcall(function() Event:FireServer(payload) end)
            end
            task.wait(0.01)
        end
    end)
end

local function stopLagging()
    if not lagging then return end
    lagging = false
    if lagThread then
        pcall(task.cancel, lagThread)
        lagThread = nil
    end
end