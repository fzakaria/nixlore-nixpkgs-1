From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xrootd: disable features requiring isa-l if not available
Date: Fri, 14 Feb 2025 18:04:28 +0000
Message-ID: <382105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382105
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follows up on #371486, which disable isa-l for a specific platform (aarch64-darwin).

This makes xrootd and dependent packages like ROOT build again on Apple silicon.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382105
base-commit: 795a271ba11f5a7875e314d2d197a7bd361e695f
