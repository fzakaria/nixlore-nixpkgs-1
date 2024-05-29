From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [24.05] Revert "[24.05] Revert "nixos/steam: add option fontPackages"", backport #315149
Date: Wed, 29 May 2024 16:28:56 +0000
Message-ID: <315674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315674
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#315120
Backport #315149

In summary, add `programs.steam.fontPackages` option for 24.05 and fix the evaluation error in the previous backport. I would like to fix the CJK problem on 24.05.
The type should be stable this time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315674
base-commit: d163d73f612784e2124f44d404d72a53db69a4b4
