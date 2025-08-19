From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Tue, 19 Aug 2025 11:53:20 +0000
Message-ID: <415184.rc2285011054@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2283882235@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2283882235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2285011054
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  env.SNAPPY_ALWAYS_BUILD_CYOPENGL = "True";
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-I${libGL.dev}/include"
> +    "-I${libX11.dev}/include"
> +  ];
> +

It seems to build without these, I don't remember why I thought they were necessary.
