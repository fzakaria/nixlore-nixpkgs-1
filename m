From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swt: fix link to upstream GTK4 tracking issue
Date: Mon, 06 Jan 2025 17:08:55 +0000
Message-ID: <371498.patch.cb5d943e5ff6@nixpkgs.nixlore.dev>
In-Reply-To: <371498@nixpkgs.nixlore.dev>
References: <371498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371498/commits/cb5d943e5ff630cc2d03bc8c81d768aaf781e41e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index 8c43aea736f0..75b6c994da35 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -63,8 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
   AWT_LIB_PATH = "${jdk}/lib/openjdk/lib";
   # Used by the makefile which is responsible for the shared objects only
   OUTPUT_DIR = "${placeholder "out"}/lib";
-  # GTK4 is not supported yet. Waiting for:
-  # https://github.com/eclipse-platform/eclipse.platform.swt/pull/1482
+  # GTK4 is not supported yet. See:
+  # https://github.com/eclipse-platform/eclipse.platform.swt/issues/652
   makeFlags = "gtk3";
   preBuild = ''
     cd library
