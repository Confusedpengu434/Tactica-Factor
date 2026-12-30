class_name Player
extends CharacterBody2D

@export var move_speed: float = 500.0


func _ready() -> void:
	pass # Replace with function body.

func _process(_delta) -> void:

	var direction: Vector2 = Vector2.ZERO
	direction.x = Input.get_action_strength("RIGHT") - Input.get_action_strength("LEFT")
	direction.y = Input.get_action_strength("DOWN") - Input.get_action_strength("UP")

	velocity = direction * move_speed

func _physics_process(_delta):
	move_and_slide() 