From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Fri, 06 Jun 2025 00:49:36 +0000
Message-ID: <414273.rc2131154054@nixpkgs.nixlore.dev>
In-Reply-To: <414273.rc2130773650@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.rc2130773650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2131154054
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spherogram/default.nix b/pkgs/development/python-modules/spherogram/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  dependencies = [
> +    networkx
> +    decorator
> +    snappy-manifolds
> +    knot-floer-homology
> +  ];
> +
> +  optional-dependencies.snappy-15-knots = [ snappy-15-knots ];

Not yet.
