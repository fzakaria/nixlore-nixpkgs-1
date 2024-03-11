From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: fix nix derivation for build scripts
Date: Mon, 11 Mar 2024 15:45:22 +0000
Message-ID: <290297.rc1519948896@nixpkgs.nixlore.dev>
In-Reply-To: <290297.rc1518387647@nixpkgs.nixlore.dev>
References: <290297@nixpkgs.nixlore.dev> <290297.rc1518387647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290297#discussion_r1519948896
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/create-theme.patch b/pkgs/data/themes/catppuccin-gtk/create-theme.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/scripts/create_theme.py
> ++++ b/scripts/create_theme.py
> +@@ -10,7 +10,7 @@ from scripts.utils import replacetext, zip_multiple_folders
> + from scripts.var import def_color_map, repo_dir, src_dir, theme_name, work_dir
> + 
> + 
> +-def create_theme(types: List[str], accents: List[str], dest: str, link: bool = False, 
> ++def create_theme(types: List[str], accents: List[str], dest: str, link: bool = False,

Nothing, my editor had cleaned up whitespace seemingly, I removed this from the patch.
