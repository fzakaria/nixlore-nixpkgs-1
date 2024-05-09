From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Thu, 09 May 2024 20:06:34 +0000
Message-ID: <308317.rc1595917635@nixpkgs.nixlore.dev>
In-Reply-To: <308317.r2048723797@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev> <308317.r2048723797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1595917635
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +, lib
> +, fetchurl
> +, autoPatchelfHook
> +, cups
> +, unzip
> +}:
> +
> +stdenv.mkDerivation rec {

`rec` seems to not be used
