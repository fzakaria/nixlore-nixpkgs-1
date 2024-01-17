From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Wed, 17 Jan 2024 16:31:33 +0000
Message-ID: <274565.rc1456016673@nixpkgs.nixlore.dev>
In-Reply-To: <274565.rc1452778935@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev> <274565.rc1452778935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1456016673
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -80,6 +133,14 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    setupHook = ./setup-hook.sh;
>  
> +  passthru = {
> +    tests = {

Done
