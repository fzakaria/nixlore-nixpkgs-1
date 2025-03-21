From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] normaliz: migrate to flint3
Date: Fri, 21 Mar 2025 11:06:01 +0000
Message-ID: <391815.patch.8946046dd0d1@nixpkgs.nixlore.dev>
In-Reply-To: <391815@nixpkgs.nixlore.dev>
References: <391815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391815/commits/8946046dd0d1f496fefbcefe09fbf42d916390ff
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/normaliz/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/normaliz/package.nix b/pkgs/by-name/no/normaliz/package.nix
index 5c660e5de41c..50de4181591a 100644
--- a/pkgs/by-name/no/normaliz/package.nix
+++ b/pkgs/by-name/no/normaliz/package.nix
@@ -4,8 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   gmpxx,
-  flint,
-  arb,
+  flint3,
   nauty,
 }:
 
@@ -22,8 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gmpxx
-    flint
-    arb
+    flint3
     nauty
   ];
 
