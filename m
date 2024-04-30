From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos-option: fix self inclusive src"
Date: Tue, 30 Apr 2024 07:52:37 +0000
Message-ID: <307936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307936
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#307564

This broke the installer tests, reverting pending further investigation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/307936
base-commit: b9b772751484601a6281d4fd8dc7cbdeb3c28764
