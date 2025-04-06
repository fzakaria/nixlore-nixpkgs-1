From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] neverball: add missing libX11
Date: Sun, 06 Apr 2025 18:02:56 +0000
Message-ID: <396612.patch.e9d153d17513@nixpkgs.nixlore.dev>
In-Reply-To: <396612@nixpkgs.nixlore.dev>
References: <396612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396612/commits/e9d153d17513f01d0ee172bc05a6fa80956f4587
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neverball/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
index 167023a22f6a..d56ee11a81e7 100644
--- a/pkgs/by-name/ne/neverball/package.nix
+++ b/pkgs/by-name/ne/neverball/package.nix
@@ -7,6 +7,7 @@
   libGL,
   libpng,
   libjpeg,
+  libX11,
   SDL2_ttf,
   libvorbis,
   gettext,
@@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
     libjpeg
     SDL2_ttf
     libvorbis
+    libX11
     gettext
     physfs
   ];
