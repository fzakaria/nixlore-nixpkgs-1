From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.leather: fix build
Date: Fri, 22 Mar 2024 13:58:04 +0000
Message-ID: <298046.c2015167697@nixpkgs.nixlore.dev>
In-Reply-To: <298046@nixpkgs.nixlore.dev>
References: <298046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298046#issuecomment-2015167697
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 298046` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- csvkit
- csvkit.dist
- dbt (python311Packages.dbt-core)
- dbt.dist (python311Packages.dbt-core.dist)
- python311Packages.agate-dbf
- python311Packages.agate-dbf.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.dbt-postgres
- python311Packages.dbt-postgres.dist
- python311Packages.dbt-redshift
- python311Packages.dbt-redshift.dist
- python311Packages.dbt-snowflake
- python311Packages.dbt-snowflake.dist

  10 packages built:

- python311Packages.agate
- python311Packages.agate-excel
- python311Packages.agate-excel.dist
- python311Packages.agate-sql
- python311Packages.agate-sql.dist
- python311Packages.agate.dist
- python311Packages.leather
- python311Packages.leather.dist
- python312Packages.leather
- python312Packages.leather.dist
