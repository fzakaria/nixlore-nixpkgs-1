From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.dbt-semantic-interfaces: init at 0.2.2 , add dep to dbt-core; fix builds
Date: Mon, 20 Nov 2023 21:36:13 +0000
Message-ID: <268081.c1819840238@nixpkgs.nixlore.dev>
In-Reply-To: <268081@nixpkgs.nixlore.dev>
References: <268081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268081#issuecomment-1819840238
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268081` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.dbt-bigquery
- python310Packages.dbt-bigquery.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist

  4 packages failed to build:

- python310Packages.dbt-redshift
- python310Packages.dbt-redshift.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist

  16 packages built:

- dbt (python311Packages.dbt-core)
- dbt.dist (python311Packages.dbt-core.dist)
- python310Packages.dbt-core
- python310Packages.dbt-core.dist
- python310Packages.dbt-postgres
- python310Packages.dbt-postgres.dist
- python310Packages.dbt-semantic-interfaces
- python310Packages.dbt-semantic-interfaces.dist
- python310Packages.dbt-snowflake
- python310Packages.dbt-snowflake.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-semantic-interfaces
- python311Packages.dbt-semantic-interfaces.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

LGTM, thanks!
