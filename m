From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.gsl: 1.25.0 -> 1.25.1
Date: Mon, 25 Nov 2024 14:39:51 +0000
Message-ID: <359017.patch.798d1b5285aa@nixpkgs.nixlore.dev>
In-Reply-To: <359017@nixpkgs.nixlore.dev>
References: <359017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359017/commits/798d1b5285aac761baaddc9558b6c4b5670a0b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gsl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gsl/default.nix b/pkgs/development/ocaml-modules/gsl/default.nix
index fc81d53f1717..726714617f25 100644
--- a/pkgs/development/ocaml-modules/gsl/default.nix
+++ b/pkgs/development/ocaml-modules/gsl/default.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "gsl";
-  version = "1.25.0";
+  version = "1.25.1";
 
   minimalOCamlVersion = "4.12";
 
@@ -10,7 +10,7 @@ buildDunePackage rec {
     owner = "mmottl";
     repo = "gsl-ocaml";
     rev = version;
-    hash = "sha256-vxXv0ZcToXmdYu5k0aLdV3seNn3Y6Sgg+8dpy3Iw68I=";
+    hash = "sha256-h1jO2RheBBzxiBgig2yEPk4YyBaZxStt5f+KNZqHdBo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
