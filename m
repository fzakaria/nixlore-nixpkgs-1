From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sectxt: init at 0.9.6
Date: Fri, 07 Feb 2025 23:17:34 +0000
Message-ID: <378273.rc1947311677@nixpkgs.nixlore.dev>
In-Reply-To: <378273.patch.34e43a34d4e6@nixpkgs.nixlore.dev>
References: <378273@nixpkgs.nixlore.dev> <378273.patch.34e43a34d4e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378273#discussion_r1947311677
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sectxt/default.nix b/pkgs/development/python-modules/sectxt/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "sectxt";
> +  version = "0.9.6";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  # NOTE: Using fetchPypi here makes patches fail due to wrong line endings.

you can remove this as fetchFromGitHub is preferred anyways
