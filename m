From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.visualization-shadertoy: 20.3.0 -> 21.0.2
Date: Sun, 19 Jan 2025 02:11:25 +0000
Message-ID: <374942.patch.50928c6f0569@nixpkgs.nixlore.dev>
In-Reply-To: <374942@nixpkgs.nixlore.dev>
References: <374942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374942/commits/50928c6f0569e929de9a8375f275493114a991bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/visualization-shadertoy/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/visualization-shadertoy/default.nix b/pkgs/applications/video/kodi/addons/visualization-shadertoy/default.nix
index 399674ee40fa..77a871c967ad 100644
--- a/pkgs/applications/video/kodi/addons/visualization-shadertoy/default.nix
+++ b/pkgs/applications/video/kodi/addons/visualization-shadertoy/default.nix
@@ -12,13 +12,13 @@
 buildKodiBinaryAddon rec {
   pname = "visualization-shadertoy";
   namespace = "visualization.shadertoy";
-  version = "20.3.0";
+  version = "21.0.2";
 
   src = fetchFromGitHub {
     owner = "xbmc";
     repo = namespace;
     rev = "${version}-${rel}";
-    hash = "sha256-PaHbEcB4gCC8gUzc7T49msI8f0xa2iXqSaYW/eqD8yw=";
+    hash = "sha256-M70WQL4BqFI4LMFLBXlupuXxRkbTqA0OocYlCbY28VQ=";
   };
 
   extraBuildInputs = [
