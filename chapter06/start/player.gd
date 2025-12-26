extends CharacterBody2D

const MAX_HEALTH: int=10

@onready var _health_label: Label = $HealthLabel
@onready var _coin_label: Label = $CoinLabel

@export_range(0, MAX_HEALTH) var health: int = MAX_HEALTH:
	get:
		return health
	set(new_value):
		health = clampi(new_value, 0, MAX_HEALTH)
		update_health_label()

@export var number_of_coins: int = 0:
	get:
		return number_of_coins
	set(new_value):
		number_of_coins = max(0, new_value)

@export var max_speed: float = 500.0:
	get:
		return max_speed
	set(new_value):
		max_speed = new_value
		
@export var acceleration: float = 2500.0:
	get:
		return acceleration
	set(new_value):
		acceleration = new_value
		
@export var deceleration: float = 1500.0:
	get:
		return deceleration
	set(new_value):
		deceleration = new_value
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var input_direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if input_direction != Vector2.ZERO:
		velocity = velocity.move_toward(input_direction * max_speed, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, deceleration * delta)
	move_and_slide()

func update_health_label():
	if not is_instance_valid(_health_label):
		return
	_health_label.text = str(health) + "/" + str(MAX_HEALTH)

func add_health_points(difference: int):
	health += difference

func update_coin_label():
	if not is_instance_valid(_coin_label):
		return
	_coin_label.text = str("Coins: ") + str(number_of_coins)

func add_coins(difference: int):
	number_of_coins += difference
