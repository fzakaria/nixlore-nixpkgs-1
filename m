From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] !fixup Address PR feedback part 3
Date: Mon, 22 Apr 2024 08:38:28 +0000
Message-ID: <305952.patch.647738b3277a@nixpkgs.nixlore.dev>
In-Reply-To: <305952@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952/commits/647738b3277ada730224a7cbf4a2eeb95cb40de2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathemagix/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
index ba299f639d72..f9c53759dfb7 100644
--- a/pkgs/by-name/ma/mathemagix/package.nix
+++ b/pkgs/by-name/ma/mathemagix/package.nix
@@ -23,15 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   buildInputs = [
-    readline
-    ncurses
+    gmp
     libtool
+    mpfr
+    ncurses
+    readline
   ];
 
   nativeBuildInputs = [
     bison
-    gmp
-    mpfr
   ];
 
   preConfigure = ''
