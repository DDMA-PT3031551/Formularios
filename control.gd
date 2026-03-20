extends Control


@onready var input_nome = $VBoxContainer/InputNome
@onready var input_email = $VBoxContainer/InputEmail
@onready var input_senha = $VBoxContainer/InputSenha
@onready var input_confirmar_senha = $VBoxContainer/InputConfirmarSenha
@onready var botao_cadastrar = $VBoxContainer/BotaoCadastrar
@onready var label_mensagem = $VBoxContainer/LabelMensagem

func _ready():
	botao_cadastrar.pressed.connect(_on_botao_cadastrar_pressed)

func _on_botao_cadastrar_pressed():
	var nome = input_nome.text.strip_edges()
	var email = input_email.text.strip_edges()
	var senha = input_senha.text
	var confirmar_senha = input_confirmar_senha.text

	# Validação do Nome
	if nome == "":
		mostrar_mensagem("Erro: O nome não pode estar em branco.", Color.RED)
		return 

	# Validação do E-mail
	if email == "" or not "@" in email or not "." in email:
		mostrar_mensagem("Erro: Insira um e-mail válido com '@' e '.'.", Color.RED)
		return

	# Validação da Senha
	if senha.length() < 6:
		mostrar_mensagem("Erro: A senha deve ter no mínimo 6 caracteres.", Color.RED)
		return

	# Validação da Confirmação de Senha
	if senha != confirmar_senha:
		mostrar_mensagem("Erro: As senhas não coincidem.", Color.RED)
		return

	
	mostrar_mensagem("Cadastro realizado com sucesso!", Color.GREEN)
	

	_limpar_campos()

func mostrar_mensagem(texto: String, cor: Color):
	label_mensagem.text = texto
	label_mensagem.add_theme_color_override("font_color", cor)

func _limpar_campos():
	input_nome.text = ""
	input_email.text = ""
	input_senha.text = ""
	input_confirmar_senha.text = ""
