From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucblogo: init at 6.2.4
Date: Fri, 08 Mar 2024 20:36:25 +0000
Message-ID: <291621.rc1518266952@nixpkgs.nixlore.dev>
In-Reply-To: <291621.patch.c733e573045e@nixpkgs.nixlore.dev>
References: <291621@nixpkgs.nixlore.dev> <291621.patch.c733e573045e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291621#discussion_r1518266952
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucblogo/package.nix b/pkgs/by-name/uc/ucblogo/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +, texinfo
> +, tetex
> +, wrapGAppsHook
> +, autoconf-archive
> +, autoreconfHook
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```

`rec` is not needed here
