From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrio-plus: 0.27.5 -> 0.27.7
Date: Sun, 09 Mar 2025 07:24:40 +0000
Message-ID: <388385.patch.aff5a9861bf7@nixpkgs.nixlore.dev>
In-Reply-To: <388385@nixpkgs.nixlore.dev>
References: <388385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388385/commits/aff5a9861bf75209ffcd7d00a6ae0905f385ff3a
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-plus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
index c726d9cafab5..3ed2f6788dbf 100644
--- a/pkgs/by-name/te/tetrio-plus/package.nix
+++ b/pkgs/by-name/te/tetrio-plus/package.nix
@@ -13,14 +13,14 @@
 }:
 
 let
-  version = "0.27.5";
+  version = "0.27.7";
   tag = "electron-v${version}-tetrio-v${tetrio-desktop.version}";
 
   src = fetchFromGitLab {
     owner = "UniQMG";
     repo = "tetrio-plus";
     inherit tag;
-    hash = "sha256-hbHofrC2dJOh2kh3VLb/d0dHrcszyqTyID1PAaGApxY=";
+    hash = "sha256-AEn1TrC0hUVRgfL2QZ5TMN8pTOm36zpHr2b/LqQp5RY=";
   };
 
   offlineCache = fetchYarnDeps {
