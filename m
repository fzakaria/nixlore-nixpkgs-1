From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygltflib: init at 1.16.1
Date: Fri, 02 Feb 2024 23:07:23 +0000
Message-ID: <285900.rc1476856541@nixpkgs.nixlore.dev>
In-Reply-To: <285900.patch.d39d1b7a0b26@nixpkgs.nixlore.dev>
References: <285900@nixpkgs.nixlore.dev> <285900.patch.d39d1b7a0b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285900#discussion_r1476856541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygltflib/default.nix b/pkgs/development/python-modules/pygltflib/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitLab {
> +    owner = "dodgyville";
> +    repo = "pygltflib";
> +    rev = "da1c687f5ea88d6063616857d54d195fa0739b37";  # no tags in repo, only on PyPI

Let's open an upstream issue about that.
