// Hit / damage flash for 2D sprites.
// Use: CanvasItem > Material > New ShaderMaterial > Shader = this file, then animate flash_amount
// from 1 to 0 when the character takes a hit (Tween or AnimationPlayer). At 0 the sprite is unchanged.
// The sprite keeps its shape and alpha; only its colour is pushed toward flash_color.
// additive_mix blends from a solid colour fill (0) to an additive brighten (1).
shader_type canvas_item;

uniform vec4 flash_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float flash_amount : hint_range(0.0, 1.0) = 0.0;
uniform float additive_mix : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	float amount = flash_amount * flash_color.a;
	vec3 solid = mix(COLOR.rgb, flash_color.rgb, amount);
	vec3 added = COLOR.rgb + flash_color.rgb * amount;
	COLOR.rgb = mix(solid, added, additive_mix);
}
