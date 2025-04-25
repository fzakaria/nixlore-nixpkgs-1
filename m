From: "fayalalebrun" <fayalalebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 14:59:36 +0000
Message-ID: <401446.rc2060409715@nixpkgs.nixlore.dev>
In-Reply-To: <401446.rc2059949778@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev> <401446.rc2059949778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#discussion_r2060409715
X-GitHub-Login: fayalalebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  tcl,
> +  swig,
> +  bison,
> +  flex,
> +  git,
> +  cudd,
> +  eigen,
> +  libzip ? null,

It doesn't. I thought it was necessary for having libzip as an optional dependency. But actually there is no need to have it as an optional, it should be available on all platforms.
