From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: add mainProgram
Date: Fri, 16 May 2025 15:23:13 +0000
Message-ID: <407652.patch.fc64ead73934@nixpkgs.nixlore.dev>
In-Reply-To: <407652@nixpkgs.nixlore.dev>
References: <407652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407652/commits/fc64ead7393442708fb1add9109b80d0e274385a
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
index a93ede2a89ab..211d6ab02f37 100644
--- a/pkgs/games/minecraft-servers/derivation.nix
+++ b/pkgs/games/minecraft-servers/derivation.nix
@@ -50,5 +50,6 @@ stdenv.mkDerivation {
       tomberek
       costrouc
     ];
+    mainProgram = "minecraft-server";
   };
 }
