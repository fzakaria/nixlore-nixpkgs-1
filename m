From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.flax: 0.9.0 -> 0.10.1
Date: Tue, 05 Nov 2024 15:58:34 +0000
Message-ID: <353862.rc1829611001@nixpkgs.nixlore.dev>
In-Reply-To: <353862.patch.981dbd7f40ca@nixpkgs.nixlore.dev>
References: <353862@nixpkgs.nixlore.dev> <353862.patch.981dbd7f40ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353862#discussion_r1829611001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flaxlib";
> +  version = "0.0.1a1";
> +  pyproject = true;
> +
> +  inherit (flax) src;

This is not ideal. `0.0.1a1` is the version reported on Pypi: https://pypi.org/project/flaxlib.
However, I use `inherit (flax) src` to make sure that they remain synced.
