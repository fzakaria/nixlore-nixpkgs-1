From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] brainflow: init at 5.12.1
Date: Thu, 04 Jul 2024 01:57:03 +0000
Message-ID: <303718.rc1664979986@nixpkgs.nixlore.dev>
In-Reply-To: <303718.rc1664949348@nixpkgs.nixlore.dev>
References: <303718@nixpkgs.nixlore.dev> <303718.rc1664949348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303718#discussion_r1664979986
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brainflow/default.nix b/pkgs/development/python-modules/brainflow/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +      propagatedBuildInputs = finalAttrs.propagatedBuildInputs ++ [ typish ];
> +
> +      disabledTestPaths = [
> +        "tests/test_functions/test_get_type.py"
> +        "tests/test_functions/test_py_type.py"
> +      ];
> +    }))

If so, unfortunately, it is not acceptable to nixpkgs now.

How about picking the master branch? It no longer depends on `nptyping<2`.
https://github.com/brainflow-dev/brainflow/pull/722
