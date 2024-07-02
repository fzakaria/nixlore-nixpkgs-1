From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetic-catppuccin-gtk: init at 0-unstable-2024-06-27
Date: Tue, 02 Jul 2024 17:14:50 +0000
Message-ID: <323898.rc1662897747@nixpkgs.nixlore.dev>
In-Reply-To: <323898.rc1662817246@nixpkgs.nixlore.dev>
References: <323898@nixpkgs.nixlore.dev> <323898.rc1662817246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323898#discussion_r1662897747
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

2nd question: since we have a couple of other themes from Fausto-Korpsvart that follows a similar format, does that mean that we have to rename them all to `magnetic-x-gtk`? I guess I can change it to `magnetic-catppuccin-gtk` if that is what y'all want. (even though I don't know what magnetic stands for still...)
