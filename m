From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] furnace: unpin fmt
Date: Sun, 20 Oct 2024 17:06:22 +0000
Message-ID: <350058.patch.eb4dfb90a602@nixpkgs.nixlore.dev>
In-Reply-To: <350058@nixpkgs.nixlore.dev>
References: <350058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350058/commits/eb4dfb90a602c5d353a0123f4d1c4c1705c59be0
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/furnace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/furnace/package.nix b/pkgs/by-name/fu/furnace/package.nix
index 47917784aa79..8b9428c6b239 100644
--- a/pkgs/by-name/fu/furnace/package.nix
+++ b/pkgs/by-name/fu/furnace/package.nix
@@ -7,7 +7,7 @@
 , pkg-config
 , makeWrapper
 , fftw
-, fmt_8
+, fmt
 , freetype
 , libsndfile
 , libX11
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fftw
-    fmt_8
+    fmt
     freetype
     libsndfile
     rtmidi
