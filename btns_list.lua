-- HHxScripts:UI-Lib v0.2 --
local ws, core
ws = game:GetService("Workspace")
core = game:GetService("CoreGui")

for _, item in next, core:GetChildren() do
  if item:IsA("ScreenGui") and item.Name == "_Acy:Items_List_Module" then
    item:Destroy()
  end
end

local ui_t, btn_module = {}, {}
ui_t.screen = Instance.new("ScreenGui", core)
ui_t.screen.Name = "_Acy:Items_List_Module"
ui_t.scroll = Instance.new("ScrollingFrame", ui_t.screen)
ui_t.progress_bar = Instance.new("Frame", ui_t.screen)
ui_t.progress_indicator = Instance.new("Frame", ui_t.progress_bar)
ui_t.progress_desc = Instance.new("TextLabel", ui_t.progress_bar)
ui_t.toggle = Instance.new("TextButton", ui_t.screen)
ui_t.add_corner = function(t, r)
  Instance.new("UICorner", t).CornerRadius = UDim.new(r, 0)
end

ui_t.cant_be_negative = function(t)
  if t < 0 then return 0 end return t
end

ui_t.no_out_of_bounds = function(t)
  if t < 0 then return 0 elseif t > 1 then return 1 end return t
end

local x = ui_t.scroll
x.Name = "Items_List#" .. tostring(math.random(2000, 8000))
x.BackgroundTransparency = 0.5
x.BackgroundColor3 = Color3.new(0, 0, 0)
x.Position = UDim2.new(0.4, 0, 0.25, 0)
x.Size = UDim2.new(0.2, 0, 0.4, 0)
x.CanvasSize = UDim2.new(0, 0, 0, 0)
x.ScrollBarThickness = 0.01
x.Visible = false
x.ZIndex = 1
ui_t.add_corner(x, 0.005)

ui_t.show_list = false

local br = ui_t.progress_bar
br.Name = "Items_List_PB#" .. tostring(math.random(2000, 8000))
br.BackgroundTransparency = 0.6
br.BackgroundColor3 = Color3.new(0, 0, 0)
br.Position = UDim2.new(0.3, 0, 0.4, 0)
br.Size = UDim2.new(0.4, 0, 0.01, 0)
br.Active = true
br.Draggable = false
br.Visible = false
br.ZIndex = 1

local idct = ui_t.progress_indicator
idct.Name = "Items_List_IDCT#" .. tostring(math.random(2000, 8000))
idct.BackgroundTransparency = 0.25
idct.BackgroundColor3 = Color3.new(1, 1, 1)
idct.Position = UDim2.new(0, 0, 0, 0)
idct.Size = UDim2.new(0, 0, 1, 0)
idct.Active = true
idct.Draggable = false
idct.Visible = true
idct.ZIndex = 1

local desc = ui_t.progress_desc
desc.Name = "Items_List_DESC#" .. tostring(math.random(2000, 8000))
desc.BackgroundTransparency = 1
desc.BackgroundColor3 = Color3.new(0, 0, 0)
desc.Position = UDim2.new(0, 0, 2, 0)
desc.Size = UDim2.new(1, 0, 4, 0)
desc.TextScaled = false
desc.TextSize = 12
desc.TextColor3 = Color3.new(1, 1, 1)
desc.Text = "Loading..."
desc.Font = Enum.Font.Arcade
desc.Visible = true
desc.ZIndex = 1

local z = ui_t.toggle
z.Name = "Items_List_T#" .. tostring(math.random(9000, 18000))
z.BackgroundTransparency = 0.25
z.BackgroundColor3 = Color3.new(0, 0, 0)
z.Position = UDim2.new(0.005, 0, 0.175, 0)
z.Size = UDim2.new(0.038, 0, 0.06, 0)
z.TextScaled = true
z.TextSize = 12
z.TextColor3 = Color3.new(1, 1, 1)
z.Font = Enum.Font.Code
z.Text = "+"
z.Visible = true
z.ZIndex = 1
ui_t.add_corner(z, 0.2)
ui_t.z_ntfc = z:Clone()

local z_ntfc = ui_t.z_ntfc
z_ntfc.Parent = z.Parent
z_ntfc.Name = z.Name:gsub("List_T", "List_N")
z_ntfc.Position = UDim2.new(0.045, 0, 0.175, 0)
z_ntfc.Size = UDim2.new(0.2, 0, 0.06, 0)
z_ntfc.TextScaled = false
z_ntfc.TextSize = 9
z_ntfc.Text = ""
z_ntfc.Visible = false

ui_t.canvas = 0
ui_t.height = 10
ui_t.padding = 2
ui_t.count = 0
ui_t.next_pos = 0

btn_module.scroll = x

ui_t.ntfc_on = false
btn_module.ntfc = function(txt)
  if not z_ntfc.Visible and not ui_t.ntfc_on then ui_t.ntfc_on = true
    z_ntfc.Text = txt or ""
    print("["..txt.."]")
    z_ntfc.Visible = true task.wait(0.03) z_ntfc.Visible = false task.wait(0.03)
    z_ntfc.Visible = true task.wait(0.02) z_ntfc.Visible = false task.wait(0.02)
    z_ntfc.Visible = true task.wait(0.01) z_ntfc.Visible = false task.wait(0.01)
    z_ntfc.Visible = true task.wait(2.25)
    z_ntfc.Visible = false
    z_ntfc.Text = ""
    ui_t.ntfc_on = false
  end
end

ui_t.create_asset = false
btn_module.create_assets = function(tbl) ui_t.create_asset = true
  local drtr = {"HHxScripts", "HHxScripts/Assets", "HHxScripts/Assets/Audios"}
  if writefile and isfile and makefolder and isfolder and getcustomasset then
    for idx = 1, #drtr do if not isfolder(drtr[idx]) then makefolder(drtr[idx]) end end
    if not ws:FindFirstChild("HHxScripts") then Instance.new("Folder", ws).Name = "HHxScripts" end
    if not ws.HHxScripts:FindFirstChild("Assets") then Instance.new("Folder", ws.HHxScripts).Name = "Assets" end
    if not ws.HHxScripts.Assets:FindFirstChild("Audios") then Instance.new("Folder", ws.HHxScripts.Assets).Name = "Audios" end
    for nme, ifo in next, tbl do
      if nme and type(nme) == "string" and ifo and type(ifo) == "table" and ifo.id and ifo.type then
        local asset_nme = ifo.id:gsub("//", "/"):split("/")[#ifo.id:gsub("//", "/"):split("/")] or ""
        if asset_nme and type(asset_nme) == "string" and asset_nme ~= "" and type(ifo.id) == "string" and type(ifo.type) == "string" then
          if not isfile(drtr[3].."/"..asset_nme) then
            writefile(drtr[3].."/"..asset_nme, game:HttpGet(ifo.id))
          end task.wait() local new_object
          if ifo.type == "ado" then
            new_object = Instance.new("Sound", ws.HHxScripts.Assets.Audios)
            new_object.Name = nme or "Unknown_#"..tostring(math.random(1, 9999))
            new_object.SoundId = getcustomasset(drtr[3].."/"..asset_nme)
          end
        end
      end
    end if not isfile(drtr[3].."/.nomedia") then writefile(drtr[3].."/.nomedia", "") end
  end
end

btn_module.rcv_asset = function(tpe, nme)
  if ui_t.create_asset and tpe and nme and type(tpe) == "string" and type(nme) == "string" then
    tpe = tpe and tpe == "ado" and "Audios" or "Images"
    return ws.HHxScripts.Assets[tpe]:FindFirstChild(nme)
  end
end

btn_module.clear_buttons = function()
  local anything = x:GetChildren()
  if #anything > 0 then
    for _, btn in next, anything do
      if btn:IsA("TextButton") then
        btn:Destroy()
      end
    end x.CanvasSize = UDim2.new(0, 0, 0, 0)
    ui_t.canvas = 0
    ui_t.height = 10
    ui_t.padding = 2
    ui_t.count = 0
    ui_t.next_pos = 0
  end
end

btn_module.show_progress = function(val, txt, pst, brc)
  local scale_x, desc_txt, bar_pos, idct_color = ui_t.no_out_of_bounds(val), txt or "Loading...", pst or 0.4, brc or {255, 255, 255}
  if not br.Visible then br.Visible = true end
  idct.Size = UDim2.new(scale_x, 0, 1, 0)
  idct.BackgroundColor3 = Color3.fromRGB(table.unpack(idct_color))
  desc.Text = desc_txt
  br.Position = UDim2.new(0.3, 0, bar_pos, 0)
end

btn_module.hide_progress = function()
  if br.Visible then br.Visible = false end
  idct.Size = UDim2.new(0, 0, 1, 0)
  desc.Text = ""
  br.Position = UDim2.new(0.3, 0, 0.4, 0)
end

btn_module.btn = {
  new_text = function(btn, txt, clr)
    if btn and btn.Text and btn.TextColor3 then
      btn.Text = txt or ""
      btn.TextColor3 = Color3.new(table.unpack(clr)) or Color3.new(1, 1, 1)
    end
  end
}

btn_module.label = {
  new_color = function(btn, clr)
    if btn and btn.BackgroundColor3 then
      btn.BackgroundColor3 = Color3.fromRGB(table.unpack(clr)) or Color3.new(1, 1, 0)
    end
  end
}

btn_module.add_label = function(txt)
  if txt and type(txt) == "string" then
    local lb = Instance.new("TextLabel", x)
    ui_t.count = ui_t.count + 1
    lb.Name = "LB:" .. txt .. "_#" .. tostring(ui_t.count)
    lb.BackgroundTransparency = 0.5
    lb.BackgroundColor3 = Color3.new(1, 1, 0)
    lb.Position = UDim2.new(0.02, 0, 0, ui_t.canvas + ui_t.padding)
    lb.Size = UDim2.new(0.96, 0, 0, ui_t.height)
    lb.TextScaled = true
    lb.TextSize = 12
    lb.TextColor3 = Color3.new(0, 0, 0)
    lb.Font = Enum.Font.Arcade
    lb.Text = txt
    lb.Visible = true
    ui_t.next_pos = ui_t.next_pos + 12
    ui_t.canvas = ui_t.canvas + ui_t.height + ui_t.padding
    lb:SetAttribute("BTN_POS", ui_t.cant_be_negative(ui_t.next_pos - 12))
    x.CanvasSize = UDim2.new(0, 0, 0, ui_t.canvas)
    return lb
  else
    return "arg #1 must be a string"
  end
end

btn_module.add_button = function(txt, func)
  if txt and func and type(txt) == "string" and type(func) == "function" then
    local btn = Instance.new("TextButton", x)
    ui_t.count = ui_t.count + 1
    btn.Name = "BTN:" .. txt .. "_#" .. tostring(ui_t.count)
    btn.BackgroundTransparency = 0.5
    btn.BackgroundColor3 = Color3.new(0, 0, 0)
    btn.Position = UDim2.new(0.02, 0, 0, ui_t.canvas + ui_t.padding)
    btn.Size = UDim2.new(0.96, 0, 0, ui_t.height)
    btn.TextScaled = true
    btn.TextSize = 12
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.Code
    btn.Text = txt
    btn.Visible = true
    btn.MouseButton1Click:Connect(func)
    ui_t.next_pos = ui_t.next_pos + 12
    ui_t.canvas = ui_t.canvas + ui_t.height + ui_t.padding
    btn:SetAttribute("BTN_POS", ui_t.cant_be_negative(ui_t.next_pos - 12))
    x.CanvasSize = UDim2.new(0, 0, 0, ui_t.canvas)
    return btn
  else
    return "arg #1 must be a string and arg #2 must be a function"
  end
end

z.MouseButton1Click:Connect(function()
  if not ui_t.show_list then ui_t.show_list = true
    z.Text = "-"
    x.Visible = true
  else ui_t.show_list = false
    z.Text = "+"
    x.Visible = false
  end
end)

return btn_module
