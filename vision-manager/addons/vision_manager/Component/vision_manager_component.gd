@tool
extends Node3D
signal body_entered(body: CharacterBody3D)
signal body_exited # Maybe will come in the future


@export_tool_button("Order") var orden : Callable = order_raycast

@export var raycasts : Array[RayCast3D] # List of raycast (they must be VisionManager's children)
@export var target_pos : Vector3 = Vector3(0,0,10) # Raycast direction
@export var vision_angle : float = 90 # Angle of vision for the Dummy
@export var rotation_angle : float = 0 # Added to the final angle
@export_flags_3d_physics var ray_collision_layers : int # Raycast collision layers

var n_of_raycast : int

func _ready() -> void:
	n_of_raycast = raycasts.size()

func _process(delta: float) -> void:
	n_of_raycast = raycasts.size()
	for i in range(n_of_raycast):
		if raycasts[i].is_colliding():
			emit_signal("body_entered",raycasts[i].get_collider())


func order_raycast() -> void:
	var undo_redo = EditorInterface.get_editor_undo_redo()
	n_of_raycast = raycasts.size()
	print("Ordering raycasts...")
	
	if n_of_raycast == 0:
		print("No raycasts in the array.")
		return
	
	var start_angle : float = -vision_angle / 2.0
	var angle_increment : float = 0.0
	
	if n_of_raycast > 1:
		angle_increment = vision_angle / (n_of_raycast - 1)
	
	for i in range(n_of_raycast): 
		print("Processing self index: ", i)
		var current_angle : float = start_angle + (float(i) * angle_increment) + rotation_angle

		raycasts[i].collision_mask = ray_collision_layers
		raycasts[i].target_position = target_pos
		raycasts[i].rotation_degrees.y = current_angle
	
	print("Raycasts ordered successfully!")

func _get_configuration_warnings() -> PackedStringArray:
	var warnings : Array[String] = []
	if n_of_raycast < 1:
		warnings.append("Requires at least 1 raycast!")
	
	return warnings
