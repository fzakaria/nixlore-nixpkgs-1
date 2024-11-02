From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 02 Nov 2024 18:39:28 +0000
Message-ID: <351790.rc1826652992@nixpkgs.nixlore.dev>
In-Reply-To: <351790.rc1818278573@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.rc1818278573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1826652992
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
> @@ -126,6 +126,11 @@ in lib.recursiveUpdate orig rec {
>      "mtxrun.lua" = tl.context.tex + "/scripts/context/lua/mtxrun.lua";
>    };
>  
> +  context-legacy.binlinks = {

It appears they are not in TeX Live anymore, so that's fine.
