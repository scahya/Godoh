extends Node2D

@onready var ray_cast_btm_right: RayCast2D = $RayCastBtmRight
@onready var ray_cast_btm_left: RayCast2D = $RayCastBtmLeft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 60

var dir = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !ray_cast_btm_right.is_colliding():
		dir = -1
		animated_sprite.flip_h = true
	if !ray_cast_btm_left.is_colliding():
		dir = 1
		animated_sprite.flip_h = false
	
	position.x += dir * SPEED * delta
