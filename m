From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] rsgain: remove CMAKE_BUILD_TYPE from cmakeFlags
Date: Fri, 23 Aug 2024 20:04:44 +0000
Message-ID: <336854.patch.71402a672f19@nixpkgs.nixlore.dev>
In-Reply-To: <336854@nixpkgs.nixlore.dev>
References: <336854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336854/commits/71402a672f19385ad9cb2eb22c6a5834a9ca770a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsgain/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/rs/rsgain/package.nix b/pkgs/by-name/rs/rsgain/package.nix
index 2a8fa32ec554..16ba4252dd71 100644
--- a/pkgs/by-name/rs/rsgain/package.nix
+++ b/pkgs/by-name/rs/rsgain/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation rec {
       sha256 = "sha256-kTvIMsRI99U2ovkN5pC4OUS/bJWpRYSuRcvObvQRnbQ=";
     };
 
-    cmakeFlags = ["-DCMAKE_BUILD_TYPE='Release'"];
-
     nativeBuildInputs = [pkg-config cmake];
     buildInputs = [libebur128 taglib ffmpeg inih fmt zlib];
 
