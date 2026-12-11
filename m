From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workcraft: 3.5.5 -> 3.5.6
Date: Fri, 11 Dec 2026 12:30:54 +0000
Message-ID: <600770.patch.070fc8d7af4f@nixpkgs.nixlore.dev>
In-Reply-To: <600770@nixpkgs.nixlore.dev>
References: <600770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600770/commits/070fc8d7af4f52860c4d477182abdc632ee15c35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workcraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/workcraft/package.nix b/pkgs/by-name/wo/workcraft/package.nix
index fea071c44337..30a08f3cd780 100644
--- a/pkgs/by-name/wo/workcraft/package.nix
+++ b/pkgs/by-name/wo/workcraft/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "workcraft";
-  version = "3.5.5";
+  version = "3.5.6";
 
   src = fetchurl {
     url = "https://github.com/workcraft/workcraft/releases/download/v${finalAttrs.version}/workcraft-v${finalAttrs.version}-linux.tar.gz";
-    hash = "sha256-zpuwNwVu9iH7JSHsSyGt3gl6swOHa2b9uDC8Ck2Mtno=";
+    hash = "sha256-dZWF4V3/M168mzRnMaqOt6WAXttPhbibXC4sMi50WqU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
