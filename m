From: "gwennlbh" <gwennlbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xacro: init at 2.0.13
Date: Thu, 22 May 2025 12:53:21 +0000
Message-ID: <409754.rc2102488637@nixpkgs.nixlore.dev>
In-Reply-To: <409754.patch.d79c79308aee@nixpkgs.nixlore.dev>
References: <409754@nixpkgs.nixlore.dev> <409754.patch.d79c79308aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409754#discussion_r2102488637
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xacro/default.nix b/pkgs/development/python-modules/xacro/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  setuptools-scm,
> +  pyyaml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "xacro";
> +  version = "2.0.13";
> +  pyproject = true;

hmmm im not sure why nix-init did that, xacro has no pyproject.toml, just a setup.py
