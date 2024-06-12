From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.natural: init at 0.2.0
Date: Wed, 12 Jun 2024 08:40:25 +0000
Message-ID: <318827.rc1636058277@nixpkgs.nixlore.dev>
In-Reply-To: <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
References: <318827@nixpkgs.nixlore.dev> <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318827#discussion_r1636058277
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natural/default.nix b/pkgs/development/python-modules/natural/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tehmaze";
> +    repo = "natural";
> +    rev = "${version}";
> +    hash = "sha256-DERFKDGVUPcjYAxiTYWgWkPp+Myd/9CNytQWgRya570=";
> +  };
> +
> +  doCheck = false;

please add a comment to explain why `doCheck` should be `false`.

It seems there are `nose` tests. https://github.com/tehmaze/natural/blob/7d62ab06835096ca380b89e6204646a89a0b49da/Makefile#L9
