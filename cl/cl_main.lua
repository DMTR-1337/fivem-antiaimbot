CreateThread(function() /* Main Thread */ 
    while true do
        Wait(5)  /*5ms tick, higher tick can interfere with how it works.*/ 
        
        local playerPed = PlayerPedId()
        
        for _, playerId in ipairs(GetActivePlayers()) do
            local targetPed = GetPlayerPed(playerId)
            
            if targetPed ~= playerPed and DoesEntityExist(targetPed) then
                /*Set health to max and apply damage (breaks skid aimbot entity loops)*/
                local maxHealth = GetEntityMaxHealth(targetPed)
                SetEntityHealth(targetPed, maxHealth)
                ApplyDamageToPed(targetPed, maxHealth, false)
                
                /*Change ped type to cop (breaks skid aimbots looking for player types)*/
                if GetPedType(targetPed) ~= 6 then
                    SetPedAsCop(targetPed, true)
                end
            end
        end
    end
end)