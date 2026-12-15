extends CharacterBody2D
class_name PlayerController

@export var move_speed: float = 120.0

var facing_direction: Vector2 = Vector2.DOWN

func _physics_process(_delta: float) -> void:
    var input_direction := Input.get_vector(
        "move_left",
        "move_right",
        "move_up",
        "move_down"
    )

    if input_direction.length_squared() > 0.0:
        facing_direction = input_direction.normalized()

    velocity = input_direction * move_speed
    move_and_slide()
