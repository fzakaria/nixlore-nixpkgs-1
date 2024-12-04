From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: 14.0.2 -> 15.0.0
Date: Wed, 04 Dec 2024 05:16:27 +0000
Message-ID: <361650.patch.b9d879b2b99e@nixpkgs.nixlore.dev>
In-Reply-To: <361650@nixpkgs.nixlore.dev>
References: <361650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361650/commits/b9d879b2b99e21b2c1f5f18ef961d58545bba561
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 9956e931b064..de759bc0c87f 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -30,11 +30,11 @@
 
 stdenv.mkDerivation rec {
   pname = "qtcreator";
-  version = "14.0.2";
+  version = "15.0.0";
 
   src = fetchurl {
     url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    hash = "sha256-stL4eLtpKKjm4w2HYAvdk89ATCYZoVHGS9zcjNB4OJI=";
+    hash = "sha256-I7HGtHjKdgmX7N3Uxyjw2igLBpYAipvd2aEGjxbUj3I=";
   };
 
   nativeBuildInputs = [
