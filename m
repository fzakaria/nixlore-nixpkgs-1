From: "Iliyan Kostov" <59366790+IliyanKostov9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added ffmpeg to viber package.nix
Date: Sun, 29 Dec 2024 10:33:14 +0000
Message-ID: <369067.patch.f8d8d290d6d9@nixpkgs.nixlore.dev>
In-Reply-To: <369067@nixpkgs.nixlore.dev>
References: <369067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369067/commits/f8d8d290d6d9237e12d47c8f01316c3e7d17b349
X-GitHub-Login: IliyanKostov9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viber/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index dc12285fcf3a..410949a38d02 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -38,6 +38,7 @@
   xorg,
   zlib,
   zstd,
+  ffmpeg
   ...
 }:
 
@@ -94,6 +95,7 @@ stdenv.mkDerivation {
     wayland
     zlib
     zstd
+    ffmpeg
 
     xorg.libICE
     xorg.libSM
