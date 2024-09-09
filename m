From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ekho: use finalAttrs
Date: Mon, 09 Sep 2024 08:38:51 +0000
Message-ID: <340454.rc1749827606@nixpkgs.nixlore.dev>
In-Reply-To: <340454.patch.6abda61b0676@nixpkgs.nixlore.dev>
References: <340454@nixpkgs.nixlore.dev> <340454.patch.6abda61b0676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340454#discussion_r1749827606
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ek/ekho/package.nix b/pkgs/by-name/ek/ekho/package.nix
> @@ -10,17 +10,17 @@
> [...]
>  , sonic
>  , utf8cpp
> -, AudioUnit
> +, darwin
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttr: {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
