From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spectra: 0.0.11 -> 0.1.0
Date: Fri, 14 Feb 2025 03:19:31 +0000
Message-ID: <381875.rc1955502830@nixpkgs.nixlore.dev>
In-Reply-To: <381875.patch.4fd85a0e1980@nixpkgs.nixlore.dev>
References: <381875@nixpkgs.nixlore.dev> <381875.patch.4fd85a0e1980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381875#discussion_r1955502830
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colormath2/default.nix b/pkgs/development/python-modules/colormath2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "bkmgit";
> +    repo = "python-colormath2";
> +    rev = "${version}";

please use tag instead
