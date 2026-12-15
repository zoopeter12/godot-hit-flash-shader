# Hit Flash 2D shader for Godot 4

**By Real Group. Made with an AI assistant (Claude).** Tested in Godot 4.3, 4.5, 4.6 and 4.7.2
(Forward+, Mobile and Compatibility renderers, Windows). Other Godot 4 versions and other
operating systems have not been tested.

Flash a 2D sprite to any colour when it takes a hit. One file, 17 lines, MIT licensed.

![Hit flash demo](hit-flash.gif)

## How to use

1. Copy [`hit_flash_2d.gdshader`](hit_flash_2d.gdshader) into your project.
2. Select your Sprite2D (or any CanvasItem) > Material > New ShaderMaterial > Shader = this file.
3. Animate `flash_amount` from 1 to 0 when the character is hit:

```gdscript
func hit() -> void:
	material.set_shader_parameter("flash_amount", 1.0)
	create_tween().tween_property(material, "shader_parameter/flash_amount", 0.0, 0.2)
```

## Parameters

| Parameter | Range | Default | What it does |
|---|---|---|---|
| `flash_color` | colour | white | Colour the sprite is pushed toward. Its alpha scales the effect. |
| `flash_amount` | 0 - 1 | 0 | 0 = sprite unchanged, 1 = full flash. |
| `additive_mix` | 0 - 1 | 0 | 0 = solid colour fill, 1 = additive brighten. |

The sprite keeps its shape and alpha; only its colour changes.

Sprites that share one material flash together. Turn on "Local to Scene" on the material, or give
each sprite its own material.

## Try it in the browser

[Stylized Shader Playground](https://deckhand-tools.itch.io/stylized-shader-playground) - free, runs
in the browser, lets you drag the parameters of this shader and two other 2D shaders.

## More shaders

This file is one of eight in the paid
[Stylized Shader Pack for Godot 4](https://deckhand-tools.itch.io/stylized-shader-pack)
(toon, outline, dissolve, hologram, force field). The pack has its own license; only this
repository is MIT.

## License

[MIT](LICENSE). Use it in any project, commercial included. No credit required.
