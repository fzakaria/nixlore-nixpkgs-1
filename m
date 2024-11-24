From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] handbrake: nv-codec-headers -> nv-codec-headers-9
Date: Sun, 24 Nov 2024 15:23:46 +0000
Message-ID: <358737.patch.f9ffa87289e5@nixpkgs.nixlore.dev>
In-Reply-To: <358737@nixpkgs.nixlore.dev>
References: <358737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358737/commits/f9ffa87289e5d776e461c1ed8a7a21166218f036
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 264520341ece..5a8c31939a07 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -27,7 +27,7 @@
   writeText,
   # Processing, video codecs, containers
   ffmpeg_7-full,
-  nv-codec-headers,
+  nv-codec-headers-9,
   libogg,
   x264,
   x265,
@@ -294,7 +294,7 @@ let
       ]
       # NOTE: 2018-12-27: Handbrake supports nv-codec-headers for Linux only,
       # look at ./make/configure.py search "enable_nvenc"
-      ++ optional stdenv.hostPlatform.isLinux nv-codec-headers;
+      ++ optional stdenv.hostPlatform.isLinux nv-codec-headers-9;
 
     configureFlags =
       [
