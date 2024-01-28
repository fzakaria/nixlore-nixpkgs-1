From: "James Robinson" <james.robinson@raspberrypi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Sun, 28 Jan 2024 10:20:55 +0000
Message-ID: <284480.patch.a901e99a431a@nixpkgs.nixlore.dev>
In-Reply-To: <284480@nixpkgs.nixlore.dev>
References: <284480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284480/commits/a901e99a431ad2574f6567b2acdf11114779219e
X-GitHub-Login: jrobinson-uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

file name has extra "." in it
---
 pkgs/games/worldofgoo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/worldofgoo/default.nix b/pkgs/games/worldofgoo/default.nix
index 4b38c86fbdce..660fa0bce9e0 100644
--- a/pkgs/games/worldofgoo/default.nix
+++ b/pkgs/games/worldofgoo/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   helpMsg = ''
     We cannot download the full version automatically, as you require a license.
     Once you have bought a license, you need to add your downloaded version to the nix store.
-    You can do this by using "nix-prefetch-url file://\$PWD/${pname}.Linux${version}.sh"
+    You can do this by using "nix-prefetch-url file://\$PWD/${pname}.Linux.${version}.sh"
     in the directory where you saved it.
   '';
 
