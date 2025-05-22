From: "Andy Zhang" <1329212+zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.0.693 -> 4.0.710
Date: Thu, 22 May 2025 22:18:43 +0000
Message-ID: <409927.patch.bb125b4ed88f@nixpkgs.nixlore.dev>
In-Reply-To: <409927@nixpkgs.nixlore.dev>
References: <409927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409927/commits/bb125b4ed88f016f2e503b492a800e68f43976a1
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 4d709b6b0e5f..acec4118ebc7 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -9,10 +9,10 @@
 }:
 let
   pname = "beeper";
-  version = "4.0.693";
+  version = "4.0.710";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}.AppImage";
-    hash = "sha256-+m4pmDYnn4fWAp8Ve7hjNaFClPU8tLIAVGQSJNlo/p0=";
+    hash = "sha256-8NwntTrxxWScww0i2DlbVUg5KBlE3WcCVq5P1so8/ig=";
   };
   appimageContents = appimageTools.extract {
     inherit pname version src;
