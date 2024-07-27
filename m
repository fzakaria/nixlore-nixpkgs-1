From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytimeparse: drop nose dependency
Date: Sat, 27 Jul 2024 15:23:07 +0000
Message-ID: <330421.r2203195788@nixpkgs.nixlore.dev>
In-Reply-To: <330421@nixpkgs.nixlore.dev>
References: <330421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330421#pullrequestreview-2203195788
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 330421` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- csvkit
- csvkit.dist
- powerdns-admin
- python311Packages.agate-dbf
- python311Packages.agate-dbf.dist
- python312Packages.agate-dbf
- python312Packages.agate-dbf.dist

  48 packages built:

- dataclass-wizard (python312Packages.dataclass-wizard)
- dataclass-wizard.dist (python312Packages.dataclass-wizard.dist)
- dbt (python312Packages.dbt-core)
- dbt.dist (python312Packages.dbt-core.dist)
- python311Packages.agate
- python311Packages.agate-excel
- python311Packages.agate-excel.dist
- python311Packages.agate-sql
- python311Packages.agate-sql.dist
- python311Packages.agate.dist
- python311Packages.dataclass-wizard
- python311Packages.dataclass-wizard.dist
- python311Packages.dbt-adapters
- python311Packages.dbt-adapters.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.dbt-common
- python311Packages.dbt-common.dist
- python311Packages.dbt-core
- python311Packages.dbt-core.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist
- python311Packages.pytimeparse
- python311Packages.pytimeparse.dist
- python312Packages.agate
- python312Packages.agate-excel
- python312Packages.agate-excel.dist
- python312Packages.agate-sql
- python312Packages.agate-sql.dist
- python312Packages.agate.dist
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.pytimeparse
- python312Packages.pytimeparse.dist

No regressions compared to unstable. Thanks!

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
