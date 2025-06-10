From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwmenu: fix remove obsolete dependencies
Date: Tue, 10 Jun 2025 16:12:42 +0000
Message-ID: <415620.patch.8817b0bc381d@nixpkgs.nixlore.dev>
In-Reply-To: <415620@nixpkgs.nixlore.dev>
References: <415620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415620/commits/8817b0bc381d11aa20679c5a4eb3dce18d05dbad
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwmenu/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/iw/iwmenu/package.nix b/pkgs/by-name/iw/iwmenu/package.nix
index e42d3c12c42a..3af0857cf1c1 100644
--- a/pkgs/by-name/iw/iwmenu/package.nix
+++ b/pkgs/by-name/iw/iwmenu/package.nix
@@ -1,8 +1,6 @@
 {
-  dbus,
   fetchFromGitHub,
   lib,
-  iwd,
   rustPlatform,
 }:
 
@@ -19,11 +17,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-NjA8n11pOytXsotEQurYxDHPhwXG5vpdlyscmVUIzfA=";
 
-  buildInputs = [
-    dbus
-    iwd
-  ];
-
   meta = {
     homepage = "https://github.com/e-tho/iwmenu";
     description = "Launcher-driven Wi-Fi manager for Linux";
