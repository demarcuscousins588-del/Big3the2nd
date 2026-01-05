loadstring([[
local P=game:GetService("Players") local L=P.LocalPlayer local G,F,isVisible=false
local function createUI()
    if G then G:Destroy() end
    G=Instance.new("ScreenGui",game.CoreGui) G.Name="ScriptHub"
    F=Instance.new("Frame",G) F.Size=UDim2.new(0,350,0,270) F.Position=UDim2.new(0.5,-175,0.5,-135) F.BackgroundColor3=Color3.fromRGB(40,40,40) F.BorderSizePixel=0 F.Active=true F.Draggable=true
    local T=Instance.new("TextLabel",F) T.Size=UDim2.new(1,0,0,40) T.Position=UDim2.new(0,0,0,0) T.BackgroundColor3=Color3.fromRGB(25,25,25) T.Text="Script Hub" T.TextColor3=Color3.fromRGB(255,255,255) T.Font=Enum.Font.GothamBold T.TextSize=20 T.BorderSizePixel=0
    local CB=Instance.new("TextButton",F) CB.Size=UDim2.new(0,40,0,40) CB.Position=UDim2.new(1,-45,0,0) CB.Text="X" CB.TextColor3=Color3.new(1,0,0) CB.BackgroundColor3=Color3.fromRGB(50,50,50) CB.Font=Enum.Font.GothamBold CB.TextSize=18 CB.BorderSizePixel=0 CB.MouseButton1Click:Connect(function() F.Visible=false isVisible=false end)
    local TB=Instance.new("TextButton",G) TB.Size=UDim2.new(0,50,0,50) TB.Position=UDim2.new(0,10,0,10) TB.Text="☰" TB.TextSize=25 TB.Font=Enum.Font.GothamBold TB.TextColor3=Color3.fromRGB(255,255,255) TB.BackgroundColor3=Color3.fromRGB(30,30,30) TB.BorderSizePixel=0 TB.ZIndex=5 TB.MouseButton1Click:Connect(function() F.Visible=not F.Visible isVisible=F.Visible end)
    local DD=Instance.new("TextButton",F) DD.Size=UDim2.new(1,-20,0,50) DD.Position=UDim2.new(0,10,0,50) DD.Text="Select Player" DD.BackgroundColor3=Color3.fromRGB(60,60,60) DD.TextColor3=Color3.fromRGB(255,255,255)
    local LF=Instance.new("Frame",F) LF.Size=UDim2.new(1,-20,0,120) LF.Position=UDim2.new(0,10,0,105) LF.BackgroundColor3=Color3.fromRGB(50,50,50) LF.Visible=false LF.BorderSizePixel=0
    local LAY=Instance.new("UIListLayout",LF) LAY.Padding=UDim.new(0,5)
    local EX=Instance.new("TextButton",F) EX.Size=UDim2.new(1,-20,0,50) EX.Position=UDim2.new(0,10,1,-70) EX.Text="ROCKET + JAIL + BALLOON" EX.BackgroundColor3=Color3.fromRGB(180,50,50) EX.TextColor3=Color3.fromRGB(255,255,255) EX.Font=Enum.Font.GothamBold EX.TextSize=20 EX.BorderSizePixel=0
    local SP
    local function R() for _,v in pairs(LF:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end for _,pl in pairs(P:GetPlayers()) do if pl~=L then local B=Instance.new("TextButton",LF) B.Size=UDim2.new(1,0,0,40) B.Text=pl.Name B.BackgroundColor3=Color3.fromRGB(70,70,70) B.TextColor3=Color3.fromRGB(255,255,255) B.Font=Enum.Font.Gotham B.TextSize=18 B.MouseButton1Click:Connect(function() SP=pl.Name DD.Text="Selected: "..pl.Name LF.Visible=false end) end end end
    R() P.PlayerAdded:Connect(R) P.PlayerRemoving:Connect(R)
    DD.MouseButton1Click:Connect(function() LF.Visible=not LF.Visible end)
    local function CMD(c) game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(c,"All") end
    EX.MouseButton1Click:Connect(function() if SP then CMD(":rocket "..SP) CMD(":jail "..SP) CMD(":balloon "..SP) end end)
end
createUI() isVisible=true
]])()
