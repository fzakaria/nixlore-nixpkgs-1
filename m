From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kismet: 2022-08 -> 2023-07
Date: Sat, 21 Oct 2023 04:07:56 +0000
Message-ID: <262454.patch.30e4f23f8dae@nixpkgs.nixlore.dev>
In-Reply-To: <262454@nixpkgs.nixlore.dev>
References: <262454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262454/commits/30e4f23f8daec8cb2e71a31b55c883653756a5be
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffers/kismet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/kismet/default.nix b/pkgs/applications/networking/sniffers/kismet/default.nix
index b0feaf38ecc4..012c2f3dadfa 100644
--- a/pkgs/applications/networking/sniffers/kismet/default.nix
+++ b/pkgs/applications/networking/sniffers/kismet/default.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation rec {
   pname = "kismet";
-  version = "2022-08-R1";
+  version = "2023-07-R1";
 
   src = fetchurl {
     url = "https://www.kismetwireless.net/code/${pname}-${version}.tar.xz";
-    hash = "sha256-IUnM6sVSZQhlP00C3PemlOPaPcAAojcqHuS/mYgnl4E=";
+    hash = "sha256-8IVI4mymX6HlZ7Heu+ocpNDnIGvduWpPY5yQFxhz6Pc=";
   };
 
   postPatch = ''
