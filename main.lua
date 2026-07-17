require "map"

SCREEN_WIDTH = 1080
SCREEN_HEIGHT = 840

local tiles = {
    1,1,1,1,1,1,1,1,1,
    1,2,2,1,2,2,2,2,1,
    1,2,2,1,1,2,2,1,1,
    1,2,2,1,1,2,2,2,1,
    1,2,2,2,2,2,2,2,1,
    1,2,3,2,2,2,1,2,1,
    1,1,1,1,1,1,1,1,1,
}

local gMap = Map:New(tiles, 9, 7)

tileSprites = {}

function LoadTileSprites()
    for i=1,26 do
        local fileName = string.format("textures/tile_%d.png",i)
        local newTile = love.graphics.newImage(fileName)
        table.insert(tileSprites,newTile)
    end
end


function love.draw()
    
    
    gMap:Render()
    love.graphics.print("Immortals Don't Die", SCREEN_WIDTH/2 - gMap.ox/2, SCREEN_HEIGHT/7)
end

function love.update(dt) 

end


function love.load()
    love.window.setMode(SCREEN_WIDTH,SCREEN_HEIGHT,{vsync=true,fullscreen=false})
    gMap:SetTile(1,1,2)
    LoadTileSprites()

end

function love.quit()

end