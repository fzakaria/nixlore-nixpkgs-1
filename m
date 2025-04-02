From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] libresprite: add missing libX11
Date: Wed, 02 Apr 2025 14:20:09 +0000
Message-ID: <395499.patch.aca036f83e49@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/aca036f83e498e02932ec1cc407bfe3e7782de99
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/libresprite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/libresprite/default.nix b/pkgs/applications/editors/libresprite/default.nix
index d65389d917e2..14efdb52adcc 100644
--- a/pkgs/applications/editors/libresprite/default.nix
+++ b/pkgs/applications/editors/libresprite/default.nix
@@ -15,6 +15,7 @@
   libpng,
   libwebp,
   libarchive,
+  libX11,
   pixman,
   tinyxml-2,
   zlib,
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       libpng
       libwebp
       libarchive
+      libX11
       pixman
       tinyxml-2
       zlib
