From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_session-desktop:_1.15.2_=E2=86=92_1.16.3?=
Date: Tue, 15 Jul 2025 15:14:10 +0000
Message-ID: <425464.patch.d521745d6cc5@nixpkgs.nixlore.dev>
In-Reply-To: <425464@nixpkgs.nixlore.dev>
References: <425464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425464/commits/d521745d6cc57c42e77f3ff3534a198dfa5142bc
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/session-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index b9183d1da7e7..c505a6b37d30 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -9,12 +9,12 @@
 }:
 
 let
-  version = "1.15.2";
+  version = "1.16.3";
   pname = "session-desktop";
 
   src = fetchurl {
     url = "https://github.com/session-foundation/session-desktop/releases/download/v${version}/session-desktop-linux-x86_64-${version}.AppImage";
-    hash = "sha256-xQ/Fjg04XgXUioCCU0+sOLaTWZV1z05EmzZCqEU++Ok=";
+    hash = "sha256-RJjU3cixWM7UwEb6EIr6zqvsSxPbUFVrNNx6Rupedq4=";
   };
   appimage = appimageTools.wrapType2 { inherit version pname src; };
   appimage-contents = appimageTools.extractType2 { inherit version pname src; };
