From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gallery-dl: nixfmt
Date: Sat, 21 Dec 2024 21:28:21 +0000
Message-ID: <367218.patch.11aa80794405@nixpkgs.nixlore.dev>
In-Reply-To: <367218@nixpkgs.nixlore.dev>
References: <367218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367218/commits/11aa80794405e8443f93e184f13babc6b81d2277
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ga/gallery-dl/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index 4a0307b48a0a..ac029bee4a84 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   gitUpdater,
   yt-dlp,
-  python3Packages
+  python3Packages,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -51,6 +51,9 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/mikf/gallery-dl/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl2Only;
     mainProgram = "gallery-dl";
-    maintainers = [ lib.maintainers.dawidsowa lib.maintainers.lucasew ];
+    maintainers = [
+      lib.maintainers.dawidsowa
+      lib.maintainers.lucasew
+    ];
   };
 }
