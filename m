From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsx2: 1.7.5919 -> 2.1.17
Date: Sat, 20 Jul 2024 01:33:12 +0000
Message-ID: <328562.patch.d684a1914333@nixpkgs.nixlore.dev>
In-Reply-To: <328562@nixpkgs.nixlore.dev>
References: <328562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328562/commits/d684a1914333693c2aebeea035e7149a01fb1b4f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no brakes on the PCSX2 2.x Hype Train!
---
 pkgs/by-name/pc/pcsx2/package.nix |  1 -
 pkgs/by-name/pc/pcsx2/sources.nix | 10 +++++-----
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index b94a34248830..2e0a3f7c64f5 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -6,7 +6,6 @@
   cubeb,
   curl,
   extra-cmake-modules,
-  fetchFromGitHub,
   ffmpeg,
   libXrandr,
   libaio,
diff --git a/pkgs/by-name/pc/pcsx2/sources.nix b/pkgs/by-name/pc/pcsx2/sources.nix
index 3ed1d8858f60..efc0264f7c09 100644
--- a/pkgs/by-name/pc/pcsx2/sources.nix
+++ b/pkgs/by-name/pc/pcsx2/sources.nix
@@ -10,12 +10,12 @@
   pcsx2 = let
     self = {
       pname = "pcsx2";
-      version = "1.7.5919";
+      version = "2.1.17";
       src = fetchFromGitHub {
         owner = "PCSX2";
         repo = "pcsx2";
         rev = "v${self.version}";
-        hash = "sha256-cDugEbbz40uLPW64bcDGxfo1Y3ahYnEVaalfMp/J95s=";
+        hash = "sha256-yVao/8ZAssM0llKMR66fMbzsRL3WCkFyUk6ZD/MEaSc=";
       };
     };
   in
@@ -25,12 +25,12 @@
   # them ourselves
   pcsx2_patches = {
     pname = "pcsx2_patches";
-    version = "0-unstable-2024-06-23";
+    version = "0-unstable-2024-07-14";
     src = fetchFromGitHub {
       owner = "PCSX2";
       repo = "pcsx2_patches";
-      rev = "9e71956797332471010e563a4b75a5934bef9d4e";
-      hash = "sha256-jpaRpvJox78zRGyrVIGYVoSEo/ICBlBfw3dTMz9QGuU=";
+      rev = "afb17c4d851c54f93d4249e1e1dc8c57e2d0e6c6";
+      hash = "sha256-OaZ5TMbxM4v4HhLa2ctM8xx//FQkHH3+dkxZX9/svjc=";
     };
   };
 
