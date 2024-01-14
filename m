From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] live555: 2023.05.10 -> 2023.06.08
Date: Sun, 14 Jan 2024 16:32:23 +0000
Message-ID: <280963.patch.a09b74ea0f97@nixpkgs.nixlore.dev>
In-Reply-To: <280963@nixpkgs.nixlore.dev>
References: <280963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280963/commits/a09b74ea0f977c89843a4697c5654e9a0adb8441
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/live555/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/live555/package.nix b/pkgs/by-name/li/live555/package.nix
index 7ce51b21d62e..b3e5c00e3ec9 100644
--- a/pkgs/by-name/li/live555/package.nix
+++ b/pkgs/by-name/li/live555/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "live555";
-  version = "2023.05.10";
+  version = "2023.06.08";
 
   src = fetchurl {
     urls = [
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
       "https://download.videolan.org/contrib/live555/live.${finalAttrs.version}.tar.gz"
       "mirror://sourceforge/slackbuildsdirectlinks/live.${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-6ph9x4UYELkkJVIE9r25ycc5NOYbPcgAy9LRZebvGFY=";
+    hash = "sha256-2wSFscP41idx21a+Q8WPkHCLGd+fLnwwpTToOtiwxb8=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.isDarwin [
