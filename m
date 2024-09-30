From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.visualizer: 0-unstable-2024-03-10 -> 0-unstable-2024-09-26
Date: Mon, 30 Sep 2024 10:15:17 +0000
Message-ID: <345478.patch.582e577d96c0@nixpkgs.nixlore.dev>
In-Reply-To: <345478@nixpkgs.nixlore.dev>
References: <345478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345478/commits/582e577d96c0a3359a509be2539cc31954fde3f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/visualizer.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/visualizer.nix b/pkgs/applications/video/mpv/scripts/visualizer.nix
index 0308e6477d79..cf80bb47f0af 100644
--- a/pkgs/applications/video/mpv/scripts/visualizer.nix
+++ b/pkgs/applications/video/mpv/scripts/visualizer.nix
@@ -6,13 +6,13 @@
 }:
 buildLua {
   pname = "visualizer";
-  version = "0-unstable-2024-03-10";
+  version = "0-unstable-2024-09-26";
 
   src = fetchFromGitHub {
     owner = "mfcc64";
     repo = "mpv-scripts";
-    rev = "b4246984ba6dc6820adef5c8bbf793af85c9ab8e";
-    sha256 = "ZNUzw4OW7z+yGTxim7CCWJdWmihDFOQAQk3bC5Ijcbs=";
+    rev = "bff344ee2aeaa0153c7e593dc262d68bcc3031c6";
+    sha256 = "kNf5b153fIbKja1ZUOV3w4taH5CWjAJhGUMywXF6dMg=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
