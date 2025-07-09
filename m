From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb-apache: 2.20.3 -> 2.21.0
Date: Wed, 09 Jul 2025 07:29:56 +0000
Message-ID: <423481.c3051492773@nixpkgs.nixlore.dev>
In-Reply-To: <423481@nixpkgs.nixlore.dev>
References: <423481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423481#issuecomment-3051492773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423481`
Commit: `47754b692045206b960d62b04e730d78562db7a5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache

  :white_check_mark: 6 packages built:

- postgresql15Packages.timescaledb
- postgresql15Packages.timescaledb-apache
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql17Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql17Packages.timescaledb-apache)

---

Error logs: `x86_64-linux`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/1pj8dd25z4isbs5rr0z35hj86vax3k48-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-linux`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/n79zbzv9llq4v5zn9sj9zwy3bbp27jmv-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `x86_64-darwin`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/c6mglcg1vp4rqnmrhwq66vazxn5npc0f-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

---

Error logs: `aarch64-darwin`

postgresql18Packages.timescaledb
<pre>-- Performing Test CC_SUPPORTS_NO_UNUSED_CLI_ARG - Success
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION
-- Performing Test CC_SUPPORTS_NO_FORMAT_TRUNCATION - Success
-- Performing Test CC_STRINGOP_TRUNCATION
-- Performing Test CC_STRINGOP_TRUNCATION - Failed
-- Compiler does not support -Wno-stringop-truncation
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH
-- Performing Test CC_SUPPORTS_IMPLICIT_FALLTHROUGH - Success
-- Performing Test CC_SUPPORTS_NEWLINE_EOF
-- Performing Test CC_SUPPORTS_NEWLINE_EOF - Success
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
-- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
-- Using compiler Clang
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Compiling against PostgreSQL version 18.0 using pg_config '/nix/store/gg61r6k22hji3slg5h9rclbhxrwqdd99-pg_config/bin/pg_config'
CMake Error at CMakeLists.txt:381 (message):
  TimescaleDB only supports PostgreSQL 15, 16 and 17

-- Configuring incomplete, errors occurred!</pre>

---

PG 18 failures are fine.
