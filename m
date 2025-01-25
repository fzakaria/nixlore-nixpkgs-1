From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] hiddify-app: remove aucub from maintainers
Date: Sat, 25 Jan 2025 22:15:11 +0000
Message-ID: <376811.patch.f267c6d2a9ea@nixpkgs.nixlore.dev>
In-Reply-To: <376811@nixpkgs.nixlore.dev>
References: <376811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376811/commits/f267c6d2a9eac0e1b02b05692e4c90d73f3223bc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 88ce64869f5c..8bf513af5713 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -65,7 +65,7 @@ let
       mainProgram = "HiddifyCli";
       license = lib.licenses.cc-by-nc-sa-40;
       platforms = lib.platforms.linux;
-      maintainers = with lib.maintainers; [ aucub ];
+      maintainers = with lib.maintainers; [ ];
     };
   };
 in
@@ -148,6 +148,6 @@ flutter324.buildFlutterApplication {
     mainProgram = "hiddify";
     license = lib.licenses.cc-by-nc-sa-40;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ aucub ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
