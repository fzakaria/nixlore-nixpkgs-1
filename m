From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix JS (extract application JARs from package)
Date: Mon, 30 Oct 2023 13:55:46 +0000
Message-ID: <262650.rc1376264504@nixpkgs.nixlore.dev>
In-Reply-To: <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
References: <262650@nixpkgs.nixlore.dev> <262650.patch.d768bf69a1ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262650#discussion_r1376264504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/maptool/default.nix b/pkgs/games/maptool/default.nix
> @@ -76,6 +73,7 @@ stdenvNoCC.mkDerivation {
>    inherit pname version src meta;
>  
>    dontUnpack = true;
> +  dontConfigure = true;
>    dontBuild = true;
>    dontWrapGApps = true;

Does any of those do an unwanted change? Otherwise please keep them enabled.
