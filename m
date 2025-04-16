From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder: remove unused libsoup dependency
Date: Wed, 16 Apr 2025 10:14:17 +0000
Message-ID: <399160.patch.be90b8c81095@nixpkgs.nixlore.dev>
In-Reply-To: <399160@nixpkgs.nixlore.dev>
References: <399160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399160/commits/be90b8c810950b851da07412a2df88b19768baf7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libsoup was completely removed from flatpak-builder in 25332bf53a8cc6113c818c147eb8d0a738dee4c0,
PR https://github.com/flatpak/flatpak-builder/pull/491
---
 pkgs/development/tools/flatpak-builder/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index 5c02e5e194e9..9f26830f9833 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -34,7 +34,6 @@
   gnutar,
   json-glib,
   libcap,
-  libsoup_2_4,
   libyaml,
   ostree,
   patch,
@@ -109,7 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     json-glib
     libcap
-    libsoup_2_4
     libxml2
     libyaml
     ostree
