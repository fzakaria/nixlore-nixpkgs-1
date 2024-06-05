From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steamcmd: fix hash
Date: Wed, 05 Jun 2024 09:49:54 +0000
Message-ID: <317317.rc1627393486@nixpkgs.nixlore.dev>
In-Reply-To: <317317.patch.ccd06db59cdc@nixpkgs.nixlore.dev>
References: <317317@nixpkgs.nixlore.dev> <317317.patch.ccd06db59cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317317#discussion_r1627393486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz";
> -    hash = "sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=";
> +    hash = "sha256-nLAz5JfLC/LQrXJDMiS4Rg99FwC6NdIrIRZcKpW+2fc=";

What!?

```
steamcmd_linux.tar.gz> building '/nix/store/0qmvxzv34jqaj59gch81jid0vjss0bwn-steamcmd_linux.tar.gz.drv'
steamcmd_linux.tar.gz>
steamcmd_linux.tar.gz> trying https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz
steamcmd_linux.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
steamcmd_linux.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
steamcmd_linux.tar.gz> 100 2371k  100 2371k    0     0  1227k      0  0:00:01  0:00:01 --:--:-- 1227k
error: hash mismatch in fixed-output derivation '/nix/store/0qmvxzv34jqaj59gch81jid0vjss0bwn-steamcmd_linux.tar.gz.drv':
         specified: sha256-nLAz5JfLC/LQrXJDMiS4Rg99FwC6NdIrIRZcKpW+2fc=
            got:    sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=
```
