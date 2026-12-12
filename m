From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 158.0.4370.61 -> 159.0.4402.55
Date: Sat, 12 Dec 2026 11:42:26 +0000
Message-ID: <601274.patch.0077663c4a73@nixpkgs.nixlore.dev>
In-Reply-To: <601274@nixpkgs.nixlore.dev>
References: <601274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601274/commits/0077663c4a737bf69ffef84e89baae87a49256c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c5b81b80a6cd2c020b67d01d6c888e8f50ed4a2)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 4341b4568890..4b9856c8f8c8 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.4370.61";
+    version = "159.0.4402.55";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-K06cdvv0Ax2YFBGTkSdjo9+df1qoL+jBoQ8/WOGWjt8=";
+      hash = "sha256-h5XOYLgSW12cjYqaLodVP5/ukj3oIx/y6sui9CPyFLs=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.4370.61";
-    uuid = "982946aa-7f5f-4124-a957-c84b783c0f64";
+    version = "159.0.4402.55";
+    uuid = "fbca0922-9e63-4dc1-8060-76d4e588a8ff";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-1YWCyEgxhIRal0JJmscvyIKmOSAUca1WliWEvlaeNlE=";
+      hash = "sha256-1O8bO0K5/Col6YaLMoh7Ccf8PAnW8lt3HOfqEvNCtDo=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index 8ff7d40f2c6d..b37ef8e9dfaa 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "158.0.4370.61";
+  version = "159.0.4402.55";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-QiTpM9XDvjfxXuaAQsFb4CaVpR4ItJXMCV1wF0DtwLA=";
-          mac64 = "sha256-zwlP040Zpdw5xpKDPPGZbDRYqcb3drv0Q6qoRYC5P58=";
-          linux64 = "sha256-CwiPbt/pE6S8AYAIKmc4llJO3mQ6ST/waaAVwkV7z1s=";
+          mac64_m1 = "sha256-iNeNxWsq5XuJzQJ5zQUcbMpH/d7KKTVXChanu5oSZEQ=";
+          mac64 = "sha256-B0ol3RCXpcidq7fbgiWQGW0SzI/0I+4J5zzL7Lo+DlM=";
+          linux64 = "sha256-8rd/cOBjDCJZEx7iLWMN3mWwhyfYCb8fF9gk80cpheA=";
         }
         .${driverArch};
       stripRoot = false;
