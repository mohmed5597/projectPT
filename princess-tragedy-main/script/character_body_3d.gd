extends CharacterBody3D
@onready var Animations = $AnimatedSprite3D

func _process(delta: float) -> void:
	var stonecold = true
	if Input.is_action_pressed("ui_right"):
		position.x += 3 * delta 
		Animations.play("Side Right")
		stonecold = false
	elif Input.is_action_pressed("ui_left"):
		position.x -= 3 * delta
		Animations.play("Side left")
		stonecold = false
	elif Input.is_action_pressed("ui_up"):
		position.z -= 3 * delta
		Animations.play("Forward")
		stonecold = false
	elif Input.is_action_pressed("ui_down"):
		position.z += 3 * delta
		Animations.play("Forward")
		stonecold = false
	elif stonecold == true:
		Animations.play("Idle")
