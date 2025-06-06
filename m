From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 13:55:08 +0000
Message-ID: <413747.rc2132248313@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132248313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    hash = "sha256-GPwxDUHZSqlAQQrDiPO++/lRtW271mnawyiAnjoNMoM=";
> +  };
> +  build-system = [ hatchling ];
> +  nativeCheckInputs = [
> +    polars
> +    ruff
> +    pytest
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
