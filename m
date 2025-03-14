From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: use libpq instead of postgresql
Date: Fri, 14 Mar 2025 20:51:30 +0000
Message-ID: <389896.c2725722967@nixpkgs.nixlore.dev>
In-Reply-To: <389896@nixpkgs.nixlore.dev>
References: <389896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389896#issuecomment-2725722967
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389896`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- chickenPackages_5.chickenEggs.awful-postgresql
- chickenPackages_5.chickenEggs.postgresql
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- kea
- kea.doc
- kea.man
- lighthouse
- pg_top
- python312Packages.pgsanity
- python312Packages.pgsanity.dist
- python313Packages.pgsanity
- python313Packages.pgsanity.dist
- sbclPackages.clsql-postgresql

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

- chickenPackages_5.chickenEggs.awful-postgresql
- chickenPackages_5.chickenEggs.postgresql
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- kea
- kea.doc
- kea.man
- lighthouse
- pg_top
- python312Packages.pgsanity
- python312Packages.pgsanity.dist
- python313Packages.pgsanity
- python313Packages.pgsanity.dist
- sbclPackages.clsql-postgresql

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- lighthouse

  :x: 3 packages failed to build:

- kea
- kea.doc
- kea.man

  :white_check_mark: 7 packages built:

- chickenPackages_5.chickenEggs.awful-postgresql
- chickenPackages_5.chickenEggs.postgresql
- python312Packages.pgsanity
- python312Packages.pgsanity.dist
- python313Packages.pgsanity
- python313Packages.pgsanity.dist
- sbclPackages.clsql-postgresql

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- lighthouse

  :x: 3 packages failed to build:

- kea
- kea.doc
- kea.man

  :white_check_mark: 7 packages built:

- chickenPackages_5.chickenEggs.awful-postgresql
- chickenPackages_5.chickenEggs.postgresql
- python312Packages.pgsanity
- python312Packages.pgsanity.dist
- python313Packages.pgsanity
- python313Packages.pgsanity.dist
- sbclPackages.clsql-postgresql

---

Notes:
- kea on darwin failing for unrelated reasons, configure output shows libpq / postgresql can be found.
- biboumi and akonadi have feature flags and were tested manually
