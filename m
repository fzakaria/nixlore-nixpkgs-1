From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmplay-libvgm: 0.51.1-unstable-2024-01-03 -> 0.51.1-unstable-2025-04-05
Date: Mon, 14 Apr 2025 10:46:13 +0000
Message-ID: <398535.patch.1bb86af1bdce@nixpkgs.nixlore.dev>
In-Reply-To: <398535@nixpkgs.nixlore.dev>
References: <398535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398535/commits/1bb86af1bdce0e7eec95b54db7b73e4bb7e4bf9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 1a8dbf8c9de8..9e46d9ebe389 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.51.1-unstable-2024-01-03";
+  version = "0.51.1-unstable-2025-04-05";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "7db1c63c056d79a8f9f533aa7eb82b7fdf7d456c";
-    hash = "sha256-GjBwu8Y/lOI8SLO4SrAWcntQIwKe/hXuh9tKbOPHQiA=";
+    rev = "7aa3f749468e15ea6dcb94edce51315c19ee448e";
+    hash = "sha256-g+nG+OdZjeHaLADQts0PcKbs3dXoBvL9qLgds+ozyRw=";
   };
 
   nativeBuildInputs = [
