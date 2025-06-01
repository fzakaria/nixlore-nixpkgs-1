From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sun, 01 Jun 2025 15:35:29 +0000
Message-ID: <410737.rc2119260734@nixpkgs.nixlore.dev>
In-Reply-To: <410737.r2885757476@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.r2885757476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2119260734
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-wayland-unwrapped/package.nix b/pkgs/by-name/ro/rofi-wayland-unwrapped/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      wayland-protocols
> +      wayland-scanner
> +    ];
> +    buildInputs = prev.buildInputs ++ [
> +      wayland
> +      wayland-protocols
> +    ];
> +  }

Please keep the meta, to have the wayland-specific description & homepage
