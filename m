From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/ssh: disable `authorizedKeysInHomedir` by default"
Date: Sun, 20 Oct 2024 18:32:37 +0000
Message-ID: <350077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350077
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#309025

Breaks eval, let's just revert for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350077
base-commit: feb995ade05dbcdf3d068cecc778e18ee56bc6b9
