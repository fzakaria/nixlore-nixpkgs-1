From: "Biepa" <25102748+Biepa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anytype: 0.35.25 -> 0.35.27
Date: Sat, 23 Dec 2023 12:50:06 +0000
Message-ID: <276293.patch.e5e758f9e981@nixpkgs.nixlore.dev>
In-Reply-To: <276293@nixpkgs.nixlore.dev>
References: <276293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276293/commits/e5e758f9e981c4b22c7f2be726e25e9f74a5a1a8
X-GitHub-Login: Biepa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/anytype/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
index 71af8bc4c432..47cd388d2eb6 100644
--- a/pkgs/applications/misc/anytype/default.nix
+++ b/pkgs/applications/misc/anytype/default.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "anytype";
-  version = "0.35.25-beta";
+  version = "0.35.27-beta";
   name = "Anytype-${version}";
   nameExecutable = pname;
   src = fetchurl {
     url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
     name = "Anytype-${version}.AppImage";
-    sha256 = "sha256-55VT4t/SNl13Gdh7LG4SqLN9uo0cYDu0LnPFIuZ7Sm0=";
+    sha256 = "sha256-RSE+r8eELHT4NAl5mO2GQl/U5HNtzTKC+sKXHo2eHv0=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
 in
