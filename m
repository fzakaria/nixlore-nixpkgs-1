From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devilutionx: add libtiff and libwebp as dependencies
Date: Tue, 15 Apr 2025 00:45:26 +0000
Message-ID: <398730.patch.96937c03930a@nixpkgs.nixlore.dev>
In-Reply-To: <398730@nixpkgs.nixlore.dev>
References: <398730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398730/commits/96937c03930a2f35f5f9e4d75a1dc42b989ce188
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/devilutionx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index c53047136b49..c97b86fd2c5c 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -14,6 +14,8 @@
   flac,
   fmt,
   libpng,
+  libtiff,
+  libwebp,
   smpq,
 }:
 
@@ -98,6 +100,8 @@ stdenv.mkDerivation rec {
     bzip2
     fmt
     libpng
+    libtiff
+    libwebp
     libsodium
     SDL2_classic
     SDL2_image
