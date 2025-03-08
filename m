From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Sat, 08 Mar 2025 17:00:54 +0000
Message-ID: <386864.rc1986117267@nixpkgs.nixlore.dev>
In-Reply-To: <386864.rc1986108116@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev> <386864.rc1986108116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#discussion_r1986117267
X-GitHub-Login: deftdawg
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

This is what I used, is it wrong?
```sh
nix hash to-base64 --type sha256 "sha256:$(nix-prefetch-url "https://installers.lmstudio.ai/darwin/arm64/0.3.12-1/LM-Studio-0.3.12-1-arm64.dmg")"
```
