local function notify(msg)
    TriggerEvent('chat:addMessage', { args = { '^5Dev', msg } })
end

local function round(n)
    return math.floor(n * 100 + 0.5) / 100
end

RegisterCommand('coords', function()
    local ped = PlayerPedId()
    local c = GetEntityCoords(ped)
    local text = ('vector4(%s, %s, %s, %s)'):format(round(c.x), round(c.y), round(c.z), round(GetEntityHeading(ped)))
    print(text)
    notify(text)
end, false)

RegisterCommand('heading', function()
    notify(('Heading: %s'):format(round(GetEntityHeading(PlayerPedId()))))
end, false)

RegisterCommand('model', function()
    local veh = GetVehiclePedIsIn(PlayerPedId(), false)
    if veh == 0 then
        notify('You are not in a vehicle')
        return
    end
    local model = GetEntityModel(veh)
    notify(('%s (%s)'):format(GetDisplayNameFromVehicleModel(model), model))
end, false)

RegisterCommand('tpm', function()
    local blip = GetFirstBlipInfoId(8)
    if not DoesBlipExist(blip) then
        notify('Set a waypoint first')
        return
    end
    local ped = PlayerPedId()
    local target = GetBlipInfoIdCoord(blip)
    SetPedCoordsKeepVehicle(ped, target.x, target.y, 1000.0)
    RequestCollisionAtCoord(target.x, target.y, 1000.0)
    Wait(750)
    local found, z = GetGroundZFor_3dCoord(target.x, target.y, 1000.0, false)
    SetPedCoordsKeepVehicle(ped, target.x, target.y, found and z or 100.0)
    notify('Teleported to waypoint')
end, false)

TriggerEvent('chat:addSuggestion', '/coords', 'Show your coords')
TriggerEvent('chat:addSuggestion', '/heading', 'Show your heading')
TriggerEvent('chat:addSuggestion', '/model', 'Show your vehicle model')
TriggerEvent('chat:addSuggestion', '/tpm', 'Teleport to your waypoint')
