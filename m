From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Sun, 02 Jun 2024 22:47:56 +0000
Message-ID: <312985.rc1623665690@nixpkgs.nixlore.dev>
In-Reply-To: <312985.patch.28d7b2a8a9ad@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev> <312985.patch.28d7b2a8a9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#discussion_r1623665690
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/namex/default.nix b/pkgs/development/python-modules/namex/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImportsCheck = [ "namex" ];
> +
> +  # This packages has no tests.
> +  doCheck = false;

Second thoughts: doesn't this nullify the effect of `pythonImportsCheck`?
