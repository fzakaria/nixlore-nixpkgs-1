From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 16:47:00 +0000
Message-ID: <325541.rc1736696643@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735464462@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735464462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1736696643
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    flake8
> +  ];
> +
> +  dependencies = [ isocodes ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    python setup.py --without-gaupol install --prefix=$out

fixed in #338224
