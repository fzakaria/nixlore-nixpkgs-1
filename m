From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/50] glasskube: unpin go
Date: Wed, 19 Feb 2025 09:48:36 +0000
Message-ID: <383299.patch.36fb67d12f33@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/36fb67d12f333ebe41c8d38d6b2d5fbdbb5c64d6
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glasskube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glasskube/package.nix b/pkgs/by-name/gl/glasskube/package.nix
index 7b3433834157..3b650ecdffc7 100644
--- a/pkgs/by-name/gl/glasskube/package.nix
+++ b/pkgs/by-name/gl/glasskube/package.nix
@@ -1,5 +1,5 @@
 { lib
-, buildGo123Module
+, buildGoModule
 , buildNpmPackage
 , fetchFromGitHub
 , nix-update-script
@@ -35,7 +35,7 @@ let
     '';
   };
 
-in buildGo123Module rec {
+in buildGoModule rec {
   inherit version;
   pname = "glasskube";
 
