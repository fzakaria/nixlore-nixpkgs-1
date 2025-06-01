From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sun, 01 Jun 2025 15:59:42 +0000
Message-ID: <410737.rc2119278035@nixpkgs.nixlore.dev>
In-Reply-To: <410737.rc2119260734@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.rc2119260734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2119278035
X-GitHub-Login: acid-bong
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

Yeah, I just noticed :sweat_smile: thx for pointing that out
