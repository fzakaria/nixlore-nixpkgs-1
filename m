From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages.emanote: Fix the build
Date: Sat, 02 Mar 2024 06:35:06 +0000
Message-ID: <292738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292738
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into the `haskell-updates` branch, PR #279413.

It fixes the build of `ema` and `emanote`, cc @srid.

There are several jailbreaks due to base <4.18 constraints, covered by the following issues:
- srid/url-slug#1
- srid/pathtree#1
- srid/emanote#518

There is also an unpleasant patching on `commonmark-simple`. This could be removed if there is a new version of this package uploaded to Hackage.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292738
base-commit: 38eff76eca85ed41f0630fe4f50cd92ba78310ff
