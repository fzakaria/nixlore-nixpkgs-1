From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: Update darwin sdk version
Date: Mon, 23 Dec 2024 16:41:46 +0000
Message-ID: <361319.rc1895941583@nixpkgs.nixlore.dev>
In-Reply-To: <361319.rc1867024296@nixpkgs.nixlore.dev>
References: <361319@nixpkgs.nixlore.dev> <361319.rc1867024296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361319#discussion_r1895941583
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -139,6 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      mkdir -p $out/Applications $out/bin
>      mv $out/bundle/Ladybird.app $out/Applications
> +    # copy skia to the bundle - there's gotta be a better way to do this...

I don't know darwin so I can't help much. If it works that's enough for me.

How did you try to use fixDarwinDylibNames?
