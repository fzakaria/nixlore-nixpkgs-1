From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.yarl: 1.13.1 -> 1.18.0
Date: Wed, 27 Nov 2024 20:33:37 +0000
Message-ID: <359444.rc1861218164@nixpkgs.nixlore.dev>
In-Reply-To: <359444.r2465910960@nixpkgs.nixlore.dev>
References: <359444@nixpkgs.nixlore.dev> <359444.r2465910960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359444#discussion_r1861218164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-codspeed/default.nix b/pkgs/development/python-modules/pytest-codspeed/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "pytest-codspeed";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-06U7S0hRb0J4hO48DaKMQk8Uzl2rUi1thQ4lGorfqpU=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  buildInput = [ pytest ];

```suggestion
  buildInputs = [ pytest ];
