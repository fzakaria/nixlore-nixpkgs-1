From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] etlegacy: add missing libX11
Date: Wed, 02 Apr 2025 14:20:14 +0000
Message-ID: <395499.patch.f67d37193ea6@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/f67d37193ea65ed980114b7ebb5543ea0b29e12b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index a9b1b93c2041..c5d7ef2b9235 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -15,6 +15,7 @@
   libogg,
   libpng,
   libtheora,
+  libX11,
   lua5_4,
   minizip,
   openal,
@@ -62,6 +63,7 @@ stdenv.mkDerivation {
     libogg
     libpng
     libtheora
+    libX11
     lua5_4
     minizip
     openal
