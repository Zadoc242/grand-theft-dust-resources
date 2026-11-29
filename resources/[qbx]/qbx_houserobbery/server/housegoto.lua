local sharedConfig = require 'config.shared'

lib.addCommand('housegoto', {
    help = 'Teleport zu einem Einbruch-Haus (1-22)',
    params = {
        {
            name = 'house',
            type = 'number',
            help = 'Hausnummer 1 bis 22',
            optional = false
        }
    },
    restricted = 'group.admin'
}, function(source, args)
    local houseId = args.house
    local house = sharedConfig.houses[houseId]
    if not house then
        return exports.qbx_core:Notify(source, 'Ungültige Hausnummer (1-22)', 'error')
    end

    local ped = GetPlayerPed(source)
    if ped ~= 0 then
        SetEntityCoords(ped, house.coords.x, house.coords.y, house.coords.z, false, false, false, false)
        exports.qbx_core:Notify(source, ('Teleportiert zu Haus #%d'):format(houseId), 'success')
    end
end)