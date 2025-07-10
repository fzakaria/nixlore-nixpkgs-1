From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.polars: 1.7.1 -> 1.12.0
Date: Thu, 10 Jul 2025 12:02:02 +0000
Message-ID: <354656.rc2197527981@nixpkgs.nixlore.dev>
In-Reply-To: <354656.rc2197410766@nixpkgs.nixlore.dev>
References: <354656@nixpkgs.nixlore.dev> <354656.rc2197410766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354656#discussion_r2197527981
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -2,98 +2,304 @@
> [...]
> +      pytest-xdist
> +      pytest-benchmark
> +    ];
> +
> +    pytestFlagsArray = [
> +      "-n auto"
> +      "--dist loadgroup"
> +      ''-m "slow or not slow"''

Alright, I'll remove it during the tree-wide deprecation of the `pytestFlagsArray`.
