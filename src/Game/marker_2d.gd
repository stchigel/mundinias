extends Node2D

@export var card_scene: PackedScene
@export var num_cards: int = 5
@export var radius: float = 200.0
@export var fan_angle_deg: float = 90.0
@export var center_offset: Vector2 = Vector2(0, 100)

var cards: Array[Node2D] = []

func _ready() -> void:
	spawn_cards() 

func spawn_cards() -> void:
	for child in cards:
		child.queue_free()
	cards.clear()

	var half_angle := deg_to_rad(fan_angle_deg / 2.0)

	for i in num_cards:
		var t: float = float(i) / max(num_cards - 1, 1)
		var angle: float = lerp(-half_angle, half_angle, t)

		var card_pos := center_offset + Vector2(
			sin(angle),
			-cos(angle)
		) * radius

		var card: Node2D = card_scene.instantiate()
		add_child(card)
		card.position = card_pos
		card.original_pos = card_pos
		card.rotation = angle

		move_child(card, i)

		cards.append(card)
		
