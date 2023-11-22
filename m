From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Wed, 22 Nov 2023 20:05:40 +0000
Message-ID: <265519.rc1402665395@nixpkgs.nixlore.dev>
In-Reply-To: <265519.patch.97ac308ed1d3@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.patch.97ac308ed1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1402665395
X-GitHub-Login: pbsds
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

```suggestion
      MSX, NDS, and more. Powered by vgmstream.
```

For the sake of discoverability
