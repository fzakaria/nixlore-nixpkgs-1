From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Mon, 13 Nov 2023 07:53:19 +0000
Message-ID: <265519.rc1390717911@nixpkgs.nixlore.dev>
In-Reply-To: <265519.rc1390483400@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.rc1390483400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1390717911
X-GitHub-Login: FliegendeWurst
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

Good to know (and perfectly acceptable, most maintainers can't test on Darwin). It was a bit confusing to see all those `isLinux` / `isDarwin` checks and then this line at the end.

I'd put a short comment above the "platforms =" line so future readers are not confused.
