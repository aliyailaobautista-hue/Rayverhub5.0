-- Rayfield UI Script for Encantadia Chronicles: Sang'gre 2
local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()

local Window = Rayfield:CreateWindow({
   Name = "ECS2: Sang'gre II Hub",
   LoadingTitle = "Encantadia Chronicles: Sang'gre 2",
   LoadingSubtitle = "by NeilK_B",
   ConfigurationSaving = {
      Enabled = false,
      FolderName = "ECS2Hub",
      FileName = "SanggreHubConfig"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      RememberJoins = true
   },
   KeySystem = false
})

-- ============================================================================
-- TABS & SECTIONS
-- ============================================================================
local MovementTab = Window:CreateTab("Movement", 4483362458)
local MoveSection = MovementTab:CreateSection("Player Physics")

local CombatTab = Window:CreateTab("Combat Utilities", 4483362458)
local CombatSection = CombatTab:CreateSection("Brilyante & Melee")

local VisualTab = Window:CreateTab("Visuals & Teleports", 4483362458)
local VisualSection = VisualTab:CreateSection("World Helpers")

-- ============================================================================
-- 1. WALK SPEED SLIDER
-- ============================================================================
local SpeedSlider = MovementTab:CreateSlider({
   Name = "WalkSpeed",
   Info = "Change your movement speed",
   Min = 16,
   Max = 150,
   CurrentValue = 16,
   Increment = 1,
   Suffix = " Speed",
   Flag = "WalkSpeedSlider",
   Callback = function(Value)
      pcall(function()
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
      end)
   end,
})

-- ============================================================================
-- 2. INFINITE JUMP TOGGLE
-- ============================================================================
local InfJumpEnabled = false
local InfJumpToggle = MovementTab:CreateToggle({
   Name = "Infinite Jump",
   Info = "Jump infinitely in mid-air",
   CurrentValue = false,
   Flag = "InfJumpToggle",
   Callback = function(Value)
      InfJumpEnabled = Value
   end,
})

game:GetService("UserInputService").JumpRequest:Connect(function()
   if InfJumpEnabled then
      pcall(function()
         game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
      end)
   end
end)

-- ============================================================================
-- 3. BRILYANTE / TOOL AUTO-SPAMMER
-- ============================================================================
local AutoSpam = false
local AutoSpamToggle = CombatTab:CreateToggle({
   Name = "Auto Spam Skills / Tools",
   Info = "Automatically activates equipped items",
   CurrentValue = false,
   Flag = "AutoSpamToggle",
   Callback = function(Value)
      AutoSpam = Value
      if AutoSpam then
         task.spawn(function()
            while AutoSpam do
               local char = game.Players.LocalPlayer.Character
               if char then
                  -- Equips tools from backpack
                  for _, tool in ipairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                     if tool:IsA("Tool") then
                        tool.Parent = char
                     end
                  end
                  -- Activates equipped tools
                  for _, tool in ipairs(char:GetChildren()) do
                     if tool:IsA("Tool") then
                        tool:Activate()
                     end
                  end
               end
               task.wait(0.2)
            end
         end)
      end
   end,
})

-- ============================================================================
-- 4. ESP / NO-FOG VISUALS
-- ============================================================================
local FogButton = VisualTab:CreateButton({
   Name = "Clear Fog / Max Vision",
   Info = "Clears environmental lighting fog to see the map clearly",
   Callback = function()
      pcall(function()
         game:GetService("Lighting").FogEnd = 999999
         if game:GetService("Lighting"):FindFirstChild("Atmosphere") then
            game:GetService("Lighting").Atmosphere:Destroy()
         end
      end)
      
      Rayfield:Notify({
         Title = "Visuals Updated",
         Content = "Atmosphere fog cleared successfully.",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- ============================================================================
-- 5. BRILYANTE / LOCATION TRACKER
-- ============================================================================
local CoordButton = VisualTab:CreateButton({
   Name = "Print Current Position",
   Info = "Prints your exact X, Y, Z vector for finding Brilyantes",
   Callback = function()
      pcall(function()
         local pos = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
         print("Your exact coordinates: " .. tostring(pos))
         
         Rayfield:Notify({
            Title = "Coordinates Printed!",
            Content = string.format("X: %.1f, Y: %.1f, Z: %.1f (Checked console)", pos.X, pos.Y, pos.Z),
            Duration = 5,
            Image = 4483362458,
         })
      end)
   end,
})
