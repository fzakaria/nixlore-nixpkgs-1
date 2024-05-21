From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamPackages.steamcmd: add mainProgram, fix fetch url to use an archive
Date: Tue, 21 May 2024 13:59:15 +0000
Message-ID: <312753.rc1608388657@nixpkgs.nixlore.dev>
In-Reply-To: <312753.rc1605953822@nixpkgs.nixlore.dev>
References: <312753@nixpkgs.nixlore.dev> <312753.rc1605953822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312753#discussion_r1608388657
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
> @@ -37,8 +37,9 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = with lib; {
> -    description = "Steam command-line tools";
>      homepage = "https://developer.valvesoftware.com/wiki/SteamCMD";
> +    description = "Steam command-line tools";

Don't make unnecessary changes that have nothing to do with commit message 🙃
