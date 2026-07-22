extends CharacterBody2D

@export var range : float = 500 
@export var speed = 250.0
var direction = 1 
var starting_postion : Vector2

func _ready() -> void:
	starting_postion = position
	

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if abs(position.x - starting_postion.x) > range:
		direction *= -1
	velocity.x = speed * direction
	if not is_on_floor():
		velocity.x = 0




	$RayCast2D

	move_and_slide()
