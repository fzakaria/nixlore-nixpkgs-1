From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.md2pdf: init at 1.0.1
Date: Sun, 11 Aug 2024 18:16:37 +0000
Message-ID: <333903.rc1713034224@nixpkgs.nixlore.dev>
In-Reply-To: <333903.rc1713032949@nixpkgs.nixlore.dev>
References: <333903@nixpkgs.nixlore.dev> <333903.rc1713032949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333903#discussion_r1713034224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/md2pdf/default.nix b/pkgs/development/python-modules/md2pdf/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "jmaupetit";
> +    repo = "md2pdf";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-9B1vVfcBHk+xdE2Xouu95j3Hp4xm9d5DgPv2zKwCvHY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \

No. That only works for `dependencies`.
