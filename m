From: "running-grass" <hi@grass.show>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anytype: 0.36.0 -> 0.36.1-alpha
Date: Tue, 28 Nov 2023 11:31:27 +0000
Message-ID: <270623.patch.377f148f94fb@nixpkgs.nixlore.dev>
In-Reply-To: <270623@nixpkgs.nixlore.dev>
References: <270623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270623/commits/377f148f94fbe46120cf169cf0799256e4227163
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/anytype/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
index 9e4e63ed31d7..3ef009758b47 100644
--- a/pkgs/applications/misc/anytype/default.nix
+++ b/pkgs/applications/misc/anytype/default.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "anytype";
-  version = "0.36.0";
+  version = "0.36.1-alpha";
   name = "Anytype-${version}";
   nameExecutable = pname;
   src = fetchurl {
     url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
     name = "Anytype-${version}.AppImage";
-    sha256 = "sha256-Efoqy/izULDgd2Dc3ktVZNj9/U0vCtENm0NLr5VKQpQ=";
+    sha256 = "sha256-6lUUCzLWq/pENBoVcjsQq5KreD1KyadTVbcibW6rl98=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
 in
