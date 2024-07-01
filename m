From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darling-dmg: 1.0.4+git20200427 -> 1.0.4-unstable-2023-07-26
Date: Mon, 01 Jul 2024 20:02:31 +0000
Message-ID: <323877.patch.9080624466f5@nixpkgs.nixlore.dev>
In-Reply-To: <323877@nixpkgs.nixlore.dev>
References: <323877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323877/commits/9080624466f5dbdcde31d8d2738e937d95d2d87b
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/darling-dmg/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/darling-dmg/default.nix b/pkgs/tools/filesystems/darling-dmg/default.nix
index 916b2db3b64e..4fca75a45bc8 100644
--- a/pkgs/tools/filesystems/darling-dmg/default.nix
+++ b/pkgs/tools/filesystems/darling-dmg/default.nix
@@ -2,15 +2,15 @@
 , nixosTests
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "darling-dmg";
-  version = "1.0.4+git20200427";
+  version = "1.0.4-unstable-2023-07-26";
 
   src = fetchFromGitHub {
     owner = "darlinghq";
     repo = "darling-dmg";
-    rev = "71cc76c792db30328663272788c0b64aca27fdb0";
-    sha256 = "08iphkxlmjddrxpbm13gxyqwcrd0k65z3l1944n4pccb6qbyj8gv";
+    rev = "a36bf0c07b16675b446377890c5f6f74563f84dd";
+    hash = "sha256-QM75GuFHl2gRlRw1BmTexUE1d9YNnhG0qmTqmE9kMX4=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://www.darlinghq.org/";
-    description = "Darling lets you open macOS dmgs on Linux";
+    description = "FUSE module for .dmg files (containing an HFS+ filesystem)";
     mainProgram = "darling-dmg";
     platforms = platforms.unix;
     license = licenses.gpl3Only;
