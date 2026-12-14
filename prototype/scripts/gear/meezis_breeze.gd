extends FTGear

## Meezi's inhaler: catch your breath. Heals 1 HP at the start of every
## battle, if you're hurt.

@export var heal_amount := 1

func on_battle_start(battle: FTBattle) -> void:
	if battle.player.health >= battle.player.max_health:
		return
	battle.player.heal(heal_amount)
	triggered.emit()
