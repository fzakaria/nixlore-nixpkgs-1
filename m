From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.4.2 -> 1.4.6
Date: Sat, 04 Nov 2023 16:07:56 +0000
Message-ID: <264289.r1713817170@nixpkgs.nixlore.dev>
In-Reply-To: <264289@nixpkgs.nixlore.dev>
References: <264289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264289#pullrequestreview-1713817170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 264289 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  3 packages marked as broken and skipped:

- postgresql11JitPackages.tds_fdw
- postgresql11Packages.tds_fdw
- rubyPackages_2_7.tiny_tds    30 packages built:

- check-mssql-health
- freetds
- haskellPackages.odbc
- haskellPackages.odbc.doc
- perl536Packages.DBDsybase
- perl536Packages.DBDsybase.devdoc
- perl538Packages.DBDsybase
- perl538Packages.DBDsybase.devdoc
- pgloader
- php81Extensions.pdo_dblib
- php81Extensions.pdo_dblib.dev
- php82Extensions.pdo_dblib
- php82Extensions.pdo_dblib.dev
- php83Extensions.pdo_dblib
- php83Extensions.pdo_dblib.dev
- postgresql12JitPackages.tds_fdw
- postgresql12Packages.tds_fdw
- postgresql13JitPackages.tds_fdw
- postgresql13Packages.tds_fdw
- postgresql14JitPackages.tds_fdw
- postgresql14Packages.tds_fdw
- postgresqlJitPackages.tds_fdw (postgresql15JitPackages.tds_fdw)
- postgresqlPackages.tds_fdw (postgresql15Packages.tds_fdw)
- postgresql16JitPackages.tds_fdw
- postgresql16Packages.tds_fdw
- rubyPackages.tiny_tds (rubyPackages_3_1.tiny_tds)
- rubyPackages_3_0.tiny_tds
- rubyPackages_3_2.tiny_tds
- rubyPackages_3_3.tiny_tds
- sqsh

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
