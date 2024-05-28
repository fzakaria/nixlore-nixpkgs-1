From: "jdev082" <jdev082@jdev.eu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] catalyst: init at 3.8.4
Date: Tue, 28 May 2024 23:42:36 +0000
Message-ID: <315462.patch.4ccf2314dba2@nixpkgs.nixlore.dev>
In-Reply-To: <315462@nixpkgs.nixlore.dev>
References: <315462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315462/commits/4ccf2314dba2b13c6e332fad603f5eae0142d077
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jdev082 <jdev082@jdev.eu.org>
---
 pkgs/by-name/ca/catalyst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index ab4b15b00aed..738d4bf0760f 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "catalyst";
-  version = "3.8.2";
+  version = "3.8.4";
 
   src = fetchurl {
     url = "https://github.com/CatalystDevOrg/Catalyst/releases/download/v${version}/catalyst-${version}.AppImage";
-    hash = "sha256-HHc8oGfYnCDw3HfHBQbl2ibF+/jPoIF8qIRMDoZQV5s=";
+    hash = "sha256-L+ts4mkcz0+XPJDGBhTJmYEKMFAtq4haOBvfEovNcmQ=";
     name = "${pname}-${version}.AppImage";
   };
 
