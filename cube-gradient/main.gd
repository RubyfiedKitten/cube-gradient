extends Node3D

const CUBE = preload("uid://dp4lygxy1pnrl")
@onready var camera: Camera3D = $Camera3D
@onready var label: Label = $Camera3D/Label
@onready var babies: Node = $babies
@onready var limit_slider: HSlider = $Camera3D/HSlider
@onready var scale_slider: HSlider = $Camera3D/HSlider2

var limit : float = 3
var posscale : float = 1.4

func _ready() -> void:
	summon_Cubes()

func summon_Cubes():
	for x in limit:
		for y in limit:
			for z in limit:
				var new_cube = CUBE.instantiate()
				babies.add_child(new_cube)
				new_cube.position = Vector3(x - limit/2, y - limit/2, z - limit/2) * posscale
				new_cube.material.albedo_color = Color(x, y, z) / limit

	camera.position = Vector3(4, 3.2, 4) * limit / 2 
	label.text = "limit: " + str(int(limit)) + "\n\nscale: " + str(posscale) 

func _on_h_slider_drag_ended(_value_changed: bool) -> void:
	clear()
	limit = limit_slider.value
	summon_Cubes()

func _on_h_slider_2_drag_ended(_value_changed: bool) -> void:
	clear()
	posscale = scale_slider.value
	summon_Cubes()

func clear():
	var cubes = babies.get_children()
	for baby in cubes:
		baby.queue_free()
