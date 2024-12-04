From: "xosnrdev" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] cargonode: refactor
Date: Wed, 04 Dec 2024 03:53:10 +0000
Message-ID: <361643.patch.ac689cc9b23b@nixpkgs.nixlore.dev>
In-Reply-To: <361643@nixpkgs.nixlore.dev>
References: <361643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361643/commits/ac689cc9b23beeb61d52e232730fd658d5c6ba16
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update cargonode package metadata stylistically.
---
 pkgs/by-name/ca/cargonode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
index 6b02d66f6ba7..851cb8680c40 100644
--- a/pkgs/by-name/ca/cargonode/package.nix
+++ b/pkgs/by-name/ca/cargonode/package.nix
@@ -28,15 +28,15 @@ rustPlatform.buildRustPackage rec {
     git
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Unified tooling for Node.js";
     mainProgram = "cargonode";
     homepage = "https://github.com/xosnrdev/cargonode";
     changelog = "https://github.com/xosnrdev/cargonode/blob/${version}/CHANGELOG.md";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20 # or
       mit
     ];
-    maintainers = with maintainers; [ xosnrdev ];
+    maintainers = with lib.maintainers; [ xosnrdev ];
   };
 }
