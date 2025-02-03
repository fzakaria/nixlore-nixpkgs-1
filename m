From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: drop
Date: Mon, 03 Feb 2025 15:30:20 +0000
Message-ID: <378962.rc1939587032@nixpkgs.nixlore.dev>
In-Reply-To: <378962.patch.456cfd0fdb48@nixpkgs.nixlore.dev>
References: <378962@nixpkgs.nixlore.dev> <378962.patch.456cfd0fdb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378962#discussion_r1939587032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -174,12 +145,6 @@ stdenv.mkDerivation (finalAttrs: rec {
>  
>    enableParallelBuilding = true;
>  
> -  # cc-rs insists on using -mabi=lp64 (soft-float) for riscv64,
> -  # while we have a double-float toolchain
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString (

This is probably triggering the mass rebuild but not going to bother, staging it is.
