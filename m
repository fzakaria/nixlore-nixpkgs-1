From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Sat, 08 Mar 2025 16:01:38 +0000
Message-ID: <386864.rc1986108116@nixpkgs.nixlore.dev>
In-Reply-To: <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev> <386864.patch.6feaf10d4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#discussion_r1986108116
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
> @@ -36,7 +36,7 @@ if stdenv.hostPlatform.isDarwin then
>      url =
>        args.url
>          or "https://installers.lmstudio.ai/darwin/arm64/${version}-${rev}/LM-Studio-${version}-${rev}-arm64.dmg";
> -    hash = args.hash or "sha256-kXH3tAazEtl019IBxuavEI9QUamEH3b6UFYRYAO3Fxs=";
> +    hash = args.hash or "sha256-say/EXhbjnfClD2JvLRxavFhCqw6IebGPP0iNd5v9pk=";

Ah, is this right?
