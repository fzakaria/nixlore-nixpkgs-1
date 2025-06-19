From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: 0.1.2504301751 -> 0.2.0 (rust version)
Date: Thu, 19 Jun 2025 21:00:31 +0000
Message-ID: <418238.rc2157656283@nixpkgs.nixlore.dev>
In-Reply-To: <418238.rc2157556111@nixpkgs.nixlore.dev>
References: <418238@nixpkgs.nixlore.dev> <418238.rc2157556111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418238#discussion_r2157656283
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -1,80 +1,55 @@
> [...]
> -  versionCheckHook,
> +  nix-update-script,
> +  pkg-config,
> +  openssl,
>  }:
> -
> -stdenv.mkDerivation (finalAttrs: {
> +rustPlatform.buildRustPackage rec {

Thanks for pointing that out. This is new to me, but makes sense considering your example.
