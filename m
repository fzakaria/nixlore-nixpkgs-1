From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] fix manual build
Date: Wed, 26 Feb 2025 01:38:02 +0000
Message-ID: <385143.patch.ec02d51bb419@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/ec02d51bb41912c9b5bd30150ca0c271aaf91c45
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 986438e64d4e..b5177c9355a2 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -290,6 +290,7 @@ in
           If you need to overlay your desyncs, you can use the `desync.*.overlays` option.
 
           ::: {.example}
+          #### `desync` usage example
 
           For example, you can use this module this way, in order to get your system to
           auto-upgrade even if `matrix-synapse` does not build on the latest channel:
