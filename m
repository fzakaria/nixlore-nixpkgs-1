From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texpresso: init at 0-unstable-2024-03-24
Date: Sun, 19 Apr 2026 11:24:20 +0000
Message-ID: <299168.rc3106740659@nixpkgs.nixlore.dev>
In-Reply-To: <299168.patch.ccd2b1f74037@nixpkgs.nixlore.dev>
References: <299168@nixpkgs.nixlore.dev> <299168.patch.ccd2b1f74037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299168#discussion_r3106740659
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texpresso/default.nix b/pkgs/tools/typesetting/tex/texpresso/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    SDL2
> +    re2c
> +    freetype
> +    jbig2dec
> +    harfbuzz
> +    openjpeg
> +    gumbo
> +    libjpeg

@NickHu these are clearly all `buildInputs` and not `nativeBuildInputs`! See https://github.com/NixOS/nixpkgs/pull/509216 for a fix.
