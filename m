From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81Extensions.meminfo: unstable-2022-03-25 -> 1.1.1
Date: Fri, 03 Nov 2023 05:22:30 +0000
Message-ID: <265149.patch.50f901141ea5@nixpkgs.nixlore.dev>
In-Reply-To: <265149@nixpkgs.nixlore.dev>
References: <265149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265149/commits/50f901141ea5e0a820adf734f05bd84a51e07526
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/meminfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/meminfo/default.nix b/pkgs/development/php-packages/meminfo/default.nix
index d170243be20c..96e5e4e48492 100644
--- a/pkgs/development/php-packages/meminfo/default.nix
+++ b/pkgs/development/php-packages/meminfo/default.nix
@@ -1,7 +1,7 @@
 { buildPecl, lib, fetchFromGitHub }:
 
 buildPecl rec {
-  version = "unstable-2022-03-25";
+  version = "1.1.1";
   pname = "meminfo";
 
   src = fetchFromGitHub {
