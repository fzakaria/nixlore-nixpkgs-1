From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lomiri.morph-browser: 1.0.3 -> 1.1.0
Date: Sat, 21 Oct 2023 02:03:26 +0000
Message-ID: <262433.patch.dc0b27ef05fb@nixpkgs.nixlore.dev>
In-Reply-To: <262433@nixpkgs.nixlore.dev>
References: <262433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262433/commits/dc0b27ef05fb97653fb9b048fc115ba346277dd1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/applications/morph-browser/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
index 643609694804..6c4b1cb1ec21 100644
--- a/pkgs/desktops/lomiri/applications/morph-browser/default.nix
+++ b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
@@ -12,6 +12,7 @@
 , lomiri-ui-toolkit
 , pkg-config
 , python3
+, qqc2-suru-style
 , qtbase
 , qtdeclarative
 , qtquickcontrols2
@@ -26,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "morph-browser";
-  version = "1.0.3";
+  version = "1.1.0";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/morph-browser";
     rev = finalAttrs.version;
-    hash = "sha256-gzrNIIRTnIiL5T1HYy2x9mGawZwW6vhCt3b5k3NhpKI=";
+    hash = "sha256-C5iXv8VS8Mm1ryxK7Vi5tVmiM01OSIFiTyH0vP9B/xA=";
   };
 
   patches = [
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri-action-api
     lomiri-ui-extras
     lomiri-ui-toolkit
+    qqc2-suru-style
     qtquickcontrols2
     qtsystems
   ];
