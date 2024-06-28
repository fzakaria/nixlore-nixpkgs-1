From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: developer docs for extensions
Date: Fri, 28 Jun 2024 10:58:11 +0000
Message-ID: <322974.rc1658512686@nixpkgs.nixlore.dev>
In-Reply-To: <322974.patch.0e2649ddc8ca@nixpkgs.nixlore.dev>
References: <322974@nixpkgs.nixlore.dev> <322974.patch.0e2649ddc8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322974#discussion_r1658512686
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/README.md b/pkgs/tools/admin/azure-cli/README.md
> @@ -0,0 +1,101 @@
> [...]
> +    ];
> +    meta.maintainers = with lib.maintainers; [ katexochen ];
> +  };
> +```
> +
> +* The attribute name should be the same as `pname`.
> +* Replace the version in `url` with `${version}`.
> +* The json output `requirements` must be transformed into `propagetedBuildInputs`.

:wrench: The json output is called `requires`.
