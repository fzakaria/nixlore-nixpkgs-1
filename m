From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sqlc: remove adisbladis as maintainer
Date: Thu, 17 Oct 2024 02:38:56 +0000
Message-ID: <349184.patch.b1f7b0338ea5@nixpkgs.nixlore.dev>
In-Reply-To: <349184@nixpkgs.nixlore.dev>
References: <349184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349184/commits/b1f7b0338ea5efbefc153cd9859de45a1e6dfedc
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/sqlc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/sqlc/default.nix b/pkgs/development/tools/database/sqlc/default.nix
index 9340132b63d9..4ec22b7dfc84 100644
--- a/pkgs/development/tools/database/sqlc/default.nix
+++ b/pkgs/development/tools/database/sqlc/default.nix
@@ -24,6 +24,6 @@ buildGoModule {
     mainProgram = "sqlc";
     homepage = "https://sqlc.dev/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.adisbladis ];
+    maintainers = [ ];
   };
 }
