From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] tangerine: add missing libX11
Date: Wed, 02 Apr 2025 14:20:28 +0000
Message-ID: <395499.patch.ea7080ff841f@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/ea7080ff841ff6e040b4b13140264536f91b734c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangerine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/tangerine/package.nix b/pkgs/by-name/ta/tangerine/package.nix
index 933114e62d7d..8616fd77907b 100644
--- a/pkgs/by-name/ta/tangerine/package.nix
+++ b/pkgs/by-name/ta/tangerine/package.nix
@@ -6,6 +6,7 @@
   cmake,
   ncurses,
   SDL2,
+  libX11,
 }:
 
 stdenv.mkDerivation {
@@ -31,6 +32,7 @@ stdenv.mkDerivation {
   buildInputs = [
     ncurses
     SDL2
+    libX11
   ];
 
   meta = with lib; {
