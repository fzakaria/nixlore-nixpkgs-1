From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Sat, 18 Jan 2025 07:51:55 +0000
Message-ID: <374527.rc1921003011@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.13964df9c5c4@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.13964df9c5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1921003011
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # Take the SCIPOptSuite source since no other source exists publicly.
> +  src = fetchzip {
> +    url = "https://github.com/scipopt/scip/releases/download/v920/scipoptsuite-9.2.0.tgz";
> +    sha256 = "SaIo/U9cconmGRxEPV5M7IO6+L9wGCaXqxifefUzFk4=";
> +  };
> +
> +  sourceRoot = "source/ug";

```suggestion
  sourceRoot = "${src.name}/ug";
```
