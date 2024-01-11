From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "nixVersions.stable: 2.18.1 -> 2.19.2"
Date: Thu, 11 Jan 2024 18:14:57 +0000
Message-ID: <280324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280324
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#280092

This release being broken on `nixosTests.misc` and potentially lib-tests and other things.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280324
base-commit: a2f82b9b840d6120464b853b8c6efb462899c716
