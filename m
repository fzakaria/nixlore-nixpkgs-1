From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidndkPkgs_27: init at 27.0.12077973
Date: Tue, 10 Jun 2025 01:48:10 +0000
Message-ID: <415463.patch.0c123f2c2098@nixpkgs.nixlore.dev>
In-Reply-To: <415463@nixpkgs.nixlore.dev>
References: <415463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415463/commits/0c123f2c2098a5aee9c958010ffdc9439097a0e8
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/androidndk-pkgs/default.nix | 1 +
 pkgs/top-level/all-packages.nix              | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
index 3fd4b5f66527..c071b2c61774 100644
--- a/pkgs/development/androidndk-pkgs/default.nix
+++ b/pkgs/development/androidndk-pkgs/default.nix
@@ -60,4 +60,5 @@ lib.recurseIntoAttrs {
   "24" = makeNdkPkgs "24.0.8215888" pkgs.llvmPackages_14;
   "25" = makeNdkPkgs "25.2.9519653" pkgs.llvmPackages_14;
   "26" = makeNdkPkgs "26.3.11579264" pkgs.llvmPackages_17;
+  "27" = makeNdkPkgs "27.0.12077973" pkgs.llvmPackages_18;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4c22adf0c47..0bfc4be4e062 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1859,6 +1859,7 @@ with pkgs;
   androidndkPkgs_24 = (callPackage ../development/androidndk-pkgs { })."24";
   androidndkPkgs_25 = (callPackage ../development/androidndk-pkgs { })."25";
   androidndkPkgs_26 = (callPackage ../development/androidndk-pkgs { })."26";
+  androidndkPkgs_27 = (callPackage ../development/androidndk-pkgs { })."27";
 
   androidsdk = androidenv.androidPkgs.androidsdk;
 
