From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: 10.1 -> 10.2.1, libyang: 2.1.148 -> 3.4.2
Date: Wed, 18 Dec 2024 18:36:08 +0000
Message-ID: <365164.rc1890677009@nixpkgs.nixlore.dev>
In-Reply-To: <365164.rc1885677437@nixpkgs.nixlore.dev>
References: <365164@nixpkgs.nixlore.dev> <365164.rc1885677437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365164#discussion_r1890677009
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
> @@ -86,23 +85,15 @@ lib.warnIf (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "frr";
> -  version = "10.1";
> +  version = "10.2";

Done.
