From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: remove unused libsoup_2_4 dependency
Date: Wed, 16 Apr 2025 07:01:52 +0000
Message-ID: <399086.patch.3dc2ac8b8399@nixpkgs.nixlore.dev>
In-Reply-To: <399086@nixpkgs.nixlore.dev>
References: <399086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399086/commits/3dc2ac8b8399302d56958447ea4f20e1e1f0072e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libsoup dependency was removed upstream in https://github.com/darktable-org/darktable/pull/13651 cf2aa5902ce70ab3576c6f37c7cbbb2d5d1a170d

libxml2 is still required and was previously propagated by libsoup_2_4.
---
 pkgs/by-name/da/darktable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 2ab187fa7fe2..50d70c005daf 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -47,11 +47,11 @@
   libpng,
   librsvg,
   libsecret,
-  libsoup_2_4,
   libsysprof-capture,
   libthai,
   libtiff,
   libwebp,
+  libxml2,
   libxslt,
   lua,
   util-linux,
@@ -133,11 +133,11 @@ stdenv.mkDerivation rec {
       libpng
       librsvg
       libsecret
-      libsoup_2_4
       libsysprof-capture
       libthai
       libtiff
       libwebp
+      libxml2
       libxslt
       lua
       openexr_3
