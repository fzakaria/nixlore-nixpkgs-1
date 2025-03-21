From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pplite: migrate to flint3
Date: Fri, 21 Mar 2025 11:10:30 +0000
Message-ID: <391816.patch.223edfea2b07@nixpkgs.nixlore.dev>
In-Reply-To: <391816@nixpkgs.nixlore.dev>
References: <391816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391816/commits/223edfea2b0725610f7c69b3313652575b60d6fd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pplite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pp/pplite/package.nix b/pkgs/by-name/pp/pplite/package.nix
index 520bbbb057ed..cbdc9be37986 100644
--- a/pkgs/by-name/pp/pplite/package.nix
+++ b/pkgs/by-name/pp/pplite/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchurl,
-  flint,
+  flint3,
   gmp,
 }:
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    flint
+    flint3
     gmp
   ];
 
