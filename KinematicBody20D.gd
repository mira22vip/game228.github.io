extends KinematicBody2D

export var speed = 300
export var jump_force = -500
export var gravity = 1200

var velocity = Vector2.ZERO

func _physics_process(delta):
	var dir = Input.get_axis("ui_left", "ui_right")
	velocity.x = dir * speed
	velocity.y += gravity * delta

	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = jump_force

	velocity = move_and_slide(velocity, Vector2.UP)
