From: "SchnozzleCat" <SchnozzleCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sun, 14 Jul 2024 00:32:19 +0000
Message-ID: <285941.c2227149981@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2227149981
X-GitHub-Login: SchnozzleCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilikefrogs101 Not sure which issues you ran into specifically, but adding `dotnet-sdk_8`, `dotnet-runtime_8`,  `wayland-scanner`, `libdecor`, and `speechd` to both `nativeBuildInputs` and `runtimeDependencies`, as well as `wayland` to `runtimeDependencies`, and it builds and runs fine for me under wayland on godot on commit `9aa9f3d54402893d0c3c6fff89966e4f7f62d2b2` (4.3). 

Hyprland also reports as much for both the editor and player (as long as the relevant editor and project settings are set correctly).
```
Window 3008df30 -> node_2d.tscn - New Game Project - Godot Engine:
        class: org.godotengine.Editor
        title: node_2d.tscn - New Game Project - Godot Engine
        initialClass: org.godotengine.Editor
        initialTitle: Godot
        xwayland: 0

Window 300ceb90 -> New Game Project (DEBUG):
        class: New Game Project
        title: New Game Project (DEBUG)
        initialClass: New Game Project
        initialTitle: Godot
        xwayland: 0
```
