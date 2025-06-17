From: "Benson Chu" <dev@mail.pestctrl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Add libXrandr as build input
Date: Tue, 17 Jun 2025 05:14:09 +0000
Message-ID: <417438.patch.be59a9c1575b@nixpkgs.nixlore.dev>
In-Reply-To: <417438@nixpkgs.nixlore.dev>
References: <417438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417438/commits/be59a9c1575bc765928f8f66f81ec0fabba41318
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an optional dependency for when Emacs is configured with
--with-x.

(cherry picked from commit a6edb0a9922c8f717513e7eda223ae0109520a1c)
---
 pkgs/applications/editors/emacs/make-emacs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 69f98acb6859..24cf3124b815 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -35,6 +35,7 @@
   libXft,
   libXi,
   libXpm,
+  libXrandr,
   libgccjit,
   libjpeg,
   libotf,
@@ -339,6 +340,7 @@ mkDerivation (finalAttrs: {
       giflib
       libXaw
       libXpm
+      libXrandr
       libjpeg
       libpng
       librsvg
