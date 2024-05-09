From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: 1.65.126 -> 1.65.133
Date: Thu, 09 May 2024 02:03:48 +0000
Message-ID: <310262.patch.e78a747c15eb@nixpkgs.nixlore.dev>
In-Reply-To: <310262@nixpkgs.nixlore.dev>
References: <310262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310262/commits/e78a747c15eb3234a69fe788d04b06e6415ac3ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/brave/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 2f105dbcd70f..ae8e907e2d0a 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -6,17 +6,17 @@ callPackage ./make-brave.nix (removeAttrs args [ "callPackage" ])
     if stdenv.isAarch64 then
       {
         pname = "brave";
-        version = "1.65.126";
-        url = "https://github.com/brave/brave-browser/releases/download/v1.65.126/brave-browser_1.65.126_arm64.deb";
-        hash = "sha256-v2PbixM9g+AhvR6tJ9QDbaXF7ERlBBrNMIsLofFbAfU=";
+        version = "1.65.133";
+        url = "https://github.com/brave/brave-browser/releases/download/v1.65.133/brave-browser_1.65.133_arm64.deb";
+        hash = "sha256-+8cDWCghwmEvFln8/Aswc0Q4Ke4Rf3CwbV3q7vUEHcM=";
         platform = "aarch64-linux";
       }
     else if stdenv.isx86_64 then
       {
         pname = "brave";
-        version = "1.65.126";
-        url = "https://github.com/brave/brave-browser/releases/download/v1.65.126/brave-browser_1.65.126_amd64.deb";
-        hash = "sha256-DbdwCu9LwCeoH46egVY4AsOxcJDWilD2MdpyNdyJizw=";
+        version = "1.65.133";
+        url = "https://github.com/brave/brave-browser/releases/download/v1.65.133/brave-browser_1.65.133_amd64.deb";
+        hash = "sha256-+hrOi+Aub881hKD6XxB1Vj6N5/DJW5pyw2X5LvkIjBc=";
         platform = "x86_64-linux";
       }
     else
