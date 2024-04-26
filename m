From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arena: update meta
Date: Fri, 26 Apr 2024 10:25:46 +0000
Message-ID: <306870.rc1580833552@nixpkgs.nixlore.dev>
In-Reply-To: <306870.rc1580672615@nixpkgs.nixlore.dev>
References: <306870@nixpkgs.nixlore.dev> <306870.rc1580672615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306870#discussion_r1580833552
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/arena/default.nix b/pkgs/games/arena/default.nix
> @@ -68,6 +68,8 @@ stdenv.mkDerivation rec {
>        chess board & DGT clocks and much more.
>      '';
>      license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    homepage = "http://www.playwitharena.de";
>      platforms = ["x86_64-linux"];
>      hydraPlatforms = lib.platforms.none;

Done
