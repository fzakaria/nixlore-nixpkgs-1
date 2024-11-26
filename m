From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-screen-recorder-gtk: 4.2.3 -> 4.3.3
Date: Tue, 26 Nov 2024 03:07:29 +0000
Message-ID: <359178.patch.e22964d744dd@nixpkgs.nixlore.dev>
In-Reply-To: <359178@nixpkgs.nixlore.dev>
References: <359178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359178/commits/e22964d744dd45e6047ade894d78098fefa2d46d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
index 92863147becf..12f331c0c0fa 100644
--- a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-gtk";
-  version = "4.2.3";
+  version = "4.3.3";
 
   src = fetchurl {
     url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
-    hash = "sha256-pMUjglgRM51hjPbt6VP0aqM0oo7IiyPXTY/kLwwdR/k=";
+    hash = "sha256-44VUEWM6m1Dk/BRRVZrWPPPLccMjP67X0GZzo1cTDZQ=";
   };
 
   sourceRoot = ".";
