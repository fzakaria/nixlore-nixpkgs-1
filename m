From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] binutils-unwrapped: 2.46.1 -> 2.47
Date: Sun, 06 Dec 2026 13:02:36 +0000
Message-ID: <598304.patch.4339ffd29d5e@nixpkgs.nixlore.dev>
In-Reply-To: <598304@nixpkgs.nixlore.dev>
References: <598304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598304/commits/4339ffd29d5ea92e418e86298c542b617fa6e255
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 1959e69d3e91..231a54000945 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -23,7 +23,7 @@
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
 
-  version = "2.46.1";
+  version = "2.47";
 
   #INFO: The targetPrefix prepended to binary names to allow multiple binuntils
   # on the PATH to both be usable.
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnu/binutils/binutils-${version}.tar.bz2";
-    hash = "sha256-Mk7UCtomM6KOql0QTKXbFl/TzDFizB1Ip7f6nJMtpDk=";
+    hash = "sha256-MGgSjHXNqfiYzLQhHTYCRujhlf/MnftlWyOuI6VIAOg=";
   };
 
   # WARN: this package is used for bootstrapping fetchurl, and thus cannot use
