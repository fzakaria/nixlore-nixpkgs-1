From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fopnu: 1.67 -> 1.68
Date: Fri, 27 Jun 2025 00:37:35 +0000
Message-ID: <420385.patch.d4338e081d05@nixpkgs.nixlore.dev>
In-Reply-To: <420385@nixpkgs.nixlore.dev>
References: <420385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420385/commits/d4338e081d05dfa61e8320ba5424564d25a3b911
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fopnu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fopnu/package.nix b/pkgs/by-name/fo/fopnu/package.nix
index db2a9a89a9b7..dd5d825af329 100644
--- a/pkgs/by-name/fo/fopnu/package.nix
+++ b/pkgs/by-name/fo/fopnu/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "fopnu";
-  version = "1.67";
+  version = "1.68";
 
   src = fetchurl {
     url = "https://download2.fopnu.com/download/fopnu-${version}-1.x86_64.manualinstall.tar.gz";
-    hash = "sha256-O8wmf+/moIZlxZfqozftWEABQR0qPbw41erCxfmV3Mc=";
+    hash = "sha256-q+nI0s4zu6+Lr8pdEyR8/zOkq5ULydYt2bntvzyalZo=";
   };
 
   nativeBuildInputs = [
