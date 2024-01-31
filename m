From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81Extensions.meminfo: unstable-2022-03-25 -> 1.1.1
Date: Wed, 31 Jan 2024 18:16:44 +0000
Message-ID: <285330.patch.a35e26b96666@nixpkgs.nixlore.dev>
In-Reply-To: <285330@nixpkgs.nixlore.dev>
References: <285330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285330/commits/a35e26b966668ee2061661a79fd6727ec54fba95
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
