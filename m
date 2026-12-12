From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-rules-dat: 202611302204 -> 202612112204
Date: Sat, 12 Dec 2026 02:46:17 +0000
Message-ID: <601140.patch.0a994129e516@nixpkgs.nixlore.dev>
In-Reply-To: <601140@nixpkgs.nixlore.dev>
References: <601140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601140/commits/0a994129e516fa61e92db86172eea8bdce2535fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
index 1db619594d5d..67d4c104739f 100644
--- a/pkgs/by-name/v2/v2ray-rules-dat/package.nix
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "v2ray-rules-dat";
-  version = "202611302204";
+  version = "202612112204";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,11 +26,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     geoipDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geoip.dat";
-      hash = "sha256-ncjn3o24MAzie2BvSjBjImVxPS8zvMVowNLETIJchoc=";
+      hash = "sha256-UfLWXcZCczQjWwnhR3ljwIckHSXwwWu/nadE0fS1EBM=";
     };
     geositeDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geosite.dat";
-      hash = "sha256-p+bo/xGawZzDZMsXCQg6n4IfVYKZL4Pu5XoBEnjWE2Q=";
+      hash = "sha256-WTyLe8N5yo7r8Gj7Wyq+vhil5eUoOrEY4aB3530F9rA=";
     };
     updateScript = ./update.sh;
   };
