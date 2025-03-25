From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nettee: 0.3.4 -> 0.3.5, switch to SourceForge
Date: Tue, 25 Mar 2025 22:16:59 +0000
Message-ID: <393218.patch.dccbe20d9e82@nixpkgs.nixlore.dev>
In-Reply-To: <393218@nixpkgs.nixlore.dev>
References: <393218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393218/commits/dccbe20d9e8207171db3e5223c571081251a259c
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nettee/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/nettee/default.nix b/pkgs/tools/networking/nettee/default.nix
index ccdc96cd3c42..070c06d9c238 100644
--- a/pkgs/tools/networking/nettee/default.nix
+++ b/pkgs/tools/networking/nettee/default.nix
@@ -6,8 +6,8 @@
 }:
 
 let
-  version = "0.3.4";
-  sha256 = "00xbkp99x9v07r34w7m2p8gak5hdsdbka36n7a733rdrrkgf5z7r";
+  version = "0.3.5";
+  hash = "sha256-WeZ18CLexdWy8RlHNh0Oo/6KXxzShZT8/xklAWyB8ss=";
 
 in
 stdenv.mkDerivation {
@@ -15,8 +15,8 @@ stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "http://saf.bio.caltech.edu/pub/software/linux_or_unix_tools/beta-nettee-${version}.tar.gz";
-    inherit sha256;
+    url = "mirror://sourceforge/nettee/nettee-${version}.tar.gz";
+    inherit hash;
   };
 
   meta = {
