From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeular: 6.8.5 -> 6.9.0
Date: Thu, 30 Jan 2025 01:13:31 +0000
Message-ID: <377859.patch.a49d8ac86b6a@nixpkgs.nixlore.dev>
In-Reply-To: <377859@nixpkgs.nixlore.dev>
References: <377859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377859/commits/a49d8ac86b6a2a4b3e73fa9f24d268c5b6e5c28c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timeular/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timeular/package.nix b/pkgs/by-name/ti/timeular/package.nix
index e3174edfb498..e4f166f2823d 100644
--- a/pkgs/by-name/ti/timeular/package.nix
+++ b/pkgs/by-name/ti/timeular/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "6.8.5";
+  version = "6.9.0";
   pname = "timeular";
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/timeular-desktop-packages/linux/production/Timeular-${version}.AppImage";
-    hash = "sha256-hawVddF6jt0/fTL0bWAoK82F7mqskQLEO6w7/HBLLxQ=";
+    hash = "sha256-qesdlKl07EUjdzjQVa1ajaY229jGtXvu86LgcBvmIi0=";
   };
 
   appimageContents = appimageTools.extractType2 {
