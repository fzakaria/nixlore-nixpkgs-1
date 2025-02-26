From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] remove example tag
Date: Wed, 26 Feb 2025 01:38:04 +0000
Message-ID: <385143.patch.b241bd1eb75c@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/b241bd1eb75c11b4444cb364f14e3d16d3c8e3f6
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 03c40567aacb..ef9afd263e59 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -291,9 +291,6 @@ in
           because, otherwise, evaluation would enter infinite loops.
           If you need to overlay your desyncs, you can use the `desync.*.overlays` option.
 
-          ::: {.example}
-          #### `desync` usage example
-
           For example, you can use this module this way, in order to get your system to
           auto-upgrade even if `matrix-synapse` does not build on the latest channel:
           ```nix
@@ -314,8 +311,6 @@ in
           }
           ```
 
-          :::
-
           ::: {.warning}
 
           Note that you should be careful about where you use the desync: by using it you no
