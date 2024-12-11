From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: 3.0.0 -> 3.1.0
Date: Wed, 11 Dec 2024 20:47:51 +0000
Message-ID: <364354.patch.6aa89bdaf172@nixpkgs.nixlore.dev>
In-Reply-To: <364354@nixpkgs.nixlore.dev>
References: <364354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364354/commits/6aa89bdaf172dc2c33f91755d24ca53595a574ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pysolfc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
index 8d63aaed9488..dede95fe0c80 100644
--- a/pkgs/games/pysolfc/default.nix
+++ b/pkgs/games/pysolfc/default.nix
@@ -12,11 +12,11 @@
 
 python311Packages.buildPythonApplication rec {
   pname = "pysolfc";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchzip {
     url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-LPOm83K4bdzmmQskmAnSyYpz+5y9ktQAhYCkXpODYKI=";
+    hash = "sha256-rz4m5KZyxMwi6e9qYDgLG7ANWmVb/Xpp2tljCax+3z8=";
   };
 
   cardsets = stdenv.mkDerivation rec {
