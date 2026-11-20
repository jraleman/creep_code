extends RefCounted

## The keeper and observatory relics, from the same immutable meshes as play.
const Helpers = preload("res://tools/cover_art_helpers.gd")
const Models = preload("res://games/creep_code/art/toy_models.gd")
const Palette = preload("res://games/creep_code/art/palette.gd")


## An orbital puzzle print, with room for the real keeper and floating keystone.
static func design() -> Dictionary:
	return {
		"paper": Color("182846"), "ink": Color("f4daa5"), "accent": Color("72a7e1"),
		"motif": "orbits", "camera": Vector3(12, 14, 0),
		"photo": Rect2(30, 325, 964, 620),
		"lettering": [
			{"text": "CREEP", "at": Vector2(55, 163), "size": 165, "font": "mono"},
			{"text": "CODE", "at": Vector2(51, 334), "size": 199, "font": "mono"},
			{"text": "FIND THE PATTERN.", "at": Vector2(62, 982), "size": 40, "font": "mono"},
		],
	}


## Photography changes transforms only; the ritual never runs or grants progress.
static func build(parent: Node) -> Node:
	var root := Helpers.group(parent)
	var material := Palette.painted_material()
	var portal := Helpers.mesh(root, Models.mesh(&"portal"), material, Vector3(0.65, 0, -0.6))
	portal.scale = Vector3.ONE * 0.75
	var keeper := Helpers.mesh(root, Models.mesh(&"keeper"), material, Vector3(-0.8, 0, 0.6))
	keeper.scale = Vector3.ONE * 1.3
	keeper.rotation_degrees.y = -14
	var crystal := Helpers.mesh(root, Models.mesh(&"keystone"), material, Vector3(0.7, 1.5, 0.4))
	crystal.scale = Vector3.ONE * 1.5
	crystal.rotation_degrees.z = -16
	return root
