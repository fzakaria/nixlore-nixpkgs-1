From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprwall: init at 0.1.8
Date: Tue, 12 Nov 2024 12:37:07 +0000
Message-ID: <355386.rc1838030401@nixpkgs.nixlore.dev>
In-Reply-To: <355386.patch.ae53b42a9787@nixpkgs.nixlore.dev>
References: <355386@nixpkgs.nixlore.dev> <355386.patch.ae53b42a9787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355386#discussion_r1838030401
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprwall/package.nix b/pkgs/by-name/hy/hyprwall/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +        "Utility"
> +      ];
> +      keywords = [
> +        "wallpaper"
> +        "hyprwall"
> +      ];
> +    })
> +  ];

HyprWall already has [`hyprwall.desktop`](https://github.com/hyprutils/hyprwall/blob/main/hyprwall.desktop) in its source, just use it.

Anyway, it's better to copy the icon from the source rather than download it from **main** (by the way, the icon hash is incorrect too).
