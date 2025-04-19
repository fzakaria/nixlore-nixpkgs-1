From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.visualizer: 0-unstable-2024-09-26 -> 0-unstable-2025-04-12
Date: Sat, 19 Apr 2025 07:28:40 +0000
Message-ID: <399989.patch.fc074e9d600e@nixpkgs.nixlore.dev>
In-Reply-To: <399989@nixpkgs.nixlore.dev>
References: <399989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399989/commits/fc074e9d600e4d05c4595e572798dea9f136d3ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/visualizer.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/visualizer.nix b/pkgs/applications/video/mpv/scripts/visualizer.nix
index cf80bb47f0af..c26e3f63766c 100644
--- a/pkgs/applications/video/mpv/scripts/visualizer.nix
+++ b/pkgs/applications/video/mpv/scripts/visualizer.nix
@@ -6,13 +6,13 @@
 }:
 buildLua {
   pname = "visualizer";
-  version = "0-unstable-2024-09-26";
+  version = "0-unstable-2025-04-12";
 
   src = fetchFromGitHub {
     owner = "mfcc64";
     repo = "mpv-scripts";
-    rev = "bff344ee2aeaa0153c7e593dc262d68bcc3031c6";
-    sha256 = "kNf5b153fIbKja1ZUOV3w4taH5CWjAJhGUMywXF6dMg=";
+    rev = "bf6776f5c3dae8d83ba29b820496af89dc436613";
+    sha256 = "9ApUBXjH4TKPP4P/fUXSNYbJu2AH6HBYt+1K+sHB7yE=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
