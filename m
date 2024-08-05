From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] dbt: 1.7.13 -> 1.7.15
Date: Mon, 05 Aug 2024 18:23:15 +0000
Message-ID: <330256.r2219615307@nixpkgs.nixlore.dev>
In-Reply-To: <330256@nixpkgs.nixlore.dev>
References: <330256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330256#pullrequestreview-2219615307
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything build, changelogs seem fine for a backport and `python312Packages.dbt-core/bin/dbt` seems to run as expected.

Result of `nixpkgs-review pr 330256` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- dbt (python311Packages.dbt-core)
- dbt.dist (python311Packages.dbt-core.dist)
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
