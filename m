From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `haskellPackages.postgresql-libpq-configure`
Date: Thu, 02 Jan 2025 06:00:26 +0000
Message-ID: <370138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370138
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:
```
NIXPKGS_ALLOW_BROKEN=1 nix build nixpkgs#haskellPackages.postgresql-libpq-configure --impure
```
## Build log
Error is `configure: error: Library requirements (PostgreSQL) not met.`
```
...
       last 10 log lines:
       > checking for string.h... yes
       > checking for inttypes.h... yes
       > checking for stdint.h... yes
       > checking for strings.h... yes
       > checking for sys/stat.h... yes
       > checking for sys/types.h... yes
       > checking for unistd.h... yes
       > checking for pkg-config... no
       > checking for the pg_config program...
       > configure: error: Library requirements (PostgreSQL) not met.
       For full logs, run 'nix-store -l /nix/store/5xcyj88yzmyddwqzw9fffqrbc47j6ipg-postgresql-libpq-configure-0.11.drv'.
```
## Additional context

This error occurs on both `master` and `haskell-updates` branches.

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370138
