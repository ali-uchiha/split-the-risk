extends CharacterBody2D

@export var speed: float = 200.0
@export var jump_velocity: float = -400.0
const GRAVITY: float = 1000.0

func _physics_process(delta: float) -> void:
	var input_dir = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	velocity.x = input_dir * speed

	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = jump_velocity

	velocity.y += GRAVITY * delta
	move_and_slide()
