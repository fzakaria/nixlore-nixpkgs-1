From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxguitar: 1.5.5 -> 1.6.3
Date: Fri, 18 Oct 2024 08:44:20 +0000
Message-ID: <329133.rc1806122060@nixpkgs.nixlore.dev>
In-Reply-To: <329133.patch.8f9dbd094b32@nixpkgs.nixlore.dev>
References: <329133@nixpkgs.nixlore.dev> <329133.patch.8f9dbd094b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329133#discussion_r1806122060
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/music/tuxguitar/default.nix b/pkgs/applications/editors/music/tuxguitar/default.nix
> @@ -39,7 +55,7 @@ in stdenv.mkDerivation rec {
>        TuxGuitar is a multitrack guitar tablature editor and player written
>        in Java-SWT. It can open GuitarPro, PowerTab and TablEdit files.
>      '';
> -    homepage = "http://www.tuxguitar.com.ar/";
> +    homepage = "https://github.com/helge17/tuxguitar";
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];

Does this need updated?
