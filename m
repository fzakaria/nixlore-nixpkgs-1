From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Fri, 11 Jul 2025 02:37:29 +0000
Message-ID: <424177.rc2199354355@nixpkgs.nixlore.dev>
In-Reply-To: <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev> <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#discussion_r2199354355
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "mlx-lm";
> +  version = "0.26.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ml-explore";
> +    repo = "mlx-lm";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
