From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: 8.0.4 -> 8.0.5
Date: Sat, 06 Apr 2024 09:40:21 +0000
Message-ID: <292708.rc1554557517@nixpkgs.nixlore.dev>
In-Reply-To: <292708.patch.3d00195259fa@nixpkgs.nixlore.dev>
References: <292708@nixpkgs.nixlore.dev> <292708.patch.3d00195259fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292708#discussion_r1554557517
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -28,22 +28,22 @@
> [...]
>  
>    # This would get fetched at build time otherwise, see:
>    # https://github.com/HarbourMasters/Shipwright/blob/e46c60a7a1396374e23f7a1f7122ddf9efcadff7/soh/CMakeLists.txt#L736
>    gamecontrollerdb = fetchurl {
>      name = "gamecontrollerdb.txt";
> -    url = "https://raw.githubusercontent.com/gabomdq/SDL_GameControllerDB/81d89fd1e2bd5878e57dfa629abeed3a8feea438/gamecontrollerdb.txt";
> -    hash = "sha256-m1XzDc2dS0hkBTEGABgW4J/jjIw1TXtvHHtsvui6Bcc=";
> +    url = "https://raw.githubusercontent.com/mdqinc/SDL_GameControllerDB/e5a5fa2ac6e645d72c619ea99520a3a4586ee005/gamecontrollerdb.txt";

Why the switch in repo? It doesn't look like it was changed in upstream (though I may be mistaken)
