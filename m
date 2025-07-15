From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Tue, 15 Jul 2025 12:01:21 +0000
Message-ID: <391600.rc2207291384@nixpkgs.nixlore.dev>
In-Reply-To: <391600.rc2207257893@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.rc2207257893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2207291384
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -1,385 +1,49 @@
> [...]
> +      description = "Picom configuration in libconfig format.";
> +      example = literalExpression ''
>          {
> -          popup_menu = { opacity = config.${opt.menuOpacity}; };
> -          dropdown_menu = { opacity = config.${opt.menuOpacity}; };
> +          backend = "glx";
> +          vsync = true;
> +          "corner-radius" = 10;

yes but I put them there on purpose so that new-to-nix people would know that quotes are acceptable just in case they're having trouble specifying something
