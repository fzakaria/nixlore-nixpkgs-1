From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdhomerun-config-gui: 20221205 -> 20250506
Date: Tue, 27 May 2025 18:51:57 +0000
Message-ID: <411498.patch.a179d6afd6de@nixpkgs.nixlore.dev>
In-Reply-To: <411498@nixpkgs.nixlore.dev>
References: <411498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411498/commits/a179d6afd6deba5c52890bf79a659b82f0e00f8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdhomerun-config-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdhomerun-config-gui/package.nix b/pkgs/by-name/hd/hdhomerun-config-gui/package.nix
index 4256102988f9..b68d0861c518 100644
--- a/pkgs/by-name/hd/hdhomerun-config-gui/package.nix
+++ b/pkgs/by-name/hd/hdhomerun-config-gui/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "hdhomerun-config-gui";
-  version = "20221205";
+  version = "20250506";
 
   src = fetchurl {
     url = "https://download.silicondust.com/hdhomerun/hdhomerun_config_gui_${version}.tgz";
-    sha256 = "sha256-vzrSk742Ca2I8Uk0uGo44SxpEoVY1QBn62Ahwz8E7p8=";
+    sha256 = "sha256-bmAdPR5r2mKCncQSSHZ6GYtAk3scHpatnmXGy+a/654=";
   };
 
   nativeBuildInputs = [ pkg-config ];
