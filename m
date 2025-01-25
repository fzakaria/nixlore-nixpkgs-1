From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] refine: remove aucub from maintainers
Date: Sat, 25 Jan 2025 22:15:23 +0000
Message-ID: <376811.patch.8f05c5c8c9d4@nixpkgs.nixlore.dev>
In-Reply-To: <376811@nixpkgs.nixlore.dev>
References: <376811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376811/commits/8f05c5c8c9d42482fcc568d6b187807f590983be
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refine/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
index 3edc02195dc3..bfad38b7fcd8 100644
--- a/pkgs/by-name/re/refine/package.nix
+++ b/pkgs/by-name/re/refine/package.nix
@@ -95,9 +95,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "refine";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [
-      getchoo
-      aucub
-    ];
+    maintainers = with lib.maintainers; [ getchoo ];
   };
 }
