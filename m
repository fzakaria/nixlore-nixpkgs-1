From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Extensions.xdebug: 3.3.2 -> 3.4.0
Date: Fri, 29 Nov 2024 09:12:37 +0000
Message-ID: <360080.patch.b2a1ce0e31a2@nixpkgs.nixlore.dev>
In-Reply-To: <360080@nixpkgs.nixlore.dev>
References: <360080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360080/commits/b2a1ce0e31a2a73dadcbc5a6cb97bed3f93a4f09
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65d311a74581cbe14e45f5b3b897e3ebf27323a7)
---
 pkgs/development/php-packages/xdebug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/xdebug/default.nix b/pkgs/development/php-packages/xdebug/default.nix
index 56fff995095e..cd340771376e 100644
--- a/pkgs/development/php-packages/xdebug/default.nix
+++ b/pkgs/development/php-packages/xdebug/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "3.3.2";
+  version = "3.4.0";
 in
 buildPecl {
   inherit version;
@@ -17,7 +17,7 @@ buildPecl {
     owner = "xdebug";
     repo = "xdebug";
     rev = version;
-    hash = "sha256-3Hj/6pFLwJkVfsUIkX9lP8cOa1cVjobqHZd/cnH0TaU=";
+    hash = "sha256-Gt6/ARrUzmsAhsdkKPNiX0CBmWTv7D3mHnxvvWjbLnE=";
   };
 
   doCheck = true;
