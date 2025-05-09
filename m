From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrPlugins.fritzbox: pin boost to 1.86
Date: Fri, 09 May 2025 19:59:19 +0000
Message-ID: <405701.patch.874b1d39f6c1@nixpkgs.nixlore.dev>
In-Reply-To: <405701@nixpkgs.nixlore.dev>
References: <405701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405701/commits/874b1d39f6c1c5bdab6124000600eb426f957aee
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index ef35f18b2f86..05f1b637f101 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -4,7 +4,7 @@
   vdr,
   fetchFromGitHub,
   graphicsmagick,
-  boost,
+  boost186,
   libgcrypt,
   ncurses,
   callPackage,
@@ -155,7 +155,7 @@ in
 
     buildInputs = [
       vdr
-      boost
+      boost186
       libgcrypt
     ];
 
