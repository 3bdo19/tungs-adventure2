extends CharacterBody2D

const GRAVITY : int = 4200
const JUMP_SPEED : int = -1500
var jump_count = 0

func _physics_process(delta):
	velocity.y += GRAVITY * delta
	if is_on_floor():
		jump_count = 0
		if not get_parent().game_running:
			$AnimatedSprite2D.play("idle")
		else:
			$runcol.disabled = false
			if Input.is_action_pressed("down"):
				$AnimatedSprite2D.play("duck")
				$runcol.disabled = true
			else:
				$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("jump")
	move_and_slide()
	if Input.is_action_just_pressed("jump") and jump_count < 3:
		jump_count += 1
		velocity.y = JUMP_SPEED
		$jumpsound.play()
