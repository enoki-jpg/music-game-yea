extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0

var facing := 1 # 1 is right and -1 is left
var hold_time := 0.0
var attacking := false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		facing = sign(direction) #what does this do?
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

#face right way
	$AnimatedSprite2D.flip_h = facing < 0 # what does this do
	$Hitbox.position.x =40 * facing # what does this do
	
	if Input.is_action_pressed("attack"):
		hold_time += delta #(what does this do)
		
	if Input.is_action_just_released("attack"):
		if not attacking: #prevent people from spamming attack button during animation
			if hold_time <1.0: 
				attack(100, "hit") 	
			else:
				attack(200, "heavy_hit")
			hold_time =0.0
		
	move_and_slide()

func attack (damage, _anim): #add back later 
	attacking = true 
	$Hitbox/ColorRect.show()
	
	for body in $Hitbox.get_overlapping_bodies(): 
		if body != self and body.has_method("take_damage"):
			body.take_damage(damage)
	
	await get_tree().create_timer(0.2).timeout #what does this line do
	$Hitbox/ColorRect.hide() #what is The cash icon and /colorrect for? 
	attacking=false
