From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pkgs/top-level: make package sets composable"
Date: Sun, 26 Jan 2025 06:43:54 +0000
Message-ID: <376899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376899
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#303849

Broke tests, let's revisit and reland.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376899
base-commit: 0b6fad01a36ce0f4c232b5f5b21e77f30fd6b427
