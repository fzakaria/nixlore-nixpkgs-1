From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.proton-core: 0.2.0 -> 0.3.3"
Date: Thu, 26 Sep 2024 20:40:26 +0000
Message-ID: <344730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344730
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#343131

This update breaks the current version of ProtonVPN and as a result, should only merged again only in the same commit as the ProtonVPN version bump.

The latest version of ProtonVPN is not fully working, so until the Proton dev team is finalizing the architecture rework, this shouldn't be merged. More details can be found here: https://github.com/NixOS/nixpkgs/pull/343204

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344730
base-commit: 38aa5d9b7504b184164702c15c236d9e3bd20213
