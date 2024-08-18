From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyfunctional: init at 1.4.3
Date: Sun, 18 Aug 2024 12:52:59 +0000
Message-ID: <329947.rc1720970794@nixpkgs.nixlore.dev>
In-Reply-To: <329947.patch.e28b342b2602@nixpkgs.nixlore.dev>
References: <329947@nixpkgs.nixlore.dev> <329947.patch.e28b342b2602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329947#discussion_r1720970794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfunctional/default.nix b/pkgs/development/python-modules/pyfunctional/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +    --replace-fail poetry.masonry.api poetry.core.masonry.api \
> +    --replace-fail "poetry>=" "poetry-core>="

```suggestion
      --replace-fail poetry.masonry.api poetry.core.masonry.api \
      --replace-fail "poetry>=" "poetry-core>="
```
