From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fxrays: init at 1.3.6
Date: Sat, 31 May 2025 02:30:48 +0000
Message-ID: <411630.rc2117073795@nixpkgs.nixlore.dev>
In-Reply-To: <411630.patch.7d8c4492d526@nixpkgs.nixlore.dev>
References: <411630@nixpkgs.nixlore.dev> <411630.patch.7d8c4492d526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411630#discussion_r2117073795
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fxrays/default.nix b/pkgs/development/python-modules/fxrays/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "1.3.6";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "3-manifolds";
> +    repo = "FXrays";
> +    # release of version 1.3.6
> +    rev = "f02aaab228972044ca4e39fa55fdd46b3768900e";

please use the git tag here instead
