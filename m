From: "palfrey" <palfrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyroaring: init at 1.0.0
Date: Mon, 31 Mar 2025 19:05:35 +0000
Message-ID: <394749.rc2021620760@nixpkgs.nixlore.dev>
In-Reply-To: <394749.rc2020357418@nixpkgs.nixlore.dev>
References: <394749@nixpkgs.nixlore.dev> <394749.rc2020357418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394749#discussion_r2021620760
X-GitHub-Login: palfrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cython
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest
> +    hypothesis
> +    unittestCheckHook
> +  ];

This is needed, see https://github.com/Ezibenroc/PyRoaringBitMap/blob/master/test.py#L5
