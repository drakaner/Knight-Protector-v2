extends Node2D

var HeroScene1 = preload("res://Objets/hero_1.tscn")
var HeroScene2 = preload("res://Objets/hero_2.tscn")
var HeroScene3 = preload("res://Objets/hero_3.tscn")
var GUIStatue = preload("res://Objets/gui_hud_statue.tscn")
var GUICoffreStockage = preload("res://Objets/gui_hud_coffre_stockage.tscn")
var GUIForgeron = preload("res://Objets/gui_forgeron.tscn")
var GUIArsenal = preload("res://Objets/gui_boutique_arsenal.tscn")
var GUIItems = preload("res://Objets/gui_boutique_items.tscn")
var GUIAlchimie = preload("res://Objets/gui_alchimie.tscn")
var GUIInventaire = preload("res://Objets/gui_inventaire.tscn")
var GUIEquipement = preload("res://Objets/gui_hud_equipement.tscn")

var hero = { rnd=randi_range(1, 3), img={}, current=0, gold=500 }
var gui_statue
var gui_coffre_stockage
var gui_forgeron
var gui_arsenal
var gui_items
var gui_alchimie
var gui_inventaire
var gui_equipement

var lst_ennemy = []

var isAttaque = false

@onready var gui_hero = get_node("gui_hudHero")

var scenes_ennemis = {
	"slime_3": preload("res://Objets/slime_3.tscn"),
	"demon_1": preload("res://Objets/demon_1.tscn"),
	"slime_2": preload("res://Objets/slime_2.tscn"),
	"demon_2": preload("res://Objets/demon_2.tscn"),
	"demon_3": preload("res://Objets/demon_3.tscn"),
	"zombie_2": preload("res://Objets/zombie_2.tscn"),
	"vampire_1": preload("res://Objets/vampire_1.tscn"),
	"vampire_2": preload("res://Objets/vampire_2.tscn"),
	"goblin_1": preload("res://Objets/goblin_1.tscn"),
	"golem_1": preload("res://Objets/golem_1.tscn"),
	"golem_2": preload("res://Objets/golem_2.tscn"),
	"ghost_1": preload("res://Objets/ghost_1.tscn"),
	"ghost_2": preload("res://Objets/ghost_2.tscn"),
	"ghost_3": preload("res://Objets/ghost_3.tscn"),
	"gnoll_1": preload("res://Objets/gnoll_1.tscn"),
	"gnoll_2": preload("res://Objets/gnoll_2.tscn"),
	"gnoll_3": preload("res://Objets/gnoll_3.tscn"),
	"beholder_1": preload("res://Objets/beholder_1.tscn"),
	"beholder_2": preload("res://Objets/beholder_2.tscn"),
	"beholder_3": preload("res://Objets/beholder_3.tscn"),
	"goblin_2": preload("res://Objets/goblin_2.tscn"),
	"golem_3": preload("res://Objets/golem_3.tscn"),
	"goblin_3": preload("res://Objets/goblin_3.tscn"),
	"vampire_3": preload("res://Objets/vampire_3.tscn"),
	"lizardman_1": preload("res://Objets/lizardman_1.tscn"),
	"lizardman_2": preload("res://Objets/lizardman_2.tscn"),
	"lizardman_3": preload("res://Objets/lizardman_3.tscn"),
	# "slime_1": preload("res://Objets/slime_1.tscn"),
}

func create_ennemi(type: String, pArea: String, pos: Vector2) -> Node2D:
	var ennemi = scenes_ennemis[type].instantiate()
	ennemi.position = pos
	ennemi.area = pArea
	
	add_child(ennemi)          # ou un nœud conteneur dédié
	ennemi.add_to_group("ennemis")
	return ennemi
	


func _Sgui_open(pTypeGui):
	var sizeScreen = get_viewport().get_visible_rect().size
	if pTypeGui == "statue":
		gui_statue = GUIStatue.instantiate()
		add_child(gui_statue)
		gui_statue.offset = Vector2(sizeScreen.x/2-150, 0)
		gui_statue.isPanelClose = false
	elif pTypeGui == "coffre_stockage":
		gui_coffre_stockage = GUICoffreStockage.instantiate()
		add_child(gui_coffre_stockage)
		gui_coffre_stockage.offset = Vector2(sizeScreen.x/2-150, sizeScreen.y/2-155)
		gui_coffre_stockage.isPanelClose = false
	elif pTypeGui == "forgeron":
		gui_forgeron = GUIForgeron.instantiate()
		add_child(gui_forgeron)
		gui_forgeron.offset = Vector2(sizeScreen.x/2-220, sizeScreen.y/2-130)
		gui_forgeron.isPanelClose = false
	elif pTypeGui == "arsenal":
		gui_arsenal = GUIArsenal.instantiate()
		add_child(gui_arsenal)
		gui_arsenal.offset = Vector2(sizeScreen.x/2-150, sizeScreen.y/2-185)
		gui_arsenal.isPanelClose = false
	elif pTypeGui == "items":
		gui_items = GUIItems.instantiate()
		add_child(gui_items)
		gui_items.offset = Vector2(sizeScreen.x/2-150, sizeScreen.y/2-185)
		gui_items.isPanelClose = false
	elif pTypeGui == "alchimie":
		gui_alchimie = GUIAlchimie.instantiate()
		add_child(gui_alchimie)
		gui_alchimie.offset = Vector2(sizeScreen.x/2-220, sizeScreen.y/2-130)
		gui_alchimie.isPanelClose = false
	elif pTypeGui == "inventaire":
		hero.img[hero.current].isGuiOpen = true
		gui_inventaire = GUIInventaire.instantiate()
		add_child(gui_inventaire)
		#gui_inventaire.scene_gameplay = self
		gui_inventaire.offset = Vector2(sizeScreen.x/2-300, sizeScreen.y/2-100)
		gui_inventaire.isPanelClose = false
	elif pTypeGui == "hero":
		if hero.img[hero.current].isGuiOpen == false:
			print("HERO JE TEST SI CETTE AVANT ETAPE MARCHE OU BIEN ")
			
			hero.img[hero.current].isGuiOpen = true
			gui_equipement = GUIEquipement.instantiate()
			add_child(gui_equipement)
			gui_equipement.offset = Vector2(sizeScreen.x/2-300, sizeScreen.y/2-100)
			gui_equipement.isPanelClose = false
		
	#print("jouvre le gui de type : ", pTypeGui)
	#print("OOOOOOOAAAAAAAAAAAAHHHHHHHH : ",hero.img[hero.current].isGuiStatueOpen)

func demarreJeu():
	hero.rnd = randi_range(1, 3)
	if hero.rnd == 1:
		hero.img[0] = HeroScene1.instantiate()
		hero.current = 0
		DataSave.hero.current = hero.current
		DataSave.hero.vieMax = 50
		DataSave.hero.vie = DataSave.hero.vieMax
		DataSave.hero.manaMax = 15
		DataSave.hero.mana = DataSave.hero.manaMax
		DataSave.hero.puissance = 10
		DataSave.hero.enduranceMax = 70
		DataSave.hero.endurance = DataSave.hero.enduranceMax
		DataSave.hero.regene_endurance = 2
		DataSave.hero.attaque = 9
		DataSave.hero.defense = 9
		DataSave.hero.xp = 0
		DataSave.hero.xpMax = 100
		DataSave.hero.level = 1
	elif hero.rnd == 2:
		hero.img[1] = HeroScene2.instantiate()
		hero.current = 1
		DataSave.hero.current = hero.current
		DataSave.hero.vieMax = 100
		DataSave.hero.vie = DataSave.hero.vieMax
		DataSave.hero.manaMax = 15
		DataSave.hero.mana = DataSave.hero.manaMax
		DataSave.hero.puissance = 10
		DataSave.hero.enduranceMax = 25
		DataSave.hero.endurance = DataSave.hero.enduranceMax
		DataSave.hero.regene_endurance = 1
		DataSave.hero.attaque = 5
		DataSave.hero.defense = 15
		DataSave.hero.xp = 0
		DataSave.hero.xpMax = 100
		DataSave.hero.level = 1
	elif hero.rnd == 3:
		hero.img[2] = HeroScene3.instantiate()
		hero.current = 2
		DataSave.hero.current = hero.current
		DataSave.hero.vieMax = 35
		DataSave.hero.vie = DataSave.hero.vieMax
		DataSave.hero.manaMax = 15
		DataSave.hero.mana = DataSave.hero.manaMax
		DataSave.hero.puissance = 20
		DataSave.hero.enduranceMax = 90
		DataSave.hero.endurance = DataSave.hero.enduranceMax
		DataSave.hero.regene_endurance = 3
		DataSave.hero.attaque = 15
		DataSave.hero.defense = 5
		DataSave.hero.xp = 0
		DataSave.hero.xpMax = 100
		DataSave.hero.level = 1
	
	$YSortHeros.add_child(hero.img[hero.current])
	print("Le hero rnd choisie est : ",hero.rnd)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	demarreJeu()
	lst_ennemy.append( create_ennemi("slime_3", "area_slime_3", Vector2(300, -200)))
	lst_ennemy.append( create_ennemi("slime_3", "area_slime_3", Vector2(-300, -200)))
	lst_ennemy.append( create_ennemi("demon_1", "area_demon_1", Vector2(500, -100)))
	lst_ennemy.append( create_ennemi("slime_2", "area_slime_2", Vector2(100, -150)))
	lst_ennemy.append( create_ennemi("demon_2", "area_demon_2", Vector2(-100, -150)))
	lst_ennemy.append( create_ennemi("demon_3", "area_demon_3", Vector2(-100, -350)))
	lst_ennemy.append( create_ennemi("zombie_2", "area_zombie_2", Vector2(100, -700)))
	lst_ennemy.append( create_ennemi("vampire_1", "area_vampire_1", Vector2(250, -600)))
	lst_ennemy.append( create_ennemi("vampire_2", "area_vampire_2", Vector2(250, -400)))
	lst_ennemy.append( create_ennemi("goblin_1", "area_goblin_1", Vector2(400, -400)))
	lst_ennemy.append( create_ennemi("golem_1", "area_golem_1", Vector2(400, -300)))
	lst_ennemy.append( create_ennemi("golem_2", "area_golem_2", Vector2(520, -300)))
	lst_ennemy.append( create_ennemi("ghost_1", "area_ghost_1", Vector2(700, -300)))
	lst_ennemy.append( create_ennemi("ghost_2", "area_ghost_2", Vector2(850, -300)))
	lst_ennemy.append( create_ennemi("ghost_3", "area_ghost_3", Vector2(1000, -300)))
	lst_ennemy.append( create_ennemi("gnoll_1", "area_gnoll_1", Vector2(1000, -500)))
	lst_ennemy.append( create_ennemi("gnoll_2", "area_gnoll_2", Vector2(1000, -700)))
	lst_ennemy.append( create_ennemi("gnoll_3", "area_gnoll_3", Vector2(1200, -700)))
	lst_ennemy.append( create_ennemi("beholder_1", "area_beholder_1", Vector2(1500, -700)))
	lst_ennemy.append( create_ennemi("beholder_2", "area_beholder_2", Vector2(1700, -700)))
	lst_ennemy.append( create_ennemi("beholder_3", "area_beholder_3", Vector2(1900, -700)))
	lst_ennemy.append( create_ennemi("goblin_2", "area_goblin_2", Vector2(1900, -400)))
	lst_ennemy.append( create_ennemi("golem_3", "area_golem_3", Vector2(1550, -400)))
	lst_ennemy.append( create_ennemi("goblin_3", "area_goblin_3", Vector2(1750, -400)))
	lst_ennemy.append( create_ennemi("vampire_3", "area_vampire_3", Vector2(2000, -400)))
	lst_ennemy.append( create_ennemi("lizardman_1", "area_lizardman_1", Vector2(2300, -400)))
	lst_ennemy.append( create_ennemi("lizardman_2", "area_lizardman_2", Vector2(2600, -400)))
	lst_ennemy.append( create_ennemi("lizardman_3", "area_lizardman_3", Vector2(2900, -400)))
	#Bon la creation dynamique à l'air de marcher, maintenant la prochaine fois faut que je code le système de suppression d'objet avec la recommandation de claude car faut le retirer de la liste avec la methode que je connait plus il faut faire un queuefree() pour retirer l'objet du jeu c'est une double suppression a faire 
	
	
	hero.img[hero.current].connect("guiStatueOpen", Callable(self, "_Sgui_open"))
	hero.img[hero.current].connect("guiCoffreStockage", Callable(self, "_Sgui_open"))
	hero.img[hero.current].connect("guiForgeronOpen", Callable(self, "_Sgui_open"))
	hero.img[hero.current].connect("guiArsenalOpen", Callable(self, "_Sgui_open"))
	hero.img[hero.current].connect("guiItemOpen", Callable(self, "_Sgui_open"))
	hero.img[hero.current].connect("guiAlchimieOpen", Callable(self, "_Sgui_open"))
	gui_hero.connect("guiHeroOpen", Callable(self, "_Sgui_open"))

func gestuinInterfaceUI():
	if Input.is_action_just_pressed("i"):
		if hero.img[hero.current].isGuiOpen == false:
			_Sgui_open("inventaire")
	
	if gui_statue != null:
		
		if gui_statue.isPanelClose == true:
			hero.img[hero.current].isGuiStatueOpen = false
			hero.img[hero.current].isGuiOpen = false
			gui_statue.queue_free()
	elif gui_coffre_stockage != null:
		if gui_coffre_stockage.isPanelClose == true:
			hero.img[hero.current].isGuiCoffreStockageOpen = false
			hero.img[hero.current].isGuiOpen = false
			gui_coffre_stockage.queue_free()
	elif gui_forgeron != null:
		if gui_forgeron.isPanelClose == true:
			hero.img[hero.current].isGuiForgeronOpen = false
			hero.img[hero.current].isGuiOpen = false
			gui_forgeron.queue_free()
	elif gui_arsenal != null:
		if gui_arsenal.isPanelClose == true:
			hero.img[hero.current].isGuiArsenalOpen = false
			hero.img[hero.current].isGuiOpen = false
			gui_arsenal.queue_free()
	elif gui_items != null:
		if gui_items.isPanelClose == true:
			hero.img[hero.current].isGuiItemOpen = false
			hero.img[hero.current].isGuiOpen = false
			gui_items.queue_free()
	elif gui_alchimie != null:
		if gui_alchimie.isPanelClose == true:
			hero.img[hero.current].isGuiAlchimieOpen = false
			hero.img[hero.current].isGuiOpen = false
			gui_alchimie.queue_free()
	elif gui_inventaire != null:
		if gui_inventaire.isPanelClose == true:
			hero.img[hero.current].isGuiOpen = false
			gui_inventaire.queue_free()
	elif gui_equipement != null:
		if gui_equipement.isPanelClose == false:
			hero.img[hero.current].isGuiOpen = true
		if gui_equipement.isPanelClose == true:
			hero.img[hero.current].isGuiOpen = false
			gui_equipement.queue_free()


func gestion_collide_heros(delta: float, pH_A_D_x, pH_A_D_y, pH_A_L_x, pH_A_L_y, pH_A_U_x, pH_A_U_y, pH_A_R_x, pH_A_R_y, pHeroCurrent):
	if hero.img[pHeroCurrent].Animated.animation == "attack_down" or hero.img[pHeroCurrent].Animated.animation == "attack_left" or hero.img[pHeroCurrent].Animated.animation == "attack_up" or hero.img[pHeroCurrent].Animated.animation == "attack_right" :
		if hero.img[pHeroCurrent].Animated.frame == hero.img[pHeroCurrent].Animated.sprite_frames.get_frame_count("attack_down") - 1:
			isAttaque = false
	if Input.is_action_just_pressed("button_left") and isAttaque == false:
		isAttaque = true
		if lst_ennemy.size() > 0:
			if lst_ennemy != null:
				for e in range(0, lst_ennemy.size()):
					var ennemy = lst_ennemy[e]
					if ennemy.b_death == false:
						if (hero.img[pHeroCurrent].position.x + pH_A_D_x) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x - ennemy.HAUT_X_NEGATIF and (hero.img[pHeroCurrent].position.x + pH_A_D_x) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x + ennemy.HAUT_X_POSITIF and (hero.img[pHeroCurrent].position.y + pH_A_D_y) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y - ennemy.HAUT_Y_NEGATIF and (hero.img[pHeroCurrent].position.y + pH_A_D_y) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y + ennemy.HAUT_Y_POSITIF :
							if hero.img[pHeroCurrent].Animated.animation == "idle_down" or hero.img[pHeroCurrent].Animated.animation == "walk_down" or hero.img[pHeroCurrent].Animated.animation == "run_down" or hero.img[pHeroCurrent].Animated.animation == "attack_down" or hero.img[pHeroCurrent].Animated.animation == "dash" or hero.img[pHeroCurrent].Animated.animation == "sort_down": 
								print("COTER HAUT !:! je touche le slime")
								if DataSave.hero.attaque + DataSave.addStatAttaque > ennemy.nb_stat_defense:
									ennemy.nb_stat_vie -= (DataSave.hero.attaque + DataSave.addStatAttaque) - ennemy.nb_stat_defense
								else:
									print("Aucun dégats !")
								#Faut mettre -10 dans les conditions superieur ou egal pour le x et y et sur le inferieur ne rien soustraire de plus car c'est sur quand on verifie la partie superieur ou egal ou la il a un decalage chelou 
								#SI TU AS OUBLIER REGARDE LA CONSOLE AVEC LES PRINT EN GROS LE GLOBAL POSITION CEST COMME LE HERO DONC SA SERT A RIEN ET FAUT FAIRE HERO NORMAL PLUS LE DECALAGE DE LA POSITION LOCAL DU COLLIDE ET PAS DE AREA 
						
						if (hero.img[pHeroCurrent].position.x + pH_A_L_x) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x - ennemy.DROIT_X_NEGATIF and (hero.img[pHeroCurrent].position.x + pH_A_L_x) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x + ennemy.DROIT_X_POSITIF and (hero.img[pHeroCurrent].position.y + pH_A_L_y) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y - ennemy.DROIT_Y_NEGATIF and (hero.img[pHeroCurrent].position.y + pH_A_L_y) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y + ennemy.DROIT_Y_POSITIF :
							if hero.img[pHeroCurrent].Animated.animation == "idle_left" or hero.img[pHeroCurrent].Animated.animation == "walk_left" or hero.img[pHeroCurrent].Animated.animation == "run_left" or hero.img[pHeroCurrent].Animated.animation == "attack_left" or hero.img[pHeroCurrent].Animated.animation == "dash" or hero.img[pHeroCurrent].Animated.animation == "sort_left":
								print("COTER DROIT !:! test sur la position du petit variable : ", pH_A_L_x)
								if DataSave.hero.attaque + DataSave.addStatAttaque > ennemy.nb_stat_defense:
									ennemy.nb_stat_vie -= (DataSave.hero.attaque + DataSave.addStatAttaque) - ennemy.nb_stat_defense
								else:
									print("Aucun dégats !")
						
						if (hero.img[pHeroCurrent].position.x + pH_A_U_x) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x - ennemy.BAS_X_NEGATIF and (hero.img[pHeroCurrent].position.x + pH_A_U_x) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x + ennemy.BAS_X_POSITIF and (hero.img[pHeroCurrent].position.y + pH_A_U_y) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y - ennemy.BAS_Y_NEGATIF and (hero.img[pHeroCurrent].position.y + pH_A_U_y) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y + ennemy.BAS_Y_POSITIF :
							if hero.img[pHeroCurrent].Animated.animation == "idle_up" or hero.img[pHeroCurrent].Animated.animation == "walk_up" or hero.img[pHeroCurrent].Animated.animation == "run_up" or hero.img[pHeroCurrent].Animated.animation == "attack_up" or hero.img[pHeroCurrent].Animated.animation == "dash" or hero.img[pHeroCurrent].Animated.animation == "sort_up":
								print("COTER BAS !:! test sur la position du petit variable : ", pH_A_U_x)
								if DataSave.hero.attaque + DataSave.addStatAttaque > ennemy.nb_stat_defense:
									ennemy.nb_stat_vie -= (DataSave.hero.attaque + DataSave.addStatAttaque) - ennemy.nb_stat_defense
								else:
									print("Aucun dégats !")
						
						if (hero.img[pHeroCurrent].position.x + pH_A_R_x) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x - ennemy.GAUCHE_X_NEGATIF and (hero.img[pHeroCurrent].position.x + pH_A_R_x) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.x + ennemy.GAUCHE_X_POSITIF and (hero.img[pHeroCurrent].position.y + pH_A_R_y) >= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y - ennemy.GAUCHE_Y_NEGATIF and (hero.img[pHeroCurrent].position.y + pH_A_R_y) <= lst_ennemy[e].get_node_or_null(ennemy.area).global_position.y + ennemy.GAUCHE_Y_POSITIF :
							if hero.img[pHeroCurrent].Animated.animation == "idle_right" or hero.img[pHeroCurrent].Animated.animation == "walk_right" or hero.img[pHeroCurrent].Animated.animation == "run_right" or hero.img[pHeroCurrent].Animated.animation == "attack_right" or hero.img[pHeroCurrent].Animated.animation == "dash" or hero.img[pHeroCurrent].Animated.animation == "sort_right":
								print("COTER GAUCHE !:! test sur la position du petit variable : ", pH_A_R_x)
								if DataSave.hero.attaque + DataSave.addStatAttaque > ennemy.nb_stat_defense:
									ennemy.nb_stat_vie -= (DataSave.hero.attaque + DataSave.addStatAttaque) - ennemy.nb_stat_defense
								else:
									print("Aucun dégats !")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var h0_atk_down_x
	var h0_atk_down_y
	var h0_atk_left_x
	var h0_atk_left_y
	var h0_atk_right_x
	var h0_atk_right_y
	var h0_atk_up_x
	var h0_atk_up_y
	
	var h1_atk_down_x
	var h1_atk_down_y
	var h1_atk_left_x
	var h1_atk_left_y
	var h1_atk_right_x
	var h1_atk_right_y
	var h1_atk_up_x
	var h1_atk_up_y
	
	var h2_atk_down_x
	var h2_atk_down_y
	var h2_atk_left_x
	var h2_atk_left_y
	var h2_atk_right_x
	var h2_atk_right_y
	var h2_atk_up_x
	var h2_atk_up_y
	
	# Parcourir à l'envers
	for i in range(lst_ennemy.size() - 1, -1, -1):
		var e = lst_ennemy[i]
		#print("ennemy list : ", i)
		if e.nb_stat_vie <= 0:
			e.b_death = true
			if e.b_bool_death == true:
				DataSave.hero.xp += e.nb_gain_xp
				DataSave.hero.gold += randi_range(25, 80)
				lst_ennemy.remove_at(i)
				e.queue_free() 
	
	if DataSave.hero.xp >= DataSave.hero.xpMax:
		DataSave.hero.xp = 0
		DataSave.hero.level += 1
		DataSave.hero.xpMax += 5
		DataSave.hero.vieMax += randi_range(0, 15)
		DataSave.hero.manaMax += randi_range(0, 10)
		DataSave.hero.attaque += randi_range(0, 3)
		DataSave.hero.defense += randi_range(0, 3)
		DataSave.hero.puissance += randi_range(0, 3)
		DataSave.hero.regene_endurance += randi_range(0, 1)
		DataSave.hero.enduranceMax += randi_range(0, 1)
		DataSave.hero.vie = DataSave.hero.vieMax
		DataSave.hero.mana = DataSave.hero.manaMax
		print("level up !")
		#Je laisse comme ça pour le moment mais faudra l'améliorer
	
	if hero.current == 0:
		h0_atk_down_x = hero.img[0].get_node("area_attack_down_h1/CollisionShape2D").position.x
		h0_atk_down_y = hero.img[0].get_node("area_attack_down_h1/CollisionShape2D").position.y
		h0_atk_left_x = hero.img[0].get_node("area_attack_left_h1/CollisionShape2D").position.x
		h0_atk_left_y = hero.img[0].get_node("area_attack_left_h1/CollisionShape2D").position.y
		h0_atk_right_x = hero.img[0].get_node("area_attack_right_h1/CollisionShape2D").position.x
		h0_atk_right_y = hero.img[0].get_node("area_attack_right_h1/CollisionShape2D").position.y
		h0_atk_up_x = hero.img[0].get_node("area_attack_up_h1/CollisionShape2D").position.x
		h0_atk_up_y = hero.img[0].get_node("area_attack_up_h1/CollisionShape2D").position.y
		gestion_collide_heros(delta, h0_atk_down_x, h0_atk_down_y, h0_atk_left_x, h0_atk_left_y, h0_atk_up_x, h0_atk_up_y, h0_atk_right_x, h0_atk_right_y, hero.current)
		
	
	if hero.current == 1:
		h1_atk_down_x = hero.img[1].get_node("area_attack_down_h2/CollisionShape2D").position.x
		h1_atk_down_y = hero.img[1].get_node("area_attack_down_h2/CollisionShape2D").position.y
		h1_atk_left_x = hero.img[1].get_node("area_attack_left_h2/CollisionShape2D").position.x
		h1_atk_left_y = hero.img[1].get_node("area_attack_left_h2/CollisionShape2D").position.y
		h1_atk_right_x = hero.img[1].get_node("area_attack_right_h2/CollisionShape2D").position.x
		h1_atk_right_y = hero.img[1].get_node("area_attack_right_h2/CollisionShape2D").position.y
		h1_atk_up_x = hero.img[1].get_node("area_attack_up_h2/CollisionShape2D").position.x
		h1_atk_up_y = hero.img[1].get_node("area_attack_up_h2/CollisionShape2D").position.y
		gestion_collide_heros(delta, h1_atk_down_x, h1_atk_down_y, h1_atk_left_x, h1_atk_left_y, h1_atk_up_x, h1_atk_up_y, h1_atk_right_x, h1_atk_right_y, hero.current)
	
	if hero.current == 2:
		h2_atk_down_x = hero.img[2].get_node("area_attack_down_h3/CollisionShape2D").position.x
		h2_atk_down_y = hero.img[2].get_node("area_attack_down_h3/CollisionShape2D").position.y
		h2_atk_left_x = hero.img[2].get_node("area_attack_left_h3/CollisionShape2D").position.x
		h2_atk_left_y = hero.img[2].get_node("area_attack_left_h3/CollisionShape2D").position.y
		h2_atk_right_x = hero.img[2].get_node("area_attack_right_h3/CollisionShape2D").position.x
		h2_atk_right_y = hero.img[2].get_node("area_attack_right_h3/CollisionShape2D").position.y
		h2_atk_up_x = hero.img[2].get_node("area_attack/collide_attack").position.x
		h2_atk_up_y = hero.img[2].get_node("area_attack/collide_attack").position.y
		gestion_collide_heros(delta, h2_atk_down_x, h2_atk_down_y, h2_atk_left_x, h2_atk_left_y, h2_atk_up_x, h2_atk_up_y, h2_atk_right_x, h2_atk_right_y, hero.current)
	
	#Maintenant faire en sorte que le code rentre une seule fois, puis soustraire la vie du monstre, puis le faire animer bouger pour voir si ca marche toujours puis creer une factory a la gamecodeur pour creer des ennemy dynamiquement puis faire pareils avec les autres monstres et boss du jeu 
	gestuinInterfaceUI()
