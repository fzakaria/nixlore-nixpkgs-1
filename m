From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galleta: add darwin support
Date: Sun, 18 Feb 2024 21:06:12 +0000
Message-ID: <289771.rc1493844137@nixpkgs.nixlore.dev>
In-Reply-To: <289771.rc1493834731@nixpkgs.nixlore.dev>
References: <289771@nixpkgs.nixlore.dev> <289771.rc1493834731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289771#discussion_r1493844137
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galleta/package.nix b/pkgs/by-name/ga/galleta/package.nix
> @@ -12,16 +13,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    enableParallelBuilding = true;
>  
>    installPhase = ''
>      runHook preInstall
>      mkdir -p $out/bin
> -    cp bin/galleta $out/bin
> +    cp src/galleta $out/bin

So the build was broken before this PR ?
