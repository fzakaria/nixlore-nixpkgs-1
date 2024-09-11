From: "Frank Lanitz" <frank@frank.uvena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] homebank: format
Date: Wed, 11 Sep 2024 19:18:33 +0000
Message-ID: <341236.patch.9a43175f8aaa@nixpkgs.nixlore.dev>
In-Reply-To: <341236@nixpkgs.nixlore.dev>
References: <341236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341236/commits/9a43175f8aaaa09bc8774138c4e99710dd991c9b
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebank/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
index ffc14ea79630..ff5a4f5e86fb 100644
--- a/pkgs/by-name/ho/homebank/package.nix
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -5,12 +5,13 @@ stdenv.mkDerivation rec {
   pname = "homebank";
   version = "5.8.3";
   src = fetchurl {
-    url = "https://www.gethomebank.org/public/sources/homebank-${version}.tar.gz";
+    url =
+      "https://www.gethomebank.org/public/sources/homebank-${version}.tar.gz";
     hash = "sha256-5Ag9UjAdxT5R6cYV6VT7ktaVHqd0kzQoLCpfS5q5xMI=";
   };
 
   nativeBuildInputs = [ pkg-config wrapGAppsHook3 intltool ];
-  buildInputs = [ gtk3 libofx libsoup_3 adwaita-icon-theme];
+  buildInputs = [ gtk3 libofx libsoup_3 adwaita-icon-theme ];
 
   meta = with lib; {
     description = "Free, easy, personal accounting for everyone";
