From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Sun, 12 Nov 2023 23:14:08 +0000
Message-ID: <265519.rc1390504086@nixpkgs.nixlore.dev>
In-Reply-To: <265519.rc1390483400@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.rc1390483400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1390504086
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zxtune/default.nix b/pkgs/applications/audio/zxtune/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    longDescription = ''
> +      Player of computer music from ZX Spectrum, Amstrad, Sam Coupe, PC, Amiga,
> +      Atari, Acorn, C64, SNES, Nes, Sega Master System, GameBoy, TurboGrafX,
> +      MSX, NDS, and more.
> +    '';
> +    homepage = "https://zxtune.bitbucket.io/";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

Exactly. I suspect there will need to be some more tricks in the makefile stuff.
