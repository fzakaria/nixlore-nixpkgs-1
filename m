From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redeclipse: add missing libGL dependency
Date: Tue, 22 Apr 2025 18:54:15 +0000
Message-ID: <400907.patch.ebf939da4f6b@nixpkgs.nixlore.dev>
In-Reply-To: <400907@nixpkgs.nixlore.dev>
References: <400907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400907/commits/ebf939da4f6b388a17f1bfd292cee2d3e9f22490
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redeclipse/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/redeclipse/package.nix b/pkgs/by-name/re/redeclipse/package.nix
index 1bb741380b45..797c5a659ee7 100644
--- a/pkgs/by-name/re/redeclipse/package.nix
+++ b/pkgs/by-name/re/redeclipse/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   freetype,
   zlib,
+  libGL,
   libX11,
   SDL2,
   SDL2_image,
@@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
+    libGL
     libX11
     freetype
     zlib
