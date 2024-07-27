From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cracklib: fix build on Darwin
Date: Sat, 27 Jul 2024 01:32:43 +0000
Message-ID: <330304.c2253696705@nixpkgs.nixlore.dev>
In-Reply-To: <330304@nixpkgs.nixlore.dev>
References: <330304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330304#issuecomment-2253696705
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330304` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- ocamlPackages.caqti-driver-mariadb
- python312Packages.libpwquality (python312Packages.libpwquality.dev ,python312Packages.libpwquality.lib ,python312Packages.libpwquality.man ,python312Packages.libpwquality.py)
- snipe-it

  19 packages built:

- atheme
- cracklib
- libpwquality
- libpwquality.dev
- libpwquality.lib
- libpwquality.man
- mariadb
- mariadb-embedded
- mariadb-embedded.man
- mariadb.man
- mariadb_105
- mariadb_105.man
- mariadb_106
- mariadb_106.man
- mariadb_110
- mariadb_110.man
- nanomq
- ocamlPackages.mariadb
- python311Packages.libpwquality (python311Packages.libpwquality.dev ,python311Packages.libpwquality.lib ,python311Packages.libpwquality.man ,python311Packages.libpwquality.py)
