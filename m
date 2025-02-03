From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.peblar: init at 0.3.3
Date: Mon, 03 Feb 2025 02:24:56 +0000
Message-ID: <371229.rc1938680272@nixpkgs.nixlore.dev>
In-Reply-To: <371229.rc1903339002@nixpkgs.nixlore.dev>
References: <371229@nixpkgs.nixlore.dev> <371229.rc1903339002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371229#discussion_r1938680272
X-GitHub-Login: dotlambda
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

We can add that if someone requests it. For now it seems unlikely this is used for anything but Home Assistant.
