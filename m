From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dbt-semantic-interfaces: fix build
Date: Thu, 21 Mar 2024 23:22:14 +0000
Message-ID: <297869.c2014033707@nixpkgs.nixlore.dev>
In-Reply-To: <297869@nixpkgs.nixlore.dev>
References: <297869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297869#issuecomment-2014033707
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297869` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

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

  4 packages built:

- python311Packages.dbt-semantic-interfaces
- python311Packages.dbt-semantic-interfaces.dist
- python312Packages.dbt-semantic-interfaces
- python312Packages.dbt-semantic-interfaces.dist

All failures are due to https://hydra.nixos.org/build/253574478
