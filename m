From: "yamamech" <30635996+yamamech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Updated flight-core from 2.14.8 to 2.14.9
Date: Sat, 09 Dec 2023 22:49:43 +0000
Message-ID: <273214.patch.f7175e1190c3@nixpkgs.nixlore.dev>
In-Reply-To: <273214@nixpkgs.nixlore.dev>
References: <273214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273214/commits/f7175e1190c3c021d802be6a92a0a1d21fc5bcfb
X-GitHub-Login: mitsuruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/flight-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/flight-core/default.nix b/pkgs/games/flight-core/default.nix
index 4583032539dc..8bad9bc2ca46 100644
--- a/pkgs/games/flight-core/default.nix
+++ b/pkgs/games/flight-core/default.nix
@@ -1,11 +1,11 @@
 { lib, fetchurl, appimageTools }:
 let
   pname = "flight-core";
-  version = "2.14.8";
+  version = "2.14.9";
   name = "${pname}_${version}";
   src = fetchurl {
     url = "https://github.com/R2NorthstarTools/FlightCore/releases/download/v${version}/${name}_amd64.AppImage";
-    hash = "sha256-8POfWOCisd6aURwup8uSFXZV6etV5eTMx0Iw748LQ4c=";
+    hash = "sha256-DoVvX8ayxUeDq9GpFXccVDEuq7DvblvPPyhLCzDqz1M=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
 in
