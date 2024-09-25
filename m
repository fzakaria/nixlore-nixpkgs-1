From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages: refactor extension checks with helper
Date: Wed, 25 Sep 2024 06:52:46 +0000
Message-ID: <343486.rc1774606369@nixpkgs.nixlore.dev>
In-Reply-To: <343486.rc1772014254@nixpkgs.nixlore.dev>
References: <343486@nixpkgs.nixlore.dev> <343486.rc1772014254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343486#discussion_r1774606369
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
> @@ -19,7 +19,17 @@ stdenv.mkDerivation {
>  
>    passthru.updateScript = unstableGitUpdater { };
>  
> -  passthru.tests = { inherit (nixosTests) pgjwt; };
> +  passthru.tests = {
> +    inherit (nixosTests) pgjwt;

> Took the liberty of pushing a fix.

Thx! Will look at it.

> Will finish the review tomorrow, getting tired now, sorry!

No worries, please don't feel pressured with all the review requests I made lately. Take your time :)
