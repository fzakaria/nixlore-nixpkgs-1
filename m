From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-screen-recorder-gtk: 5.1.2 -> 5.1.6
Date: Sun, 16 Feb 2025 17:24:59 +0000
Message-ID: <382624.patch.5ff8eaba3642@nixpkgs.nixlore.dev>
In-Reply-To: <382624@nixpkgs.nixlore.dev>
References: <382624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382624/commits/5ff8eaba36426632d05e4418dd3d3b825c0c89e6
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
index d41989beba60..fe4b4a391135 100644
--- a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-gtk";
-  version = "5.1.2";
+  version = "5.1.6";
 
   src = fetchurl {
     url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
-    hash = "sha256-bEcbri6+6/tQJmwWjrubVrEfD3rs4HSIa1etG8fiBBI=";
+    hash = "sha256-op5cDILQglVAW/oajc0rdrMC02JZZ8bdER1B1qWPkSk=";
   };
 
   sourceRoot = ".";
