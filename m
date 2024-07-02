From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetic-catppuccin-gtk: init at 0-unstable-2024-06-27
Date: Tue, 02 Jul 2024 00:42:03 +0000
Message-ID: <323898.rc1661668754@nixpkgs.nixlore.dev>
In-Reply-To: <323898@nixpkgs.nixlore.dev>
References: <323898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323898#discussion_r1661668754
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix b/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +      jdupes --quiet --link-soft --recurse $out/share
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description = "A GTK theme with the Rosé Pine colour palette.";

Based on the `about` section from the repo, I believe this should this be:
>  A GTK Theme with the Catppuccin colour scheme
