From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.visualization-spectrum: 20.2.0 -> 21.0.2
Date: Sun, 19 Jan 2025 02:17:20 +0000
Message-ID: <374943.patch.625bad9da2ec@nixpkgs.nixlore.dev>
In-Reply-To: <374943@nixpkgs.nixlore.dev>
References: <374943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374943/commits/625bad9da2ecd957fcf059114957363a8672f9d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/visualization-spectrum/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/visualization-spectrum/default.nix b/pkgs/applications/video/kodi/addons/visualization-spectrum/default.nix
index 19f9c2f0e6bd..6afbca9ca4a9 100644
--- a/pkgs/applications/video/kodi/addons/visualization-spectrum/default.nix
+++ b/pkgs/applications/video/kodi/addons/visualization-spectrum/default.nix
@@ -11,13 +11,13 @@
 buildKodiBinaryAddon rec {
   pname = "visualization-spectrum";
   namespace = "visualization.spectrum";
-  version = "20.2.0";
+  version = "21.0.2";
 
   src = fetchFromGitHub {
     owner = "xbmc";
     repo = namespace;
     rev = "${version}-${rel}";
-    hash = "sha256-rl6eydHv0g646H7478UQboVp/OrKExQYJOiaVDeDRhE=";
+    hash = "sha256-8yGmZeLJ8AdT17yqYVxYbmkZ6DqhlCyblbTUzf8MhE4=";
   };
 
   extraBuildInputs = [
