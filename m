From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.ghcWithPackages: init
Date: Tue, 10 Jun 2025 17:28:57 +0000
Message-ID: <415638.rc2138436510@nixpkgs.nixlore.dev>
In-Reply-To: <415638.patch.cf62cc7f1f97@nixpkgs.nixlore.dev>
References: <415638@nixpkgs.nixlore.dev> <415638.patch.cf62cc7f1f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415638#discussion_r2138436510
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/default.nix b/pkgs/test/haskell/default.nix
> @@ -1,10 +1,11 @@
>  { lib, callPackage }:
>  
>  lib.recurseIntoAttrs {
> -  shellFor = callPackage ./shellFor { };

I sorted these alphabetically.
