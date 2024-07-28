From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.prisma: add meta.mainProgram
Date: Sun, 28 Jul 2024 17:48:51 +0000
Message-ID: <330694.patch.95eb05041a48@nixpkgs.nixlore.dev>
In-Reply-To: <330694@nixpkgs.nixlore.dev>
References: <330694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330694/commits/95eb05041a4833786095a2b381af7732d3a61a59
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/prisma-engines/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
index 2cf15193c050..1471771f65c6 100644
--- a/pkgs/development/tools/database/prisma-engines/default.nix
+++ b/pkgs/development/tools/database/prisma-engines/default.nix
@@ -74,6 +74,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.prisma.io/";
     license = licenses.asl20;
     platforms = platforms.unix;
+    mainProgram = "prisma";
     maintainers = with maintainers; [ pimeys tomhoule aqrln ];
   };
 }
