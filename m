From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] supercollider: build with wayland; various cleanup
Date: Mon, 08 Dec 2025 23:45:53 +0000
Message-ID: <406662.rc2600536603@nixpkgs.nixlore.dev>
In-Reply-To: <406662.rc2086687019@nixpkgs.nixlore.dev>
References: <406662@nixpkgs.nixlore.dev> <406662.rc2086687019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406662#discussion_r2600536603
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6753,19 +6753,19 @@ with pkgs;
>      spidermonkey_128
>      ;
>  
> -  supercollider = libsForQt5.callPackage ../development/interpreters/supercollider {
> +  supercollider = libsForQt5.callPackage ../by-name/su/supercollider/package.nix {

the simpler would be to pass the `libsForQt5` to package.nix.
