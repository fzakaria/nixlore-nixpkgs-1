From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xunlei-uos: init at 1.0.0.5
Date: Fri, 10 Jan 2025 04:12:02 +0000
Message-ID: <372432.rc1909793691@nixpkgs.nixlore.dev>
In-Reply-To: <372432@nixpkgs.nixlore.dev>
References: <372432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372432#discussion_r1909793691
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xunlei/package.nix b/pkgs/by-name/xu/xunlei/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  libXScrnSaver,
> +}:
> +
> +let
> +  sources = import ./sources.nix;
> +
> +  xunlei = stdenv.mkDerivation rec {
> +    pname = "xunlei";

This package is not provided by official xunlei website, maybe you can add a `-uos` suffix, like [wechat-uos](https://github.com/NixOS/nixpkgs/blob/bffc22eb12172e6db3c5dde9e3e5628f8e3e7912/pkgs/by-name/we/wechat-uos/package.nix#L137)
