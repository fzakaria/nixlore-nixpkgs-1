From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Sat, 16 Nov 2024 13:28:58 +0000
Message-ID: <348223.c2480561085@nixpkgs.nixlore.dev>
In-Reply-To: <348223@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#issuecomment-2480561085
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the following things to note:

- https://github.com/timescale/timescaledb/releases/tag/2.15.0

  > For self-hosted TimescaleDB v2.15.0 deployments only
  >
  > After you run ALTER EXTENSION, you must run [this SQL script](https://github.com/timescale/timescaledb-extras/blob/master/utils/2.15.X-fix_hypertable_foreign_keys.sql). For more details, see the following pull requests https://github.com/timescale/timescaledb/pull/6797.

- https://github.com/timescale/timescaledb/releases/tag/2.16.0

  > PostgreSQL 13 is no longer supported in TimescaleDB v2.16.

Those might need to be mentioned in our release notes, too?
