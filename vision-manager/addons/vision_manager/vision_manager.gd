@tool
extends EditorPlugin


func _enable_plugin() -> void:
	# Add autoloads here.
	add_custom_type("VisionManagerComponent","Node3D",preload("res://addons/vision_manager/Component/vision_manager_component.gd"),preload("res://addons/icon_visibility.png"))
	print("Vison manager enabled!")


func _disable_plugin() -> void:
	# Remove autoloads here.
	remove_custom_type("VisionManagerComponent")
	print("Vison manager disabled!")


func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	pass


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	pass
