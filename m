From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2024-07-09 -> 0-unstable-2024-08-13
Date: Sat, 13 Jul 2024 17:55:48 +0000
Message-ID: <326875.patch.b0ad5d01a489@nixpkgs.nixlore.dev>
In-Reply-To: <326875@nixpkgs.nixlore.dev>
References: <326875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326875/commits/b0ad5d01a48920d6a92a657f0b408d8938035a1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 1ada6857ea90..9394e2708d89 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -77,13 +77,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2024-07-09";
+  version = "0-unstable-2024-08-13";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "55761cfc7a6aacdc483dadacbf3fadcd89108e27";
-    hash = "sha256-5L/d5R2qQ/GFrJcDPKdqhhMQwEg050CmmDh3BLmETRQ=";
+    rev = "85f2b8b15fe2081634c6f2c3f96b5d430e045bf0";
+    hash = "sha256-w2DziVBoCy1NpH4AoIFmKdjqufopqUeYjAwqkOhxHBc=";
     fetchSubmodules = true;
   };
 
