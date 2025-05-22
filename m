From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] freecad: add grimmauld to maintainers
Date: Thu, 22 May 2025 01:48:50 +0000
Message-ID: <409606.patch.cde8e30ccaf4@nixpkgs.nixlore.dev>
In-Reply-To: <409606@nixpkgs.nixlore.dev>
References: <409606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409606/commits/cde8e30ccaf455b37557de113f451a5eb32a649b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84fbb41ac80a6a74794633ef131f631c05ef990c)
---
 pkgs/by-name/fr/freecad/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 6f5462cb38d4..cc7c7138ad4b 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -241,7 +241,10 @@ freecad-utils.makeCustomizable (
         right at home with FreeCAD.
       '';
       license = lib.licenses.lgpl2Plus;
-      maintainers = with lib.maintainers; [ srounce ];
+      maintainers = with lib.maintainers; [
+        srounce
+        grimmauld
+      ];
       platforms = lib.platforms.linux;
     };
   })
