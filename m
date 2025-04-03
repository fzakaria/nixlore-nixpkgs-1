From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] snagboot: use callPackage instead of python3Packages.callPackage
Date: Thu, 03 Apr 2025 15:24:58 +0000
Message-ID: <395785.patch.0887380184c4@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/0887380184c4b48b2bf30f8db0867fd1cdad61ad
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0aa34693d85..98fdd95bf4c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1206,7 +1206,7 @@ with pkgs;
 
   shaperglot = with python3Packages; toPythonApplication shaperglot;
 
-  snagboot = python3.pkgs.callPackage ../applications/misc/snagboot { };
+  snagboot = callPackage ../applications/misc/snagboot { };
 
   slipstream = callPackage ../tools/games/slipstream {
     jdk = jdk8;
