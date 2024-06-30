From: "James Robinson" <james.robinson@raspberrypi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] worldofgoo: fix typo in help message
Date: Sun, 30 Jun 2024 21:16:31 +0000
Message-ID: <323667.patch.34fe9ad33846@nixpkgs.nixlore.dev>
In-Reply-To: <323667@nixpkgs.nixlore.dev>
References: <323667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323667/commits/34fe9ad338461ba21cbd6ffdcc72ca94b249b3e7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File name in help message was incorrect
---
 pkgs/games/worldofgoo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/worldofgoo/default.nix b/pkgs/games/worldofgoo/default.nix
index 123e296f5e0a..a54cea0ae9f9 100644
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
 
