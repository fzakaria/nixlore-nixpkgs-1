From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: 138.0.17 -> 138.0.33
Date: Mon, 14 Jul 2025 04:01:55 +0000
Message-ID: <424985.patch.e7d401d09c75@nixpkgs.nixlore.dev>
In-Reply-To: <424985@nixpkgs.nixlore.dev>
References: <424985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424985/commits/e7d401d09c7576d1acb7b66a1bdd3544848c28f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcef/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
index 6c1dfa39ed26..59d9b0e73d3b 100644
--- a/pkgs/development/libraries/libcef/default.nix
+++ b/pkgs/development/libraries/libcef/default.nix
@@ -92,14 +92,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcef";
-  version = "138.0.17";
-  gitRevision = "ac9b751";
-  chromiumVersion = "138.0.7204.97";
+  version = "138.0.33";
+  gitRevision = "276ed6d";
+  chromiumVersion = "138.0.7204.169";
   buildType = "Release";
 
   srcHash = selectSystem {
-    aarch64-linux = "sha256-kdO7c9oUfv0HK8wTmvYzw9S6EapnSGEQNCGN9D1JSL0=";
-    x86_64-linux = "sha256-3qgIhen6l/kxttyw0z78nmwox62riVhlmFSGPkUot7g=";
+    aarch64-linux = "sha256-CWO0jwDstuLfyNLGSR/DDxB6LYl8IySn04FxQ9MI6qQ=";
+    x86_64-linux = "sha256-M1lpsDCGqm65bR6tTglkW6ENliEmLDk/Ko+NW7UTtoc=";
   };
 
   src = fetchurl {
