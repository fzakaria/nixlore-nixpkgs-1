From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sat, 24 Feb 2024 15:03:41 +0000
Message-ID: <283123.r1899435829@nixpkgs.nixlore.dev>
In-Reply-To: <283123@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#pullrequestreview-1899435829
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* The changes need an entry in the changelog for 24.05 (under breaking changes), describing what's changed and what existing users of Ada in nixpkgs need to consider.
* To make the transition a bit easier, add aliases to `pkgs/top-level/aliases.nix` for backwards compatibility for external users (these aliases can't be used in nixpkgs). They'll be automatically removed after a grace period.
  * spark2014 (probably with a `throw` that says that it has been removed?)
  * gnatcoll-db2ada
  * gnatinspect
  * gprbuild-boot
  * gprbuild
  * gnatcoll-core
  * gnatcoll-gmp
  * gnatcoll-iconv
  * gnatcoll-lzma
  * gnatcoll-omp
  * gnactoll-python3
  * gnatcoll-readline
  * gnatcoll-syslog
  * gnatcoll-zlib
  * gnatcoll-postgres
  * gnatcoll-sql
  * gnatcoll-sqlite
  * gnatcoll-xref
  * xmlada
