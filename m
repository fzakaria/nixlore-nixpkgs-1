From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server, papermc: restore darwin support
Date: Fri, 28 Jun 2024 12:56:48 +0000
Message-ID: <322654.rc1658703483@nixpkgs.nixlore.dev>
In-Reply-To: <322654.rc1656993011@nixpkgs.nixlore.dev>
References: <322654@nixpkgs.nixlore.dev> <322654.rc1656993011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322654#discussion_r1658703483
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>      makeWrapper ${lib.getExe jre_headless} $out/bin/minecraft-server \
>        --append-flags "-jar $out/lib/minecraft/server.jar nogui" \

Well yes, would be best to avoid it
