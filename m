From: "Coder of Salvation / Leon van Kammen" <leonvankammen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated pkgs/applications/audio/sunvox/default.nix
Date: Fri, 05 Jan 2024 09:46:34 +0000
Message-ID: <278906.patch.c15ef8441066@nixpkgs.nixlore.dev>
In-Reply-To: <278906@nixpkgs.nixlore.dev>
References: <278906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278906/commits/c15ef844106663b868fc4872fb78891ec66ba5b5
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated version + zip URL
(sunvox author had bumped the version and deleted the old URL)
---
 pkgs/applications/audio/sunvox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
index 69620f1d0b47..8da8f36b6886 100644
--- a/pkgs/applications/audio/sunvox/default.nix
+++ b/pkgs/applications/audio/sunvox/default.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "SunVox";
-  version = "2.1c";
+  version = "2.1.1c";
 
   src = fetchurl {
     url = "https://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";
-    sha256 = "sha256-yPVcbtlAVbO9uMsFlfZ51T408hA1VPJAI+R+Jdjcyjw=";
+    sha256 = "1k49l9d5rg0ypja73vw4dw7ab93mmp6zaxxsm3f9dvwpzpym1w1d";
   };
 
   nativeBuildInputs = [ unzip ];
