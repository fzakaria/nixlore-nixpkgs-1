From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/tests/userborn: fix setting hostPlatform"
Date: Thu, 06 Feb 2025 10:34:21 +0000
Message-ID: <379802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379802
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#378940

Since the [original PR for which the changes were made](https://github.com/NixOS/nixpkgs/pull/376988) was [reverted](https://github.com/NixOS/nixpkgs/pull/379615), let's also revert this one

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379802
base-commit: 082fd30a6b711dd1352e09f51c05f63919a32b5f
