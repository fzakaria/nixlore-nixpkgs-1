From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluejay: 1.0.2 -> 1.0.3
Date: Sat, 14 Jun 2025 22:27:44 +0000
Message-ID: <416814.patch.4a60249750b2@nixpkgs.nixlore.dev>
In-Reply-To: <416814@nixpkgs.nixlore.dev>
References: <416814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416814/commits/4a60249750b2f233a674af787fb9f0e248b8fea3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/by-name/bl/bluejay/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluejay/package.nix b/pkgs/by-name/bl/bluejay/package.nix
index f702954261e8..f033f62213e8 100644
--- a/pkgs/by-name/bl/bluejay/package.nix
+++ b/pkgs/by-name/bl/bluejay/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluejay";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "EbonJaeger";
     repo = "bluejay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mt64v+TccmB/0qV4+EeXbyjPmOM8cDXPV1nIH4FvXSA=";
+    hash = "sha256-18jpUaFeUIldtvnSuV8nCozO/KYog15AR+/3kby86hs=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     kdePackages.bluez-qt
+    kdePackages.kcolorscheme
     kdePackages.kconfig
     kdePackages.kcoreaddons
     kdePackages.kdbusaddons
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.kirigami
     kdePackages.kirigami-addons
     kdePackages.qtbase
+    kdePackages.qtdeclarative
   ];
 
   passthru.updateScript = nix-update-script { };
