From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php84: 8.4.0beta3 -> 8.4.0RC3
Date: Fri, 01 Nov 2024 23:39:16 +0000
Message-ID: <353025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353025
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://github.com/php/php-src/blob/php-8.4.0RC3/NEWS

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- php84Extensions.parallel
- php84Extensions.pdo_dblib
- php84Extensions.pdo_dblib.dev
- php84Extensions.snmp
- php84Extensions.snmp.dev

  :x: 30 packages failed to build:

- php84
- php84Extensions.apcu
- php84Extensions.apcu.dev
- php84Extensions.couchbase
- php84Extensions.datadog_trace
- php84Extensions.openswoole
- php84Extensions.pdo_oci
- php84Extensions.phalcon
- php84Extensions.soap
- php84Extensions.soap.dev
- php84Extensions.swoole
- php84Extensions.vld
- php84Extensions.xdebug
- php84Packages.castor
- php84Packages.composer
- php84Packages.composer-local-repo-plugin
- php84Packages.cyclonedx-php-composer
- php84Packages.deployer
- php84Packages.grumphp
- php84Packages.phan
- php84Packages.phing
- php84Packages.phive
- php84Packages.php-codesniffer
- php84Packages.php-cs-fixer
- php84Packages.php-parallel-lint
- php84Packages.phpinsights
- php84Packages.phpmd
- php84Packages.phpstan
- php84Packages.psalm
- php84Packages.psysh

  :white_check_mark: 141 packages built:

- php84Extensions.amqp
- php84Extensions.ast
- php84Extensions.bcmath
- php84Extensions.bcmath.dev
- php84Extensions.bz2
- php84Extensions.bz2.dev
- php84Extensions.calendar
- php84Extensions.calendar.dev
- php84Extensions.ctype
- php84Extensions.ctype.dev
- php84Extensions.curl
- php84Extensions.curl.dev
- php84Extensions.dba
- php84Extensions.dba.dev
- php84Extensions.dom
- php84Extensions.dom.dev
- php84Extensions.ds
- php84Extensions.enchant
- php84Extensions.enchant.dev
- php84Extensions.event
- php84Extensions.exif
- php84Extensions.exif.dev
- php84Extensions.ffi
- php84Extensions.ffi.dev
- php84Extensions.fileinfo
- php84Extensions.fileinfo.dev
- php84Extensions.filter
- php84Extensions.filter.dev
- php84Extensions.ftp
- php84Extensions.ftp.dev
- php84Extensions.gd
- php84Extensions.gd.dev
- php84Extensions.gettext
- php84Extensions.gettext.dev
- php84Extensions.gmp
- php84Extensions.gmp.dev
- php84Extensions.gnupg
- php84Extensions.grpc
- php84Extensions.iconv
- php84Extensions.iconv.dev
- php84Extensions.igbinary
- php84Extensions.igbinary.dev
- php84Extensions.imagick
- php84Extensions.imap
- php84Extensions.inotify
- php84Extensions.intl
- php84Extensions.intl.dev
- php84Extensions.ldap
- php84Extensions.ldap.dev
- php84Extensions.mailparse
- php84Extensions.maxminddb
- php84Extensions.mbstring
- php84Extensions.mbstring.dev
- php84Extensions.memcache
- php84Extensions.memcached
- php84Extensions.meminfo
- php84Extensions.memprof
- php84Extensions.mongodb
- php84Extensions.msgpack
- php84Extensions.mysqli
- php84Extensions.mysqli.dev
- php84Extensions.mysqlnd
- php84Extensions.mysqlnd.dev
- php84Extensions.oci8
- php84Extensions.opcache
- php84Extensions.opcache.dev
- php84Extensions.openssl
- php84Extensions.openssl.dev
- php84Extensions.opentelemetry
- php84Extensions.pcntl
- php84Extensions.pcntl.dev
- php84Extensions.pcov
- php84Extensions.pdlib
- php84Extensions.pdo
- php84Extensions.pdo.dev
- php84Extensions.pdo_mysql
- php84Extensions.pdo_mysql.dev
- php84Extensions.pdo_odbc
- php84Extensions.pdo_odbc.dev
- php84Extensions.pdo_pgsql
- php84Extensions.pdo_pgsql.dev
- php84Extensions.pdo_sqlite
- php84Extensions.pdo_sqlite.dev
- php84Extensions.pdo_sqlsrv
- php84Extensions.pgsql
- php84Extensions.pgsql.dev
- php84Extensions.pinba
- php84Extensions.posix
- php84Extensions.posix.dev
- php84Extensions.protobuf
- php84Extensions.pspell
- php84Extensions.rdkafka
- php84Extensions.readline
- php84Extensions.readline.dev
- php84Extensions.redis
- php84Extensions.rrd
- php84Extensions.session
- php84Extensions.session.dev
- php84Extensions.shmop
- php84Extensions.shmop.dev
- php84Extensions.simplexml
- php84Extensions.simplexml.dev
- php84Extensions.smbclient
- php84Extensions.snuffleupagus
- php84Extensions.sockets
- php84Extensions.sockets.dev
- php84Extensions.sodium
- php84Extensions.sodium.dev
- php84Extensions.spx
- php84Extensions.sqlite3
- php84Extensions.sqlite3.dev
- php84Extensions.sqlsrv
- php84Extensions.ssh2
- php84Extensions.sysvmsg
- php84Extensions.sysvmsg.dev
- php84Extensions.sysvsem
- php84Extensions.sysvsem.dev
- php84Extensions.sysvshm
- php84Extensions.sysvshm.dev
- php84Extensions.tidy
- php84Extensions.tidy.dev
- php84Extensions.tokenizer
- php84Extensions.tokenizer.dev
- php84Extensions.uv
- php84Extensions.xml
- php84Extensions.xml.dev
- php84Extensions.xmlreader
- php84Extensions.xmlreader.dev
- php84Extensions.xmlwriter
- php84Extensions.xmlwriter.dev
- php84Extensions.xsl
- php84Extensions.xsl.dev
- php84Extensions.yaml
- php84Extensions.zend_test
- php84Extensions.zend_test.dev
- php84Extensions.zip
- php84Extensions.zip.dev
- php84Extensions.zlib
- php84Extensions.zlib.dev
- php84Extensions.zstd
- php84Packages.phpspy

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/353025
base-commit: adf93f9ede4f1fbc3b30af7462a2f22f25dcb652
