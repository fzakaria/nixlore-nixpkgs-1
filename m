From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] experienced-pixel-dungeon: 2.18 -> 2.18.2
Date: Fri, 13 Sep 2024 09:10:58 +0000
Message-ID: <341537.patch.56b263c7d486@nixpkgs.nixlore.dev>
In-Reply-To: <341537@nixpkgs.nixlore.dev>
References: <341537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341537/commits/56b263c7d48616bd2de97bbd4e4a9a5a0cd00224
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../experienced-pixel-dungeon/default.nix                     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/shattered-pixel-dungeon/experienced-pixel-dungeon/default.nix b/pkgs/games/shattered-pixel-dungeon/experienced-pixel-dungeon/default.nix
index ec379dfef033..60a0b67232ca 100644
--- a/pkgs/games/shattered-pixel-dungeon/experienced-pixel-dungeon/default.nix
+++ b/pkgs/games/shattered-pixel-dungeon/experienced-pixel-dungeon/default.nix
@@ -4,13 +4,13 @@
 
 callPackage ../generic.nix rec {
   pname = "experienced-pixel-dungeon";
-  version = "2.18";
+  version = "2.18.2";
 
   src = fetchFromGitHub {
     owner = "TrashboxBobylev";
     repo = "Experienced-Pixel-Dungeon-Redone";
     rev = "ExpPD-${version}";
-    hash = "sha256-jOKHBd9LaDn3oqLdQWqAcJnicktlbkDGw00nT8JveoI=";
+    hash = "sha256-REBltg7rKgrNSKHh3QuG8XVLPivS1fAtyqf/TRjH0W0=";
   };
 
   desktopName = "Experienced Pixel Dungeon";
