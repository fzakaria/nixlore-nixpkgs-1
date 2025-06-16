From: "Benson Chu" <dev@mail.pestctrl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Add libXrandr as build input
Date: Mon, 16 Jun 2025 01:25:43 +0000
Message-ID: <417111.patch.2bfd773e950c@nixpkgs.nixlore.dev>
In-Reply-To: <417111@nixpkgs.nixlore.dev>
References: <417111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417111/commits/2bfd773e950c60566e35096231986fc350d7205f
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
index e1fa8e7b7416..f77f80b0f8f4 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -34,6 +34,7 @@
   libXcursor,
   libXi,
   libXpm,
+  libXrandr,
   libgccjit,
   libjpeg,
   libotf,
@@ -346,6 +347,7 @@ mkDerivation (finalAttrs: {
       giflib
       libXaw
       libXpm
+      libXrandr
       libjpeg
       libpng
       librsvg
