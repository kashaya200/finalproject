extends CharacterBody2D


const speed = 200.0
const JUMP_VELOCITY = -400.0
# the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta):
# add the gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	
	#handle jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	#Get the input direction and handle the movement/deceleration.
	#as good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed
	else: 
		velocity.x = move_toward(velocity.x,0,speed)
	if direction > 0:
		animated_sprite_2d.flip_h = false 
	elif direction <0:
		animated_sprite_2d.flip_h = true
	move_and_slide()	
