From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Tue, 18 Mar 2025 16:19:05 +0000
Message-ID: <374527.rc2001445220@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.ca8edebf6115@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.ca8edebf6115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2001445220
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    boost
> +    gfortran
> +    criterion
> +    mpfr # if not included, throws fatal error: mpfr.h not found
> +  ];
> +
> +  cmakeFlags = [ ];
> +

```suggestion

  doCheck = true;

```
Test suite runs successfully.
