From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspeedcube: init at 1.0.6
Date: Sat, 27 Apr 2024 15:47:02 +0000
Message-ID: <307226.rc1581849810@nixpkgs.nixlore.dev>
In-Reply-To: <307226.r2026668521@nixpkgs.nixlore.dev>
References: <307226@nixpkgs.nixlore.dev> <307226.r2026668521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307226#discussion_r1581849810
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperspeedcube/default.nix b/pkgs/games/hyperspeedcube/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    # WINIT_UNIX_BACKEND=wayland
> +    wayland
> +
> +    # WINIT_UNIX_BACKEND=x11
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    xorg.libXi
> +    xorg.libX11

```suggestion
    libXcursor
    libXrandr
    libXi
    libX11
```
