From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Tue, 15 Jul 2025 14:47:28 +0000
Message-ID: <424177.rc2207724444@nixpkgs.nixlore.dev>
In-Reply-To: <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev> <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#discussion_r2207724444
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ml-explore";
> +    repo = "mlx-lm";
> +    tag = "v${version}";
> +    hash = "sha256-J69XIqsjQ4sQqhx+EkjKcVXVlQ4A4PGJvICSiCfoSOA=";
> +  };
> +
> +  nativeCheckInputs = [

Put this after `dependencies`
