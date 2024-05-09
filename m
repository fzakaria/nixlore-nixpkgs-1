From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat{11,12,13}: fix build on x86_64-darwin
Date: Thu, 09 May 2024 23:58:55 +0000
Message-ID: <310450.c2103621129@nixpkgs.nixlore.dev>
In-Reply-To: <310450@nixpkgs.nixlore.dev>
References: <310450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310450#issuecomment-2103621129
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310450` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnat12Packages.gnatcoll-python3
- gnat13Packages.gnatcoll-python3

  47 packages built:

- alire
- emacsPackages.ada-mode
- gnat
- gnat.info
- gnat.man
- gnat11
- gnat11.info
- gnat11.man
- gnat12Packages.gnatcoll-core
- gnat12Packages.gnatcoll-db2ada
- gnat12Packages.gnatcoll-gmp
- gnat12Packages.gnatcoll-iconv
- gnat12Packages.gnatcoll-lzma
- gnat12Packages.gnatcoll-omp
- gnat12Packages.gnatcoll-postgres
- gnat12Packages.gnatcoll-readline
- gnat12Packages.gnatcoll-sql
- gnat12Packages.gnatcoll-sqlite
- gnat12Packages.gnatcoll-syslog
- gnat12Packages.gnatcoll-xref
- gnat12Packages.gnatcoll-zlib
- gnat12Packages.gnatinspect
- gnat12Packages.gnatprove
- gnat12Packages.gprbuild
- gnat12Packages.gprbuild-boot
- gnat12Packages.xmlada
- gnat13
- gnat13.info
- gnat13.man
- gnat13Packages.gnatcoll-core
- gnat13Packages.gnatcoll-db2ada
- gnat13Packages.gnatcoll-gmp
- gnat13Packages.gnatcoll-iconv
- gnat13Packages.gnatcoll-lzma
- gnat13Packages.gnatcoll-omp
- gnat13Packages.gnatcoll-postgres
- gnat13Packages.gnatcoll-readline
- gnat13Packages.gnatcoll-sql
- gnat13Packages.gnatcoll-sqlite
- gnat13Packages.gnatcoll-syslog
- gnat13Packages.gnatcoll-xref
- gnat13Packages.gnatcoll-zlib
- gnat13Packages.gnatinspect
- gnat13Packages.gnatprove
- gnat13Packages.gprbuild
- gnat13Packages.gprbuild-boot
- gnat13Packages.xmlada
