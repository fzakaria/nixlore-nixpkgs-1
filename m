From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpegthumbnailer: unstable-2022-02-18 -> unstable-2024-01-04
Date: Sun, 12 May 2024 21:14:53 +0000
Message-ID: <311175.patch.f6f7014ce43a@nixpkgs.nixlore.dev>
In-Reply-To: <311175@nixpkgs.nixlore.dev>
References: <311175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311175/commits/f6f7014ce43ae087c01e4dc9316c3f22d485347c
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ffmpegthumbnailer/default.nix          | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/ffmpegthumbnailer/default.nix b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
index 8a4d155057c8..c1c9fe960e7d 100644
--- a/pkgs/development/libraries/ffmpegthumbnailer/default.nix
+++ b/pkgs/development/libraries/ffmpegthumbnailer/default.nix
@@ -1,23 +1,23 @@
 {
-  fetchFromGitHub,
   lib,
   stdenv,
-  ffmpeg-headless,
+  fetchFromGitHub,
   cmake,
-  libpng,
   pkg-config,
+  ffmpeg-headless,
+  libpng,
   libjpeg,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ffmpegthumbnailer";
-  version = "unstable-2022-02-18";
+  version = "unstable-2024-01-04";
 
   src = fetchFromGitHub {
     owner = "dirkvdb";
     repo = "ffmpegthumbnailer";
-    rev = "3db9fe895b2fa656bb40ddb7a62e27604a688171";
-    sha256 = "0606pbg391l4s8mpyyalm9zrcnm75fwqdlrxy2gif9n21i2fm3rc";
+    rev = "1b5a77983240bcf00a4ef7702c07bcd8f4e5f97c";
+    hash = "sha256-7SPRQMPgdvP7J3HCf7F1eXxZjUH5vCYZ9UOwTUFMLp0=";
   };
 
   nativeBuildInputs = [
