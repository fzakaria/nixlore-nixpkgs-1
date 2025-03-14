From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Fri, 14 Mar 2025 21:35:07 +0000
Message-ID: <303690.rc1996315958@nixpkgs.nixlore.dev>
In-Reply-To: <303690.r2686881372@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.r2686881372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r1996315958
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-plus/package.nix b/pkgs/by-name/do/doom64ex-plus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    libpng
> +    sdl3
> +    zlib
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-DDOOM_UNIX_INSTALL"
> +  ];

Can't we pass it via `buildFlags`?
