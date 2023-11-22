From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Wed, 22 Nov 2023 21:59:00 +0000
Message-ID: <265519.rc1402748716@nixpkgs.nixlore.dev>
In-Reply-To: <265519.rc1402665395@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.rc1402665395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1402748716
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxtune/package.nix b/pkgs/by-name/zx/zxtune/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Crossplatform chiptunes player";
> +    longDescription = ''
> +      Player of computer music from ZX Spectrum, Amstrad, Sam Coupe, PC, Amiga,
> +      Atari, Acorn, C64, SNES, Nes, Sega Master System, GameBoy, TurboGrafX,
> +      MSX, NDS, and more.

Nice idea. Updated description and included other notable libraries. Also bumped version to r5055.
