-- Runs after the mods named in info.json, which move some ammo out of the Ammo tab after AmmoGroup has sorted it.
local dr = data.raw

local function in_ammo_group(subgroup_name)
  local subgroup = dr["item-subgroup"][subgroup_name]
  return subgroup ~= nil and subgroup.group == "ammo"
end

local function main_product_name(recipe)
  if recipe.main_product and recipe.main_product ~= "" then
    return recipe.main_product
  end
  local results = recipe.results
  if results and #results == 1 and results[1].type == "item" then
    return results[1].name
  end
end

-- Same "ammo-row-<category>" rows AmmoGroup creates.
for _, item in pairs(dr["ammo"]) do
  if not in_ammo_group(item.subgroup) then
    local row = "ammo-row-" .. item.ammo_category
    if not dr["item-subgroup"][row] then
      data:extend{{type = "item-subgroup", name = row, group = "ammo", order = "y-" .. item.ammo_category}}
    end
    item.subgroup = row
  end
end

-- A recipe with its own subgroup stays in its old crafting-menu tab even after its item moves.
for _, recipe in pairs(dr["recipe"]) do
  local ammo = dr["ammo"][main_product_name(recipe)]
  if ammo then
    recipe.subgroup = ammo.subgroup
  end
end
