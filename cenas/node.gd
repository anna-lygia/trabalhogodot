extends Node

var cenas_carros = preload("res://cenas/carros.tscn")
var pistas_rapidas_y = [93, 260 , 481]
var pistas_lentas_y = [152 , 206 , 315 , 376 , 426 , 544 , 600]
var score = 9 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HUD/placar.text = str(score)
	$HUD/mensagem.text = " "
	$HUD/Button.hide()
	$audiotema.play()


func _on_timercarrosrapidos_timeout() -> void:
	var carro = cenas_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_rapidas_y[randi_range(0, pistas_rapidas_y.size() - 1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randi_range(510,520),0))
	carro.set_linear_damp(0)


func _on_timercarroslentos_timeout() -> void:
	var carro = cenas_carros.instantiate()
	add_child(carro)
	var pista_y = pistas_lentas_y[randi_range(0, pistas_lentas_y.size() - 1)]
	carro.position = Vector2(-10, pista_y)
	carro.set_linear_velocity(Vector2(randi_range(310,320),0))
	carro.set_linear_damp(0)
	


func _on_player_pontua() -> void:
	if score <= 10:
		score += 1
		$HUD/placar.text = str(score)
		$audioponto.play()
	if score == 10:
		$HUD/mensagem.text = "You won!"
		$HUD/Button.show()
		$Timercarrosrapidos.stop()
		$timercarroslentos.stop()
		$audiotema.stop()
		$audiovitoria.play()
		$Player.speed = 0

func _on_hud_reinicia() -> void:
	get_tree().reload_current_scene()
