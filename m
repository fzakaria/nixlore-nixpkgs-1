From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: fix compatibility with Nix 2.3
Date: Sun, 12 Nov 2023 17:32:06 +0000
Message-ID: <267083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267083
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the `lib.groupBy` compatibility shim to allow this package to work with the maintained, unflaked Nix 2.3 that many people use.

Tested on Nix 2.3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267083
base-commit: 54da2986be07ad2ffbade0b3cefaf7f0c2553c88
