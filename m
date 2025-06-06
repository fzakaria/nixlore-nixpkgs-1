From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "llvmPackages_20: 20.1.5 -> 20.1.6"
Date: Fri, 06 Jun 2025 19:30:43 +0000
Message-ID: <414577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414577
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#412518

This rebuilds rustc and like half the world by extension on staging-next. It'll have to land in the next staging cycle.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414577
base-commit: ea3943a6a52abf8271bfc56571af460ba588d416
