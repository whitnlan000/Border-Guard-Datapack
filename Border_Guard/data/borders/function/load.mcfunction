summon stray -103 108 1 {CustomName:[{text:Summoner}],HasVisualFire:1b,equipment:{mainhand:{id:bone,components:{custom_name:[{text:"Summoner Wand",italic:false,color:dark_red}],enchantments:{fire_aspect:2,knockback:5,unbreaking:3,wind_burst:3}},count:10},chest:{id:leather_chestplate,components:{trim:{pattern:sentry,material:gold},dyed_color:1908001}},legs:{id:leather_leggings,components:{trim:{pattern:sentry,material:gold},dyed_color:1908001}},feet:{id:leather_boots,components:{trim:{pattern:sentry,material:gold},dyed_color:1908001}}},drop_chances:{mainhand:0.1f}}
effect give @e[name=Summoner] minecraft:fire_resistance infinite 255 true
attribute @n[name=Summoner] minecraft:max_health base set 100
effect give @e[name=Summoner] minecraft:absorption infinite 55 true
