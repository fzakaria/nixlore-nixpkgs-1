From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.pgtcl: init at 3.3.0
Date: Mon, 12 May 2025 00:17:17 +0000
Message-ID: <406253.rc2083663131@nixpkgs.nixlore.dev>
In-Reply-To: <406253.patch.15bced913880@nixpkgs.nixlore.dev>
References: <406253@nixpkgs.nixlore.dev> <406253.patch.15bced913880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406253#discussion_r2083663131
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix b/pkgs/development/tcl-modules/by-name/pg/pgtcl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  env.PG_CONFIG = "${libpq.pg_config}/bin/pg_config";
> +
> +  meta = {
> +    description = "Tcl client side interface to PostgreSQL";
> +    homepage = "https://flightaware.github.io/Pgtcl/";
> +    changelog = "https://github.com/flightaware/Pgtcl/blob/master/ChangeLog";

```suggestion
    changelog = "https://github.com/flightaware/Pgtcl/blob/v${version}/ChangeLog";
```
