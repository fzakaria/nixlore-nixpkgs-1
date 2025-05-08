From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.meminfo: unstable-2022-03-25 -> 1.1.1
Date: Thu, 08 May 2025 10:41:42 +0000
Message-ID: <405197.patch.7ad4b47eb4fd@nixpkgs.nixlore.dev>
In-Reply-To: <405197@nixpkgs.nixlore.dev>
References: <405197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405197/commits/7ad4b47eb4fd89063f8a9ab766669109ed6afc43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/meminfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/meminfo/default.nix b/pkgs/development/php-packages/meminfo/default.nix
index d7cca10ba328..d6e4495df45e 100644
--- a/pkgs/development/php-packages/meminfo/default.nix
+++ b/pkgs/development/php-packages/meminfo/default.nix
@@ -5,7 +5,7 @@
 }:
 
 buildPecl rec {
-  version = "unstable-2022-03-25";
+  version = "1.1.1";
   pname = "meminfo";
 
   src = fetchFromGitHub {
