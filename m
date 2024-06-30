From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server, papermc: restore darwin support
Date: Sun, 30 Jun 2024 22:04:44 +0000
Message-ID: <322654.rc1660316666@nixpkgs.nixlore.dev>
In-Reply-To: <322654.rc1656993011@nixpkgs.nixlore.dev>
References: <322654@nixpkgs.nixlore.dev> <322654.rc1656993011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322654#discussion_r1660316666
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>      makeWrapper ${lib.getExe jre_headless} $out/bin/minecraft-server \
>        --append-flags "-jar $out/lib/minecraft/server.jar nogui" \

Feel free to force push a better string concatenation/interpolation.
