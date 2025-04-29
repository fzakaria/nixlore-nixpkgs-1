From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Tue, 29 Apr 2025 22:34:02 +0000
Message-ID: <386514.rc2067517902@nixpkgs.nixlore.dev>
In-Reply-To: <386514.patch.baaa9ee1027c@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.patch.baaa9ee1027c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2067517902
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loupe/package.nix b/pkgs/by-name/lo/loupe/package.nix
> @@ -23,11 +23,11 @@
> [...]
>    pname = "loupe";
> -  version = "47.4";
> +  version = "48.1";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/loupe/${lib.versions.major finalAttrs.version}/loupe-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-jckmgpqcM4gAyPQytaNHJG5ty9mtLdGiTEmOr90+ias=";
> +    hash = "sha256-EHE9PpZ4nQd659M4lFKl9sOX3fQ6UMBxy/4tEnJZcN4=";

patches in `loupe` fail to apply
