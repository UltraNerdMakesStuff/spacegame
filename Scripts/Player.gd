extends CharacterBody2D
@onready var main: Node2D = $".."
@onready var bullet = load("res://Scenes/bullet.tscn")
@onready var timer: Timer = $Timer



const SPEED = 0.4
var can_shoot = true

func _physics_process(_delta):
	
	if Input.is_action_pressed('shoot') and can_shoot:
		shoot()
		can_shoot = false
		timer.start()
	
	
	
	
	
	velocity.x *= 0.85
	
	if Input.is_action_pressed('left'):
		velocity.x += -SPEED
	if Input.is_action_pressed('right'):
		velocity.x += SPEED
	
	if position.x < -80:
		velocity.x += 0.5
	if position.x > 80:
		velocity.x += -0.5
	
	rotation_degrees = velocity.x * 5
	
	move_and_collide(velocity)

func shoot():
	var instance = bullet.instantiate()
	instance.dir = rotation
	instance.spawnRot = rotation
	instance.spawnPos = global_position
	main.add_child.call_deferred(instance)


func _on_timer_timeout():
	can_shoot = true
