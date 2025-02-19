From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/profiles/hardened: don't enable by default"
Date: Wed, 19 Feb 2025 16:53:28 +0000
Message-ID: <383425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383425
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#383422

Actually wait, this is also wrong, because now people that included the file will not have it enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/383425
base-commit: 61d804de097bee26d3ff6d60d6d6df5aa69ce0dd
