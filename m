From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 17:01:26 +0000
Message-ID: <413747.rc2132552123@nixpkgs.nixlore.dev>
In-Reply-To: <413747.rc2132248313@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.rc2132248313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132552123
X-GitHub-Login: alkasm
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

If I use `pytest-cov-stub` then I also need to include `coverage` -- not a problem but wanted to flag for your PR with the note on testing.
