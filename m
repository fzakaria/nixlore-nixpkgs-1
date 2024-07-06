From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.mint-artwork: 1.8.3 -> 1.8.4
Date: Sat, 06 Jul 2024 20:50:56 +0000
Message-ID: <325109.rc1667438843@nixpkgs.nixlore.dev>
In-Reply-To: <325109.patch.4c33aa9ec8e9@nixpkgs.nixlore.dev>
References: <325109@nixpkgs.nixlore.dev> <325109.patch.4c33aa9ec8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325109#discussion_r1667438843
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/mint-artwork/default.nix b/pkgs/desktops/cinnamon/mint-artwork/default.nix
> @@ -7,14 +7,14 @@
> [...]
>    pname = "mint-artwork";
> -  version = "1.8.3";
> +  version = "1.8.4";
>  
>    src = fetchurl {
>      urls = [
>        "http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${version}.tar.xz"
>        "https://web.archive.org/web/20240629131305/http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${version}.tar.xz"

This URL needs to be updated too, as a new archive.org snapshot is necesarry
