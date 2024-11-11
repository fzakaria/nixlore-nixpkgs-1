From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sfwbar: 1.0_beta15 -> 1.0_beta16
Date: Mon, 11 Nov 2024 14:28:17 +0000
Message-ID: <355214.patch.4b218086be8e@nixpkgs.nixlore.dev>
In-Reply-To: <355214@nixpkgs.nixlore.dev>
References: <355214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355214/commits/4b218086be8ebc35f7f6a390cb8d65bfc1803bec
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfwbar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sf/sfwbar/package.nix b/pkgs/by-name/sf/sfwbar/package.nix
index 94f55c9dbd24..f862473a27ec 100644
--- a/pkgs/by-name/sf/sfwbar/package.nix
+++ b/pkgs/by-name/sf/sfwbar/package.nix
@@ -17,7 +17,7 @@
   wayland-scanner,
 }:
 let
-  version = "1.0_beta15";
+  version = "1.0_beta16";
 in
 stdenv.mkDerivation {
   pname = "sfwbar";
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
     owner = "LBCrion";
     repo = "sfwbar";
     rev = "v${version}";
-    hash = "sha256-nNtnHOM/ArbYx5ZGlnxgMB33YaGAOigxgW4SAywg66Q=";
+    hash = "sha256-jMEbw3Xla2cod/oKFQ4bD3sTHi7DZ0deG0H0Yt0Y7ck=";
   };
 
   buildInputs = [
