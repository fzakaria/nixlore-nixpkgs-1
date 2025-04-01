From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Tue, 01 Apr 2025 13:01:30 +0000
Message-ID: <394954.rc2022810839@nixpkgs.nixlore.dev>
In-Reply-To: <394954.patch.4e91a4577805@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev> <394954.patch.4e91a4577805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#discussion_r2022810839
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotille/default.nix b/pkgs/development/python-modules/plotille/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      hash = "sha256-8vBVKrcH7R1d9ol3D7RLVtAzZbpMsB9rA1KHD7t3Ydc=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +    --replace-fail poetry.masonry.api poetry.core.masonry.api \
> +    --replace-fail "poetry>=" "poetry-core>="

```suggestion
      --replace-fail poetry.masonry.api poetry.core.masonry.api \
      --replace-fail "poetry>=" "poetry-core>="
```
