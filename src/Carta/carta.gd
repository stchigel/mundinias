extends Node2D

var original_pos: Vector2
var dato1 = 0
var dato2 = 0
var dato3 = 0

func _ready() -> void:
	pass


func _on_mouse_entered() -> void:
	self.z_index=5
	var tween := create_tween()
	tween.tween_property(self, "position", original_pos - Vector2(0, 30), 0.15)

func _on_mouse_exited() -> void:
	self.z_index=0
	var tween := create_tween()
	tween.tween_property(self, "position", original_pos, 0.15)
