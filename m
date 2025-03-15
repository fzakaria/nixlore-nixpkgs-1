From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minecraft-server: fix package example
Date: Sat, 15 Mar 2025 17:38:38 +0000
Message-ID: <390188.patch.f961f717e76a@nixpkgs.nixlore.dev>
In-Reply-To: <390188@nixpkgs.nixlore.dev>
References: <390188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390188/commits/f961f717e76a9024585b2f23fef0e09e9e56b83d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/minecraft-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index bc56feffb748..6eec52d32e6b 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -148,7 +148,7 @@ in {
       };
 
       package = lib.mkPackageOption pkgs "minecraft-server" {
-        example = "minecraft-server_1_12_2";
+        example = "pkgs.minecraft-server_1_12_2";
       };
 
       jvmOpts = lib.mkOption {
