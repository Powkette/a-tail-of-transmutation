extends CharacterBody2D

# === VARIABLES ===
@export var movement_speed: float = 500
var character_direction: Vector2 = Vector2.ZERO #The direction the player is pressing
var last_dir: Vector2 = Vector2.DOWN #"last_dir" remembers the last direction the player moved

# === MAIN MOVEMENT STUFF ===
func _physics_process(_delta): #processes the inputs on the input map (Project settings -> input Map)
	character_direction.x = Input.get_axis("left", "right")
	character_direction.y = Input.get_axis("up", "down")

	if character_direction.length() > 0:
		character_direction = character_direction.normalized() #makes it so diagonal movement isn't faster
		last_dir = character_direction
		velocity = character_direction * movement_speed
		play_walk_animation(character_direction)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, movement_speed)
		play_idle_animation(last_dir)

	move_and_slide()

# === WALKING ANIMATIONS ===
func play_walk_animation(dir: Vector2):
	var anim = ""

	if abs(dir.x) > abs(dir.y):
		anim = "Walk_Right" if dir.x > 0 else "Walk_Left"
	else:
		anim = "Walk_Down" if dir.y > 0 else "Walk_Up"

	if $AnimatedSprite2D.animation != anim:
		$AnimatedSprite2D.play(anim)

# === IDLE ANIMATIONS ===
func play_idle_animation(dir: Vector2):
	var anim = ""

	if abs(dir.x) > abs(dir.y):
		anim = "Idle_Right" if dir.x > 0 else "Idle_Left"
	else:
		anim = "Idle_Up" if dir.y > 0 else "Idle_Down"

	if $AnimatedSprite2D.animation != anim:
		$AnimatedSprite2D.play(anim)
