From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altair: 8.0.0 -> 8.0.4
Date: Sat, 30 Nov 2024 22:53:23 +0000
Message-ID: <360589.patch.c37dd6b8bcf7@nixpkgs.nixlore.dev>
In-Reply-To: <360589@nixpkgs.nixlore.dev>
References: <360589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360589/commits/c37dd6b8bcf7d71b1ceb6b77bbb6a2aaeade1f40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altair/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index 384ffd113a0c..ff47a033a994 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "altair";
-  version = "8.0.0";
+  version = "8.0.4";
 
   src = fetchurl {
     url = "https://github.com/imolorhe/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
-    sha256 = "sha256-q3AkqhE0hD6+cCv5UeZ4uyUi6Adrmxv4jMGYN7Keias=";
+    sha256 = "sha256-OimWSzVOL1JlBeZthw9Ybpfhd5TOkjIWoXbIny1lha4=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
