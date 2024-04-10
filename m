From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.coffea: 2024.2.2 -> 2024.4.1
Date: Wed, 10 Apr 2024 09:59:27 +0000
Message-ID: <303043.rc1559174635@nixpkgs.nixlore.dev>
In-Reply-To: <303043.patch.caa3289d4652@nixpkgs.nixlore.dev>
References: <303043@nixpkgs.nixlore.dev> <303043.patch.caa3289d4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303043#discussion_r1559174635
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-expr/default.nix b/pkgs/development/python-modules/dask-expr/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/dask/dask-expr";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ ];

meta.maintainers must be set for new packages.
