From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xygrib: unpin proj_7
Date: Mon, 13 Jan 2025 05:34:45 +0000
Message-ID: <373368.patch.959f7e99543a@nixpkgs.nixlore.dev>
In-Reply-To: <373368@nixpkgs.nixlore.dev>
References: <373368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373368/commits/959f7e99543a6577ec7e849319343f154284989a
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current unstable version of xygrib builds fine on proj

`https://github.com/opengribs/XyGrib/pull/289`
---
 pkgs/applications/misc/xygrib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xygrib/default.nix b/pkgs/applications/misc/xygrib/default.nix
index 72a5f47d9053..a1cfab39320c 100644
--- a/pkgs/applications/misc/xygrib/default.nix
+++ b/pkgs/applications/misc/xygrib/default.nix
@@ -8,7 +8,7 @@
   qtbase,
   qttools,
   libnova,
-  proj_7,
+  proj,
   libpng,
   openjpeg,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     bzip2
     qtbase
     libnova
-    proj_7
+    proj
     openjpeg
     libpng
   ];
