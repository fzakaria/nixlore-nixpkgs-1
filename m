From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: init at 0.1.0
Date: Sun, 04 Feb 2024 12:30:03 +0000
Message-ID: <286243.rc1477303831@nixpkgs.nixlore.dev>
In-Reply-To: <286243.patch.8dde3a1788f1@nixpkgs.nixlore.dev>
References: <286243@nixpkgs.nixlore.dev> <286243.patch.8dde3a1788f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286243#discussion_r1477303831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, zsh
> +, darwin
> +, blas
> +, lapack
> +}:
> +
> +let
> +  # static dependencies included directly during complication

```suggestion
  # static dependencies included directly during compilation
```

Except if it was on purpose...
