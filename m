From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pixelorama: doesn't launch
Date: Mon, 19 May 2025 01:06:10 +0000
Message-ID: <408564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408564
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When the user tries to launch Pixelorama, the splash shows up, but then disappears, without the program starting.

If they launched it from a console, they will see it spit out a pile of errors.

### Steps to reproduce

1. Ensure you are on the latest unstable version of NixOS. This issue may not occur on stable.
2. Run `nix-shell -p pixelorama --run "pixelorama"` and see the chaos that ensues.

### Expected behaviour

The program starts up like normal, ready for use.

### Screenshots

_No response_

### Relevant log output

```console
Godot Engine v4.3.stable.nixpkgs.77dcf97d8 - https://godotengine.org
glx: failed to create dri3 screen
failed to load driver: nouveau
OpenGL API 4.6 (Core Profile) Mesa 25.0.6 - Compatibility - Using Device: Intel - Mesa Intel(R) Graphics (RPL-S)

...

SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:661)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:683)
SCRIPT ERROR: Parse Error: Cannot infer the type of "coords" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:684)
SCRIPT ERROR: Parse Error: Cannot infer the type of "index" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:685)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:705)
SCRIPT ERROR: Parse Error: Cannot infer the type of "coords" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:706)
SCRIPT ERROR: Parse Error: Cannot infer the type of "index" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:707)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:733)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/Canvas/Grid.gd:-1)
ERROR: Failed to load script "res://src/UI/Canvas/Grid.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:45)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:237)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:238)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/Canvas/Indicators.gd:-1)
ERROR: Failed to load script "res://src/UI/Canvas/Indicators.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:45)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:237)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:238)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/Canvas/Previews.gd:-1)
ERROR: Failed to load script "res://src/UI/Canvas/Previews.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/UI/Canvas/Gizmos3D.gd:13)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/UI/Canvas/Gizmos3D.gd:14)
ERROR: Failed to load script "res://src/UI/Canvas/Gizmos3D.gd" with error "Parse error".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Could not resolve external class member "cells".
          at: GDScript::reload (res://src/UI/Canvas/TileModeIndices.gd:18)
ERROR: Failed to load script "res://src/UI/Canvas/TileModeIndices.gd" with error "Parse error".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:17)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:26)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:302)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:351)
SCRIPT ERROR: Parse Error: Cannot infer the type of "coords" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:369)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:413)
SCRIPT ERROR: Parse Error: Cannot infer the type of "coords" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:414)
SCRIPT ERROR: Parse Error: Cannot infer the type of "index" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:419)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:539)
SCRIPT ERROR: Parse Error: Cannot infer the type of "tmp_index" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:540)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:566)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:574)
SCRIPT ERROR: Parse Error: Cannot infer the type of "coords" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:575)
SCRIPT ERROR: Parse Error: Cannot infer the type of "index" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:582)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:661)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:683)
SCRIPT ERROR: Parse Error: Cannot infer the type of "coords" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:684)
SCRIPT ERROR: Parse Error: Cannot infer the type of "index" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:685)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:705)
SCRIPT ERROR: Parse Error: Cannot infer the type of "coords" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:706)
SCRIPT ERROR: Parse Error: Cannot infer the type of "index" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:707)
SCRIPT ERROR: Parse Error: Cannot infer the type of "cell" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Classes/Cels/CelTileMap.gd:733)
SCRIPT ERROR: Parse Error: Could not resolve external class member "colors".
          at: GDScript::reload (res://src/Classes/ImageExtended.gd:82)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/Timeline/AnimationTimeline.gd:-1)
ERROR: Failed to load script "res://src/UI/Timeline/AnimationTimeline.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:45)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:237)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:238)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/ColorPickers/ColorPicker.gd:-1)
ERROR: Failed to load script "res://src/UI/ColorPickers/ColorPicker.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:45)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:237)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:238)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/GlobalToolOptions/GlobalToolOptions.gd:-1)
ERROR: Failed to load script "res://src/UI/GlobalToolOptions/GlobalToolOptions.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:45)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:237)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:238)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/GlobalToolOptions/DynamicsPanel.gd:-1)
ERROR: Failed to load script "res://src/UI/GlobalToolOptions/DynamicsPanel.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Could not resolve external class member "palettes".
          at: GDScript::reload (res://src/Palette/PalettePanel.gd:78)
ERROR: Failed to load script "res://src/Palette/PalettePanel.gd" with error "Parse error".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Palette/Palette.gd:21)
SCRIPT ERROR: Parse Error: Cannot infer the type of "new_colors" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:82)
SCRIPT ERROR: Parse Error: Cannot infer the type of "sorted_colors_indexes" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:143)
SCRIPT ERROR: Parse Error: Cannot infer the type of "sorted_colors_indices" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:163)
SCRIPT ERROR: Parse Error: Cannot infer the type of "reversed_colors" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:270)
SCRIPT ERROR: Parse Error: Cannot infer the type of "sorted_colors" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:280)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:45)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:237)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Tools.gd:238)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Palettes.gd:17)
SCRIPT ERROR: Parse Error: Could not resolve external class member "colors".
          at: GDScript::reload (res://src/Autoload/Palettes.gd:278)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/Palette/PaletteGrid.gd:-1)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Palette/Palette.gd:21)
SCRIPT ERROR: Parse Error: Cannot infer the type of "new_colors" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:82)
SCRIPT ERROR: Parse Error: Cannot infer the type of "sorted_colors_indexes" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:143)
SCRIPT ERROR: Parse Error: Cannot infer the type of "sorted_colors_indices" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:163)
SCRIPT ERROR: Parse Error: Cannot infer the type of "reversed_colors" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:270)
SCRIPT ERROR: Parse Error: Cannot infer the type of "sorted_colors" variable because the value doesn't have a set type.
          at: GDScript::reload (res://src/Palette/Palette.gd:280)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/Palette/PaletteScroll.gd:-1)
ERROR: Failed to load script "res://src/Palette/PaletteScroll.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/UI/Recorder/Recorder.gd:12)
ERROR: Failed to load script "res://src/UI/Recorder/Recorder.gd" with error "Parse error".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Export.gd:29)
SCRIPT ERROR: Parse Error: Only arrays can specify collection element types.
          at: GDScript::reload (res://src/Autoload/Export.gd:51)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/Dialogs/ExportDialog.gd:-1)
ERROR: Failed to load script "res://src/UI/Dialogs/ExportDialog.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Static function "load_from_buffer()" not found in base "GDScriptNativeClass".
          at: GDScript::reload (res://src/UI/Timeline/LayerProperties.gd:198)
ERROR: Failed to load script "res://src/UI/Timeline/LayerProperties.gd" with error "Parse error".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Could not resolve external class member "colors".
          at: GDScript::reload (res://src/Classes/ImageExtended.gd:82)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/UI/Dialogs/ImportTagDialog.gd:-1)
ERROR: Failed to load script "res://src/UI/Dialogs/ImportTagDialog.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
SCRIPT ERROR: Parse Error: Could not resolve external class member "palettes".
          at: GDScript::reload (res://src/Autoload/ExtensionsApi.gd:817)
SCRIPT ERROR: Compile Error: 
          at: GDScript::reload (res://src/HandleExtensions.gd:-1)
ERROR: Failed to load script "res://src/HandleExtensions.gd" with error "Compilation failed".
   at: load (modules/gdscript/gdscript.cpp:2936)
ERROR: Cannot get keys from nonexistent section "preferences".
   at: get_section_keys (core/io/config_file.cpp:112)
/tmp/nix-shell-783410-0/rc: line 3: 783468 Segmentation fault      (core dumped) pixelorama
```

### Additional context

Overriding the version (by overrideAttrs) doesn't solve the problem, so this may be a dependency problem.

Many errors are visible while building, though Nix doesn't mark it as a failed build.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos-24.05"`
 - nixpkgs: `/nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source`

### Notify maintainers

@felschr

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408564
