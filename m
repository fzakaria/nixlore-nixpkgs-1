From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Mon, 29 Dec 2025 22:42:24 +0000
Message-ID: <415364.rc2651891675@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.7e76c59860c4@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.7e76c59860c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2651891675
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy-openblas32/default.nix b/pkgs/development/python-modules/scipy-openblas32/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "scipy-openblas32";
> +  version = "0.3.30.0.8";
> +  format = "wheel";
> +
> +  src =
> +    fetchurl

In this one case, use `fetchPypi` as they provide premade wheels for all our supported platforms.
