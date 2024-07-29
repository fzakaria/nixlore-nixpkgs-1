From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelorama: 0.11.4 -> 1.0.1
Date: Mon, 29 Jul 2024 18:41:01 +0000
Message-ID: <330914.c2256649686@nixpkgs.nixlore.dev>
In-Reply-To: <330914@nixpkgs.nixlore.dev>
References: <330914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330914#issuecomment-2256649686
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it still fails with `Parse Error: Could not find type "ValueSlider" in the current scope`:

build output
```console
Running phase: buildPhase
Fontconfig error: Cannot load default config file: No such file: (null)
Godot Engine v4.2.2.stable.nixpkgs.15073afe3 - https://godotengine.org
 
[1;33mWARNING:[0;93m Custom cursor shape not supported by this display server.
[0;90m     at: cursor_set_custom_image (servers/display_server.cpp:505)[0m
Fontconfig error: Cannot load default config file: No such file: (null)
[1;35mSCRIPT ERROR:[0;95m Parse Error: Could not find type "ValueSlider" in the current scope.
[0;90m          at: GDScript::reload (res://src/UI/Nodes/ValueSliderV2.gd:98)[0m
[1;31mERROR:[0;91m Failed to load script "res://src/UI/Nodes/ValueSliderV2.gd" with error "Parse error".
[0;90m   at: load (modules/gdscript/gdscript.cpp:2726)[0m
[1;31mERROR:[0;91m Unable to open file: res://.godot/imported/lock_aspect_2.png-463878b082f40e094e4a379076b066c6.ctex.
[0;90m   at: _load_data (scene/resources/compressed_texture.cpp:41)[0m
[1;31mERROR:[0;91m Failed loading resource: res://.godot/imported/lock_aspect_2.png-463878b082f40e094e4a379076b066c6.ctex. Make sure resources have been imported by opening the project in the editor at least once.
[0;90m   at: _load (core/io/resource_loader.cpp:274)[0m
[1;31mERROR:[0;91m Failed loading resource: res://assets/graphics/misc/lock_aspect_2.png. Make sure resources have been imported by opening the project in the editor at least once.
[0;90m   at: _load (core/io/resource_loader.cpp:274)[0m
[1;31mERROR:[0;91m Unable to open file: res://.godot/imported/lock_aspect_guides.png-928321195f27dd29d4b591772db9fba0.ctex.
[0;90m   at: _load_data (scene/resources/compressed_texture.cpp:41)[0m
[1;31mERROR:[0;91m Failed loading resource: res://.godot/imported/lock_aspect_guides.png-928321195f27dd29d4b591772db9fba0.ctex. Make sure resources have been imported by opening the project in the editor at least once.
[0;90m   at: _load (core/io/resource_loader.cpp:274)[0m
[1;31mERROR:[0;91m Failed loading resource: res://assets/graphics/misc/lock_aspect_guides.png. Make sure resources have been imported by opening the project in the editor at least once.
[0;90m   at: _load (core/io/resource_loader.cpp:274)[0m
[1;31mERROR:[0;91m Unable to open file: res://.godot/imported/lock_aspect.png-73737b9c965fcfc20370ece65a769bab.ctex.
[0;90m   at: _load_data (scene/resources/compressed_texture.cpp:41)[0m
[1;31mERROR:[0;91m Failed loading resource: res://.godot/imported/lock_aspect.png-73737b9c965fcfc20370ece65a769bab.ctex. Make sure resources have been imported by opening the project in the editor at least once.
[0;90m   at: _load (core/io/resource_loader.cpp:274)[0m
[1;31mERROR:[0;91m Failed loading resource: res://assets/graphics/misc/lock_aspect.png. Make sure resources have been imported by opening the project in the editor at least once.
[0;90m   at: _load (core/io/resource_loader.cpp:274)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Could not find base class "DockableLayoutNode".
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout_panel.gd:3)[0m
[1;31mERROR:[0;91m Failed to load script "res://addons/dockable_container/layout_panel.gd" with error "Parse error".
[0;90m   at: load (modules/gdscript/gdscript.cpp:2726)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Could not find base class "DockableLayoutNode".
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout_split.gd:3)[0m
[1;31mERROR:[0;91m Failed to load script "res://addons/dockable_container/layout_split.gd" with error "Parse error".
[0;90m   at: load (modules/gdscript/gdscript.cpp:2726)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Could not find type "DockableLayoutNode" in the current scope.
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout.gd:14)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Identifier "DockableLayoutPanel" not declared in the current scope.
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout.gd:14)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Cannot use simple "@export" annotation because the type of the initialized value can't be inferred.
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout.gd:14)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Could not find type "DockableLayoutPanel" in the current scope.
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout.gd:37)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Could not find type "DockableLayoutNode" in the current scope.
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout.gd:40)[0m
[1;35mSCRIPT ERROR:[0;95m Parse Error: Identifier "DockableLayoutPanel" not declared in the current scope.
[0;90m          at: GDScript::reload (res://addons/dockable_container/layout.gd:40)[0m
```
