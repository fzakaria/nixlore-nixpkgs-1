From: "James Robinson" <james.robinson@raspberrypi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Wed, 13 Mar 2024 10:13:52 +0000
Message-ID: <295573.patch.4c4c5c7202ea@nixpkgs.nixlore.dev>
In-Reply-To: <295573@nixpkgs.nixlore.dev>
References: <295573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295573/commits/4c4c5c7202ea0b13ad17016643dabb9bbe5bb727
X-GitHub-Login: jrobinson-uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File name in help message was incorrect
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
 
