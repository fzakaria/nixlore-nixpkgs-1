From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-gui: 0.31.1 -> 0.32.0
Date: Thu, 13 Feb 2025 00:50:08 +0000
Message-ID: <381613.patch.4ee8be94120c@nixpkgs.nixlore.dev>
In-Reply-To: <381613@nixpkgs.nixlore.dev>
References: <381613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381613/commits/4ee8be94120c52ef5ddfecbe0eeb24b38f031975
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-gui/package.nix b/pkgs/by-name/gn/gnustep-gui/package.nix
index 560daf72581f..5ade6dec4b51 100644
--- a/pkgs/by-name/gn/gnustep-gui/package.nix
+++ b/pkgs/by-name/gn/gnustep-gui/package.nix
@@ -7,12 +7,12 @@
 }:
 
 clangStdenv.mkDerivation (finalAttrs: {
-  version = "0.31.1";
+  version = "0.32.0";
   pname = "gnustep-gui";
 
   src = fetchzip {
     url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-gui-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-+4XEJ6PKpantbIbyNroFMaNBTFffkuW/ajSocGQO9Mo=";
+    sha256 = "sha256-HEH80P51mnLRt4+d+gzpGCv4u6oOdf+x68CcvkR6G/o=";
   };
 
   nativeBuildInputs = [ wrapGNUstepAppsHook ];
