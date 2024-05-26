From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remnote: 1.16.4 -> 1.16.18
Date: Sun, 26 May 2024 16:56:53 +0000
Message-ID: <314894.patch.96452a3d9b1a@nixpkgs.nixlore.dev>
In-Reply-To: <314894@nixpkgs.nixlore.dev>
References: <314894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314894/commits/96452a3d9b1afaa3c82fcd7ff43fb47e62b2b8d0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8577edcca8b9f7afcb580e3fabe5ed774143a6eb)
---
 pkgs/applications/misc/remnote/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index e903ca8de12d..f09a0181e71f 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -5,10 +5,10 @@
 }:
 let
   pname = "remnote";
-  version = "1.16.4";
+  version = "1.16.18";
   src = fetchurl {
-    url = "https://download.remnote.io/remnote-desktop/RemNote-${version}.AppImage";
-    hash = "sha256-dgbQ0cbPq7BSQ9VwwH6+GoAxb85HDxRixfjeDJBtOrg=";
+    url = "https://download2.remnote.io/remnote-desktop2/RemNote-${version}.AppImage";
+    hash = "sha256-ps7Rl1oA2QOPvO2XeCY8DrWtCV9WPlX9jbhypz2ZARA=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
