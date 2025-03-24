From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cables: 0.5.9 -> 0.5.10
Date: Mon, 24 Mar 2025 20:46:31 +0000
Message-ID: <392856.patch.714592d9c4bf@nixpkgs.nixlore.dev>
In-Reply-To: <392856@nixpkgs.nixlore.dev>
References: <392856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392856/commits/714592d9c4bf573c2d437fbefa1f4eb2c31cf714
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cables/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
index 47c3deec6cc5..1bb6049bc849 100644
--- a/pkgs/by-name/ca/cables/package.nix
+++ b/pkgs/by-name/ca/cables/package.nix
@@ -7,12 +7,12 @@
 
 let
   pname = "cables";
-  version = "0.5.9";
+  version = "0.5.10";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/cables-gl/cables_electron/releases/download/v${version}/cables-${version}-linux-x64.AppImage";
-    sha256 = "sha256-WNWjD2z8u/dVAY21ver7hSmUgm9gTcN2kvOcwG1nX3I=";
+    sha256 = "sha256-FwjmqCIoo1RG+57Y1fnAAWRtOAj4ILQb0pJMESxkiwo=";
   };
 
   appimageContents = appimageTools.extract {
