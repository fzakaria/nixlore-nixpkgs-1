From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Wed, 23 Apr 2025 21:44:15 +0000
Message-ID: <380342.c2825565578@nixpkgs.nixlore.dev>
In-Reply-To: <380342@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#issuecomment-2825565578
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently `pkgs.postgresqlPackages.override` does not exist, as a result, there is no way for an overlay to add an PostgreSQL extension to `postgresqlPackages`.
> 
> Will this pull request solve the problem?

No, this is only about stuff like `pkgsMusl`, `pkgsStatic`, `pkgsCross` etc., but not about package sets like `postgresqlPackages` etc.
