From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fityk: unpin swig3
Date: Tue, 27 Aug 2024 04:35:35 +0000
Message-ID: <337626.patch.d7f277bf85de@nixpkgs.nixlore.dev>
In-Reply-To: <337626@nixpkgs.nixlore.dev>
References: <337626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337626/commits/d7f277bf85dedc5057b9ad7d6df87f1f7d73e8cf
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/fityk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/fityk/default.nix b/pkgs/applications/science/misc/fityk/default.nix
index 5ec7973065d2..ed906e7d4c3d 100644
--- a/pkgs/applications/science/misc/fityk/default.nix
+++ b/pkgs/applications/science/misc/fityk/default.nix
@@ -10,7 +10,7 @@
 , xylib
 , readline
 , gnuplot
-, swig3
+, swig
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     xylib
     readline
     gnuplot
-    swig3
+    swig
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
