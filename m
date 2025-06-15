From: "Benson Chu" <dev@mail.pestctrl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Add libXrandr as build input
Date: Sun, 15 Jun 2025 15:32:56 +0000
Message-ID: <417001.patch.42626534f1a5@nixpkgs.nixlore.dev>
In-Reply-To: <417001@nixpkgs.nixlore.dev>
References: <417001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417001/commits/42626534f1a53943155e7eb2fd9a70affc0a6cc9
X-GitHub-Login: pestctrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an optional dependency for when Emacs is configured with
--with-x.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 1a1211d6bf84..abb61a2a228c 100644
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
