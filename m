From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitwig-studio: 5.2.5 -> 5.2.7 Changelog: https://downloads-secure.bitwig.com/5.2.7/Release-Notes-5.2.7.html?__token__=st=1732973809.0~exp=1732974409.0~hmac=0256e8f6143ed411382e783463be5f57f64b45d6335e06e1043e27d9ce9ce40c&source_url=/dl/Bitwig%20Studio/5.2.7/release_notes/
Date: Sat, 30 Nov 2024 13:49:21 +0000
Message-ID: <360429.patch.026b6115d9b3@nixpkgs.nixlore.dev>
In-Reply-To: <360429@nixpkgs.nixlore.dev>
References: <360429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360429/commits/026b6115d9b3f31f09790b8c6c79ed21e27e2b78
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 5e189db20f0c..6853b44e8e51 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -29,12 +29,12 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwig-studio";
-  version = "5.2.5";
+  version = "5.2.7";
 
   src = fetchurl {
     name = "bitwig-studio-${version}.deb";
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
-    hash = "sha256-x6Uw6o+a3nArMm1Ev5ytGtLDGQ3r872WqlC022zT8Hk=";
+    hash = "sha256-Tyi7qYhTQ5i6fRHhrmz4yHXSdicd4P4iuF9FRKRhkMI=";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper wrapGAppsHook3 ];
