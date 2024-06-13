From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Thu, 13 Jun 2024 14:27:46 +0000
Message-ID: <319131.rc1638320566@nixpkgs.nixlore.dev>
In-Reply-To: <319131.rc1638311061@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev> <319131.rc1638311061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#discussion_r1638320566
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -1,93 +1,111 @@
> [...]
> -    jq
> -    makeWrapper
> -    cmake
> -    meson # for wlroots
> -    ninja
> -    pkg-config
> -    wayland-scanner
> -    python3 # for udis86

```
    wlroots.buildInputs
    udis86.buildInputs
```

Is it safe to remove these then?

And obviously, other new dependencies should be kept as is.
