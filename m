From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 22 Apr 2025 07:52:10 +0000
Message-ID: <388735.rc2053546416@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2050287705@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2050287705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2053546416
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +        deepspeed
> +      ];
> +    dev = [
> +      build
> +      pre-commit
> +      pytest-xdist
> +      twine
> +    ] ++ lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "dev") optional-dependencies));

I naively translated the original `pyproject.toml`, I will remove those.
