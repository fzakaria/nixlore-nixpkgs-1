From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.peblar: init at 0.3.3
Date: Sun, 05 Jan 2025 21:00:42 +0000
Message-ID: <371229.rc1903339002@nixpkgs.nixlore.dev>
In-Reply-To: <371229.patch.cc2a40aea166@nixpkgs.nixlore.dev>
References: <371229@nixpkgs.nixlore.dev> <371229.patch.cc2a40aea166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371229#discussion_r1903339002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    yarl
> +  ];
> +
> +  optional-dependencies = {
> +    cli = [
> +      typer
> +      zeroconf
> +    ];

We probably want a top-level package (toPythonApplication) with those optional-dependencies installed as well.

https://github.com/frenck/python-peblar/blob/main/pyproject.toml#L46
