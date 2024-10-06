From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/tests/searx: align maintainers with module and package
Date: Sun, 06 Oct 2024 02:01:26 +0000
Message-ID: <346777.patch.99bdc81575a2@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/99bdc81575a2c5fbc23672d035c9bff578cee563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/searx.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index f4421f16237c..69dd5b1b37f1 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -1,9 +1,12 @@
-{ pkgs, ... }:
+{ lib, pkgs, ... }:
 
 {
   name = "searx";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ rnhmjoj ];
+  meta = with lib.maintainers; {
+    maintainers = [
+      SuperSandro2000
+      _999eagle
+    ];
   };
 
   # basic setup: searx running the built-in webserver
