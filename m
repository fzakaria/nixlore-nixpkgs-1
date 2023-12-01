From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Versions of Nix >= 2.4 disappear from nixpkgs frequently
Date: Fri, 01 Dec 2023 00:11:13 +0000
Message-ID: <271321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271321
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migration of

- https://github.com/NixOS/nix/issues/9419

which I was told belonged in the nixpkgs issuetracker.

---

In

- https://github.com/NixOS/nix/issues/9412

@RaitoBezarius asked what regressions still exist, relative to Nix 2.3.16.  I would like to add this one: `nix_2_3` has been continuously available in nixpkgs for years, whereas all the other versions seem to appear and disappear at random intervals.

This unstable availability can be considered a regression relative to the 2.3.x series.

:warning: Please note that this issue is not asking that **every** >=2.4 version be prevented from randomly disappearing.  It simply asks that **at least one designated** such version be non-disappearable if we are seeking parity with what Nix 2.3.x offers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271321
