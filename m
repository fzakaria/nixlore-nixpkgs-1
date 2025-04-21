From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.google-cloud-bigquery: cleanup, fix
Date: Mon, 21 Apr 2025 14:17:59 +0000
Message-ID: <400528.rc2052451742@nixpkgs.nixlore.dev>
In-Reply-To: <400528.rc2052419946@nixpkgs.nixlore.dev>
References: <400528@nixpkgs.nixlore.dev> <400528.rc2052419946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400528#discussion_r2052451742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
> @@ -20,28 +19,18 @@
> [...]
> -    owner = "dbt-labs";
> -    repo = "dbt-common";
> -    # Unfortunately, upstream doesn't tag commits on GitHub, and the pypi source
> -    # doesn't include tests. TODO: Write an update script that will detect the
> -    # version from `dbt_common/__about__.py`.
> -    rev = "965ad815f0dd546678d2595a3010d81f344f8b73";
> -    hash = "sha256-63gWkETi52uOrO0FTPwM831UHECqcyCtb7wVHQuujnc=";
> +  # No tags on GitHub

We at least indirectly test it though the other packages
