From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygltflib: init at 1.16.1
Date: Mon, 05 Feb 2024 17:34:04 +0000
Message-ID: <285900.rc1478623832@nixpkgs.nixlore.dev>
In-Reply-To: <285900.rc1476856541@nixpkgs.nixlore.dev>
References: <285900@nixpkgs.nixlore.dev> <285900.rc1476856541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285900#discussion_r1478623832
X-GitHub-Login: bcdarwin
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

https://gitlab.com/dodgyville/pygltflib/-/issues/66
