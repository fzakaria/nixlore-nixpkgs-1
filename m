From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetic-catppuccin-gtk: init at 0-unstable-2024-06-27
Date: Tue, 02 Jul 2024 16:22:23 +0000
Message-ID: <323898.rc1662824424@nixpkgs.nixlore.dev>
In-Reply-To: <323898.rc1662817246@nixpkgs.nixlore.dev>
References: <323898@nixpkgs.nixlore.dev> <323898.rc1662817246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323898#discussion_r1662824424
X-GitHub-Login: Icy-Thought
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

I should've named it that from the start, good catch!
+ With `--name ${pname}` in mind, do you reckon having the themes in a similar format to this `catppucin-gtk-theme-pink-dark` a good idea or should I just reduce it to Catppuccin? (I think the later is cleaner, not sure though)
