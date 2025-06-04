From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole: remove leftover file
Date: Wed, 04 Jun 2025 16:43:12 +0000
Message-ID: <413974.patch.46ef95aff69d@nixpkgs.nixlore.dev>
In-Reply-To: <413974@nixpkgs.nixlore.dev>
References: <413974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413974/commits/46ef95aff69d0cadda05591df6e98c0e4253c950
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 sync.sh | 10 ----------
 1 file changed, 10 deletions(-)
 delete mode 100755 sync.sh

diff --git a/sync.sh b/sync.sh
deleted file mode 100755
index a72a4defd47d..000000000000
--- a/sync.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-#!/usr/bin/env bash
-
-local_root=~/.config/nix/
-nixpkgs_root="$(dirname "$0")"
-
-cp "$local_root"/modules/pihole-ftl* "$nixpkgs_root"/nixos/modules/services/networking/
-cp "$local_root"/modules/pihole-web* "$nixpkgs_root"/nixos/modules/services/web-apps/
-
-cp -r "$local_root"/pkgs/pihole* "$nixpkgs_root"/pkgs/by-name/pi/
-cp -r "$local_root"/modules/pihole-web* "$nixpkgs_root"/nixos/modules/services/web-apps/
