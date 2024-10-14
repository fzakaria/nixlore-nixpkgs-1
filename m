From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] todoman: 4.4.0 -> 4.5.0
Date: Mon, 14 Oct 2024 08:12:17 +0000
Message-ID: <347956.rc1798958023@nixpkgs.nixlore.dev>
In-Reply-To: <347956.patch.57e033c7d1eb@nixpkgs.nixlore.dev>
References: <347956@nixpkgs.nixlore.dev> <347956.patch.57e033c7d1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347956#discussion_r1798958023
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-click/default.nix b/pkgs/development/python-modules/sphinx-click/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "sphinx_click";
> +    hash = "sha256-9dZkMh3AxmIv8Bnx4chOWM4M7P3etRDgBM9gwqOrRls=";
> +  };
> +

Could you enable tests with `pytestCheckHook` and `pythonImportsCheck`?
