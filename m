From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release 24.05] nixos/snapper: add snapper opts"
Date: Tue, 02 Jul 2024 08:14:00 +0000
Message-ID: <323971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323971
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change was breaking and should not have been backported, see https://github.com/NixOS/nixpkgs/pull/321237#issuecomment-2202266180. Reverts NixOS/nixpkgs#322217

---
GitHub: https://github.com/NixOS/nixpkgs/pull/323971
base-commit: b15223af719490fb80c7555a91c47ad844a7b771
