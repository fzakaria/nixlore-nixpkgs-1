From: "goatastronaut0212" <goatastronaut0212@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.13.2-redo -> 4.15.5-patch1
Date: Mon, 21 Oct 2024 01:56:24 +0000
Message-ID: <350124.patch.ee3281ad34de@nixpkgs.nixlore.dev>
In-Reply-To: <350124@nixpkgs.nixlore.dev>
References: <350124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350124/commits/ee3281ad34dec39c9a36f24e94ab901d81e979c3
X-GitHub-Login: goatastronaut0212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 5188209732f5..31e697a098d4 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -10,7 +10,7 @@
 , libXxf86vm
 }:
 let
-  version = "4.13.2-redo";
+  version = "4.14.5-patch1";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-bZXBgSjmW+fBdDfG7cqKkF4VLYw7Iq2mw5j6iDh2ZhY=";
+    hash = "sha256-NJFv6gdNms+qcouqR/NILnT+l6z0+vOU4bGT6FqaIUw=";
   };
 
   dontUnpack = true;
