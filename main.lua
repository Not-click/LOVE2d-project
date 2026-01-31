-- Runs once at the start. 
function love.load()
  SCREEN_WIDTH = love.graphics.getWidth()
 SCREEN_HEIGHT = love.graphics.getHeight()
 score=0
 love.math.setRandomSeed(os.time())
  
--Takes the current time as the seed--
  
  player_x=SCREEN_WIDTH/2 
  player_y=SCREEN_HEIGHT/2
  
 coin_y = love.math.random(SCREEN_HEIGHT)
  coin_x = love.math.random(SCREEN_WIDTH)
  
  up=nil
  right=nil
  
end

-- Runs every frame. 
function love.update(dt)

    if up==true then
      player_y=player_y - (100*dt)
    elseif up==false then
      player_y=player_y + (100*dt)
    end
    
   if right==true then
      player_x=player_x + (100*dt)
    elseif right==false then
      player_x=player_x - (100*dt)
    end
    
    player_y=math.max(player_y,0)
    player_y=math.min(player_y,SCREEN_HEIGHT-30)
    
    player_x=math.max(player_x,0)
    player_x=math.min(player_x,SCREEN_WIDTH-30)
   local distance = math.sqrt((player_x - coin_x)^2 + (player_y - coin_y)^2)
   
--Checks if the player and coin are touching--

   if distance < 30 then
    coin_y = love.math.random(SCREEN_HEIGHT)
    coin_x = love.math.random(SCREEN_WIDTH)
    
    score=score+1
    end
end

function love.touchreleased()
  up = nil
  right = nil
end

function love.touchpressed(id,x,y,dx,dy,pres)
  if y < (SCREEN_HEIGHT/2) then
    up = true
  elseif y > (SCREEN_HEIGHT/2) then
    up = false
  else
    up = nil
  end
  
  if x > (SCREEN_WIDTH/2) then
    right = true
  elseif x < (SCREEN_WIDTH/2) then
    right = false
  else
    right = nil
  end
end

-- Runs every frame (after update). 
-- This is where you actually put things on the screen.

function love.draw()
  love.graphics.circle("fill",player_x,player_y,20)
  love.graphics.circle("fill",coin_x,coin_y,10)
  
  love.graphics.setColor(1,0,0)
  
  love.graphics.print("Score: "..score,0,0)
  
  love.graphics.setColor(1,1,1)
  
end
