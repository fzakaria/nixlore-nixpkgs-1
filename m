From: "Pierre Allix" <pierre.allix.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gp-saml-gui: 20230507 -> 20240731
Date: Wed, 31 Jul 2024 10:03:09 +0000
Message-ID: <331249.patch.8d6ad83102fe@nixpkgs.nixlore.dev>
In-Reply-To: <331249@nixpkgs.nixlore.dev>
References: <331249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331249/commits/8d6ad83102fef407ad1cc95cbb35b38522f2c84e
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gp-saml-gui/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
index d2c3bfc29210..105d5f6c68ba 100644
--- a/pkgs/tools/networking/gp-saml-gui/default.nix
+++ b/pkgs/tools/networking/gp-saml-gui/default.nix
@@ -12,13 +12,13 @@
 }:
 buildPythonPackage rec {
   pname = "gp-saml-gui";
-  version = "0.1+20230507-${lib.strings.substring 0 7 src.rev}";
+  version = "0.1+20240731-${lib.strings.substring 0 7 src.rev}";
 
   src = fetchFromGitHub {
     owner = "dlenski";
     repo = "gp-saml-gui";
-    rev = "258f47cdc4a8ed57a1eef16667f6cad0d1cb49b1";
-    sha256 = "sha256-g10S8C32mnOymCmGNdM8gmGpYn5/ObMJK3g6amKtQmI=";
+    rev = "c46af04b3a6325b0ecc982840d7cfbd1629b6d43";
+    sha256 = "sha256-4MFHad1cuCWawy2hrqdXOgud0pXpYiV9J3Jwqyg4Udk=";
   };
 
   buildInputs = lib.optional stdenv.isLinux glib-networking;
