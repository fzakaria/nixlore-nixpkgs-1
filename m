From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpr: 1.11.0 -> 1.11.2
Date: Fri, 16 May 2025 14:26:20 +0000
Message-ID: <407642.patch.970f7c414225@nixpkgs.nixlore.dev>
In-Reply-To: <407642@nixpkgs.nixlore.dev>
References: <407642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407642/commits/970f7c414225a95c9ced9ceeed49cf1907cbb30c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpr/package.nix b/pkgs/by-name/cp/cpr/package.nix
index 9a587976dc07..7e9cc4aa2b4b 100644
--- a/pkgs/by-name/cp/cpr/package.nix
+++ b/pkgs/by-name/cp/cpr/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpr";
-  version = "1.11.0";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "libcpr";
     repo = "cpr";
     tag = finalAttrs.version;
-    hash = "sha256-jWyss0krj8MVFqU1LAig+4UbXO5pdcWIT+hCs9DxemM=";
+    hash = "sha256-nKX9AYVC4e3B+vOzXWZu8S4I5BNpKnqkFJ2e8bVAUE4=";
   };
 
   nativeBuildInputs = [
