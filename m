From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.proton-vpn-network-manager: 0.5.2 -> 0.6.3"
Date: Thu, 26 Sep 2024 20:38:43 +0000
Message-ID: <344728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344728
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#343208

This update breaks the current version of ProtonVPN and as a result, should only merged again only in the same commit as the ProtonVPN version bump.

The latest version of ProtonVPN is not fully working, so until the Proton dev team is finalizing the architecture rework, this shouldn't be merged. More details can be found here: https://github.com/NixOS/nixpkgs/pull/343204

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344728
base-commit: 6abfa0e38746d066364a8c1de11704417688ba44
