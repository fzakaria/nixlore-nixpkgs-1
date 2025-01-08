From: "nulladmin1" <shrey.deogade@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Format package.nix
Date: Wed, 08 Jan 2025 03:25:24 +0000
Message-ID: <372015.patch.26f857790c3b@nixpkgs.nixlore.dev>
In-Reply-To: <372015@nixpkgs.nixlore.dev>
References: <372015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372015/commits/26f857790c3bd0c6baaba15c5e3989a73ef17eff
X-GitHub-Login: nulladmin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ingrid-core/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/ingrid-core/package.nix b/pkgs/by-name/in/ingrid-core/package.nix
index 1de8906182a8..d36b03c47df6 100644
--- a/pkgs/by-name/in/ingrid-core/package.nix
+++ b/pkgs/by-name/in/ingrid-core/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
     description = "Crossword-generating library and CLI tool";
     homepage = "https://ingrid.cx";
     mainProgram = "ingrid_core";
-    maintainers = with maintainers; [nulladmin1];
+    maintainers = with maintainers; [ nulladmin1 ];
     license = licenses.mit;
   };
 }
