From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] openjk: add missing libX11
Date: Wed, 02 Apr 2025 14:20:23 +0000
Message-ID: <395499.patch.dcdaa5327fb0@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/dcdaa5327fb05149961a9c773b7a041cd6c01872
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
index beff76cf9dd5..9a7c87f889a2 100644
--- a/pkgs/by-name/op/openjk/package.nix
+++ b/pkgs/by-name/op/openjk/package.nix
@@ -9,6 +9,7 @@
   zlib,
   libpng,
   libGL,
+  libX11,
   SDL2,
   unstableGitUpdater,
 }:
@@ -64,6 +65,7 @@ stdenv.mkDerivation {
     zlib
     libpng
     libGL
+    libX11
     SDL2
   ];
 
