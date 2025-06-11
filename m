From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport staging-25.05] libtpms: 0.10.0 -> 0.10.1"
Date: Wed, 11 Jun 2025 17:06:09 +0000
Message-ID: <415900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415900
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#415755

As noted in https://github.com/NixOS/nixpkgs/pull/415663#issuecomment-2963500954 the upgrade had unexpected breaking changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/415900
base-commit: fef9f0698254f99e10fcc6feeb30f8ae50dfb636
