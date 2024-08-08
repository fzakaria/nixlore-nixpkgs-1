From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] bonmin: add osi, for BonOsiTMINLPInterface
Date: Thu, 08 Aug 2024 21:54:53 +0000
Message-ID: <333314.patch.5ea10311c94f@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314/commits/5ea10311c94f805e6f472a275b300e14e5588da7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/bonmin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/bonmin/default.nix b/pkgs/development/libraries/science/math/bonmin/default.nix
index ab325140f3ac..1b6cbedfb489 100644
--- a/pkgs/development/libraries/science/math/bonmin/default.nix
+++ b/pkgs/development/libraries/science/math/bonmin/default.nix
@@ -13,6 +13,7 @@
 , ipopt
 , lapack
 , libamplsolver
+, osi
 , texliveSmall
 , zlib
 }:
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     ipopt
     lapack
     libamplsolver
+    osi
     zlib
   ];
 
