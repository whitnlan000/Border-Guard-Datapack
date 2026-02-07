#Summoning
scoreboard objectives add click minecraft.used:minecraft.carrot_on_a_stick
execute as @a at @s if score @s click matches 1.. if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_name="Protector Staff"] run summon shulker ~ ~ ~ {Color:13,Invulnerable:1b,NoAI:1b,NoGravity:1b,CustomName:protector}
execute as @a at @s if score @s click matches 1.. run tp @s ~ ~1 ~
execute as @a at @s if score @s click matches 1.. run scoreboard players reset @s click

#GameModes:
execute as @e[name=protector] at @s run execute as @a[distance=..12,gamemode=survival] unless items entity @s weapon.offhand stick[custom_name="Key"] run gamemode adventure @s
execute as @e[name=protector] at @s run execute as @a[distance=12..,gamemode=adventure] run gamemode survival @s
execute as @a[gamemode=adventure] if items entity @s weapon.offhand stick[minecraft:custom_name="Key"] run gamemode survival
execute at @e[name=protector] as @e[type=tnt,distance=..12] run kill @s

#Borders:
execute at @e[name=protector] run particle minecraft:tinted_leaves{color:[.5,1,.5,1],scale:1} ~ ~ ~10 7 10 .1 1 50 normal
execute at @e[name=protector] run particle minecraft:tinted_leaves{color:[.5,1,.5,1],scale:1} ~ ~ ~-10 7 10 .1 1 50 normal
execute at @e[name=protector] run particle minecraft:tinted_leaves{color:[.5,1,.5,1],scale:1} ~-10 ~ ~ .1 10 10 1 50 normal
execute at @e[name=protector] run particle minecraft:tinted_leaves{color:[.5,1,.5,1],scale:1} ~10 ~ ~ .1 10 7 1 50 normal
execute at @e[name=protector] run particle minecraft:tinted_leaves{color:[.5,1,.5,1],scale:1} ~ ~-10 ~ 10 .1 10 1 50 normal
execute at @e[name=protector] run particle minecraft:tinted_leaves{color:[.5,1,.5,.1],scale:1} ~ ~10 ~ 10 .1 10 1 50 normal

#Death:
execute as @a at @s if items entity @s weapon.mainhand minecraft:copper_axe[minecraft:custom_name="Protector Killer"] if entity @e[name=protector,distance=..2] run playsound minecraft:entity.dragon_fireball.explode master @s ~ ~ ~ 1 1
execute as @a if items entity @s weapon.mainhand minecraft:copper_axe[minecraft:custom_name="Protector Killer"] at @s run execute as @e[name=protector] at @s run execute as @a[distance=..12,gamemode=adventure] unless items entity @s weapon.mainhand stick run gamemode survival
execute as @a at @s run execute if items entity @s weapon.mainhand minecraft:copper_axe[minecraft:custom_name="Protector Killer"] run kill @e[name=protector,distance=..2]
