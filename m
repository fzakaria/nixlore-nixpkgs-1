From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecdsautils: 0.4.1 -> 0.4.2
Date: Sun, 13 Oct 2024 08:45:41 +0000
Message-ID: <348217.patch.94a782185202@nixpkgs.nixlore.dev>
In-Reply-To: <348217@nixpkgs.nixlore.dev>
References: <348217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348217/commits/94a78218520223eb6ab56faf5ed148061e4020d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ecdsautils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ecdsautils/default.nix b/pkgs/tools/security/ecdsautils/default.nix
index 69ce4aa511b6..efc6f6f8e53f 100644
--- a/pkgs/tools/security/ecdsautils/default.nix
+++ b/pkgs/tools/security/ecdsautils/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "ecdsautils";
-  version = "0.4.1";
+  version = "0.4.2";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     owner = "freifunk-gluon";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-dv0guQTmot5UO1GkMgzvD6uJFyum5kV89LI3xWS1DZA=";
+    sha256 = "sha256-vGHLAX/XOtePvdT/rljCOdlILHVO20mCt6p+MUi13dg=";
   };
 
   nativeBuildInputs = with pkgs; [ cmake pkg-config doxygen ];
