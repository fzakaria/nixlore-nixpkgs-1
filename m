From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-whiteboard-server: add meta.mainProgram
Date: Fri, 21 Mar 2025 14:08:05 +0000
Message-ID: <391874.patch.fac6704b010b@nixpkgs.nixlore.dev>
In-Reply-To: <391874@nixpkgs.nixlore.dev>
References: <391874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391874/commits/fac6704b010b5df0cb523b12f4e21b572bcfa418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 889f5b5052a6f97fbcef3b1b4e1d05d5331dcf54)
---
 pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
index e778332cee35..b55e958625af 100644
--- a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
+++ b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
@@ -31,5 +31,6 @@ buildNpmPackage rec {
     homepage = "https://apps.nextcloud.com/apps/whiteboard";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.onny ];
+    mainProgram = "nextcloud-whiteboard-server";
   };
 }
