From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Mon, 27 Jan 2025 10:43:59 +0000
Message-ID: <376386.rc1930320666@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1930317537@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1930317537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1930320666
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nupd/default.nix b/pkgs/development/python-modules/nupd/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "nixpkgs-updaters-library";
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.12";
> +

Users still can access `python39Packages` (even though it is long ago broken) or more realistic example - 3.11
