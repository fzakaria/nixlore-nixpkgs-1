From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81Extensions.meminfo: unstable-2022-03-25 -> 1.1.1
Date: Sun, 28 Jan 2024 08:50:16 +0000
Message-ID: <284468.patch.993c598c1ec4@nixpkgs.nixlore.dev>
In-Reply-To: <284468@nixpkgs.nixlore.dev>
References: <284468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284468/commits/993c598c1ec4d1afb2f3f1851190448fbbb81768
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
