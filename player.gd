extends CharacterBody2D
var speed = 15
@onready var player: CharacterBody2D = $"."
var jump = 10
var gravity = 20
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity.y = velocity.y + gravity
	
	
	
	
	if Input.is_action_pressed("right"):
		player.position.x += speed
		$right_arm.rotation_degrees = 0
		
	if Input.is_action_pressed("left"):
		player.position.x -= speed
		$right_arm.rotation_degrees = 180
		
	if Input.is_action_pressed("jump"):
		player.position.y -= jump
		$right_arm.rotation_degrees = -90
		
	if Input.is_action_pressed("rpunch"):
		$right_arm.scale.x = 8
		
	else:
		$right_arm.scale.x = 4
		
		
		
		
		
	if $"../pounce_monmster/RayCast2D".is_colliding():
		$"../pounce_monmster/retreating".play("attack")
		$"../pounce_monmster/retreat".start()
		
	move_and_slide()


func _on_retreat_timeout() -> void:
	$"../pounce_monmster/retreating".play("retreat")
