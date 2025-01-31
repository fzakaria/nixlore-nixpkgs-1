From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: fix darwin and LLVM 19 build
Date: Fri, 31 Jan 2025 16:07:53 +0000
Message-ID: <374591.c2627704445@nixpkgs.nixlore.dev>
In-Reply-To: <374591@nixpkgs.nixlore.dev>
References: <374591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374591#issuecomment-2627704445
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374591`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 43 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- mysql80
- mysql80.static
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- percona-xtrabackup_8_0
- perl538Packages.DBDmysql
- perl538Packages.DBDmysql.devdoc
- perl538Packages.MinionBackendmysql
- perl538Packages.MinionBackendmysql.devdoc
- perl538Packages.Mojomysql
- perl538Packages.Mojomysql.devdoc
- perl538Packages.PerconaToolkit
- perl538Packages.Testmysqld
- perl538Packages.Testmysqld.devdoc
- perl538Packages.maatkit
- perl540Packages.DBDmysql
- perl540Packages.DBDmysql.devdoc
- perl540Packages.MinionBackendmysql
- perl540Packages.MinionBackendmysql.devdoc
- perl540Packages.Mojomysql
- perl540Packages.Mojomysql.devdoc
- perl540Packages.PerconaToolkit
- perl540Packages.Testmysqld
- perl540Packages.Testmysqld.devdoc
- perl540Packages.maatkit
- python312Packages.mysql-connector
- python312Packages.mysql-connector.dist
- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- sqitchMysql
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- sympa
- zoneminder

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- vep

  :white_check_mark: 36 packages built:

- libmysqlconnectorcpp
- mysql80
- mysql80.static
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- percona-toolkit
- perl538Packages.DBDmysql
- perl538Packages.DBDmysql.devdoc
- perl538Packages.MinionBackendmysql
- perl538Packages.MinionBackendmysql.devdoc
- perl538Packages.Mojomysql
- perl538Packages.Mojomysql.devdoc
- perl538Packages.PerconaToolkit
- perl538Packages.Testmysqld
- perl538Packages.Testmysqld.devdoc
- perl538Packages.maatkit
- perl540Packages.DBDmysql
- perl540Packages.DBDmysql.devdoc
- perl540Packages.MinionBackendmysql
- perl540Packages.MinionBackendmysql.devdoc
- perl540Packages.Mojomysql
- perl540Packages.Mojomysql.devdoc
- perl540Packages.PerconaToolkit
- perl540Packages.Testmysqld
- perl540Packages.Testmysqld.devdoc
- perl540Packages.maatkit
- python312Packages.mysql-connector
- python312Packages.mysql-connector.dist
- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- sqitchMysql
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- sympa
