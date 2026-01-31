extends Sprite2D

var init_y_pos: float = -360

@export var fall_speed: float = 2.0

var has_passed: bool = false
var pass_treshold = 300.0
func _init() -> void:
	set_process(false)


func _process(delta: float) -> void:
	global_position += Vector2(0, fall_speed)
	
	if global_position.y > pass_treshold and not $Timer.is_stopped():
		$Timer.stop()
		has_passed = true
		
	if global_position.y > get_viewport_rect().end.y:
		queue_free()
		
func Setup(target_x: float, target_frame: int):
	global_position = Vector2(target_x, init_y_pos)
	frame = target_frame
	set_process(true)
