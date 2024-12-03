From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hsqldb: 2.7.3 -> 2.7.4
Date: Tue, 03 Dec 2024 02:17:31 +0000
Message-ID: <361296.patch.2f73a2225a8b@nixpkgs.nixlore.dev>
In-Reply-To: <361296@nixpkgs.nixlore.dev>
References: <361296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361296/commits/2f73a2225a8b3d17ed2ee9b5ffe6a7670424fdf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hs/hsqldb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hs/hsqldb/package.nix b/pkgs/by-name/hs/hsqldb/package.nix
index b4aaed007895..3cf749b68c73 100644
--- a/pkgs/by-name/hs/hsqldb/package.nix
+++ b/pkgs/by-name/hs/hsqldb/package.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "hsqldb";
-  version = "2.7.3";
+  version = "2.7.4";
   underscoreMajMin = lib.replaceStrings ["."] ["_"] (lib.versions.majorMinor version);
 
   src = fetchurl {
     url = "mirror://sourceforge/project/hsqldb/hsqldb/hsqldb_${underscoreMajMin}/hsqldb-${version}.zip";
-    sha256 = "sha256-0+3uhZ9/xYI34QiGSnFzPv9WE9ktxlUI36M1vAxbHpQ=";
+    sha256 = "sha256-k4ih0VHD+RV1+kyrx/kiWUqm7P0gEpV66FPoKjpQCNU=";
   };
 
   nativeBuildInputs = [ unzip makeWrapper ];
