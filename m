From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.vld: 0.18.0-unstable-2024-08-22 -> 0.18.0
Date: Sun, 22 Jun 2025 12:27:02 +0000
Message-ID: <418978.patch.46a0f1ac85c0@nixpkgs.nixlore.dev>
In-Reply-To: <418978@nixpkgs.nixlore.dev>
References: <418978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418978/commits/46a0f1ac85c0397ccecc7b8a5a17a4c81936667c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/vld/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
index 290350fc48af..3eca4d6b5172 100644
--- a/pkgs/development/php-packages/vld/default.nix
+++ b/pkgs/development/php-packages/vld/default.nix
@@ -8,7 +8,7 @@
 
 buildPecl {
   pname = "vld";
-  version = "0.18.0-unstable-2024-08-22";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "derickr";
