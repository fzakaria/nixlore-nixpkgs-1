From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetic-catppuccin-gtk: init at 0-unstable-2024-06-27
Date: Tue, 02 Jul 2024 16:56:11 +0000
Message-ID: <323898.rc1662874159@nixpkgs.nixlore.dev>
In-Reply-To: <323898.rc1662817246@nixpkgs.nixlore.dev>
References: <323898@nixpkgs.nixlore.dev> <323898.rc1662817246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323898#discussion_r1662874159
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix b/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  size ? "standard",
> +}: let
> +  validAccents = ["default" "purple" "pink" "red" "orange" "yellow" "green" "teal" "grey"];
> +  validShades = ["light" "dark"];
> +  validSizes = ["standard" "compact"];
> +
> +  single = x: lib.optional (x != null) x;
> +  pname = "Catppuccin";

> @isabelroses I assume Magnetic is a theme, right? But that would be more confusing, because not everyone would know that bit of information.

That should be in description so no problem
