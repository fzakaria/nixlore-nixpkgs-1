From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: fix nix derivation for build scripts
Date: Fri, 08 Mar 2024 22:46:42 +0000
Message-ID: <290297.rc1518388555@nixpkgs.nixlore.dev>
In-Reply-To: <290297.patch.7e6f67dcb158@nixpkgs.nixlore.dev>
References: <290297@nixpkgs.nixlore.dev> <290297.patch.7e6f67dcb158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290297#discussion_r1518388555
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -40,6 +40,10 @@ stdenvNoCC.mkDerivation rec {
>  
>    nativeBuildInputs = [ gtk3 sassc ];
>  
> +  patches = [
> +    ./create-theme.patch

Give a more descriptive name for this patch, not the mere filename being modified.
