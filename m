From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] nixfmt
Date: Wed, 26 Feb 2025 01:37:51 +0000
Message-ID: <385143.patch.d027c02bea29@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/d027c02bea2956cc6f3977af42591c8c4494208c
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index c9506adc83f0..a627c1fe7d2e 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -77,9 +77,7 @@ let
       }
     fi
 
-    ${lib.concatMapStringsSep "\n"
-      (file: "cleanup ${desyncFile file}")
-      (lib.attrNames cfg.desync)}
+    ${lib.concatMapStringsSep "\n" (file: "cleanup ${desyncFile file}") (lib.attrNames cfg.desync)}
   '';
 in
 {
