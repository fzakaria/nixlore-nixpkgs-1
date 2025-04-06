From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] syncterm: add missing libX11
Date: Sun, 06 Apr 2025 18:03:00 +0000
Message-ID: <396612.patch.12514f843ac5@nixpkgs.nixlore.dev>
In-Reply-To: <396612@nixpkgs.nixlore.dev>
References: <396612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396612/commits/12514f843ac5fe7bf3b0cc507b6ff9281b10ebec
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncterm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sy/syncterm/package.nix b/pkgs/by-name/sy/syncterm/package.nix
index 8a8e27fc7a28..42673516194a 100644
--- a/pkgs/by-name/sy/syncterm/package.nix
+++ b/pkgs/by-name/sy/syncterm/package.nix
@@ -8,6 +8,7 @@
   autoPatchelfHook,
   ncurses,
   SDL2,
+  libX11,
   alsa-lib,
 }:
 
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
     pkg-config
     SDL2
+    libX11
     perl
     unzip
   ]; # SDL2 for `sdl2-config`.
