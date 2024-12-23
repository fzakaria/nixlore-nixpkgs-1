From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] magpie: libgbm -> mesa
Date: Mon, 23 Dec 2024 17:26:39 +0000
Message-ID: <367708.patch.e774cd81765d@nixpkgs.nixlore.dev>
In-Reply-To: <367708@nixpkgs.nixlore.dev>
References: <367708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367708/commits/e774cd81765da01ddfd9b6cd439cfd2f87c358eb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: 656cab83ce77eb5a391bd80ea3bd8cc735079ae1
ref: 8b65c67d9b97c5d69107f490c0ca113cefe1ce40
---
 pkgs/by-name/ma/magpie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
index b5893def7984..65ff728acba0 100644
--- a/pkgs/by-name/ma/magpie/package.nix
+++ b/pkgs/by-name/ma/magpie/package.nix
@@ -32,7 +32,7 @@
   pipewire,
   libgudev,
   libwacom,
-  libgbm,
+  mesa,
   meson,
   nix-update-script,
   validatePkgConfig,
@@ -86,13 +86,13 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
     libcap_ng
     graphene
+    mesa # actually uses eglmesaext
   ];
 
   nativeBuildInputs = [
     desktop-file-utils
     gettext
     libxcvt
-    libgbm
     meson
     ninja
     xvfb-run
