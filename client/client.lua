RegisterCommand('livery', function(source, args)
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)

    if not DoesEntityExist(veh) or GetPedInVehicleSeat(veh, -1) ~= ped then
        return exports.qbx_core:Notify('You must be the driver of a vehicle!', 'error')
    end

    local count = GetVehicleLiveryCount(veh)
    if count <= 0 then
        return exports.qbx_core:Notify('This vehicle has no liveries available.', 'error')
    end

    local index = tonumber(args[1])
    if not index then
        return exports.qbx_core:Notify(('Usage: /livery [1 - %d]'):format(count), 'inform')
    end

    index = math.floor(index)
    if index < 1 or index > count then
        return exports.qbx_core:Notify(('Invalid livery index. Must be between 1 and %d.'):format(count), 'error')
    end

    SetVehicleLivery(veh, index - 1)
    exports.qbx_core:Notify(('Livery changed to #%d'):format(index), 'success')
end, false)
