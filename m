From: "purrpurr" <142632643+purrpurrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix grammar error
Date: Sat, 04 May 2024 16:02:42 +0000
Message-ID: <309061.patch.c7a82d15bf2d@nixpkgs.nixlore.dev>
In-Reply-To: <309061@nixpkgs.nixlore.dev>
References: <309061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309061/commits/c7a82d15bf2dbb8507225faaed891bb1a39e4b1e
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/applications/video/mpv/scripts/evafast.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/evafast.nix b/pkgs/applications/video/mpv/scripts/evafast.nix
index 7e1033469a16..d6178ec63c14 100644
--- a/pkgs/applications/video/mpv/scripts/evafast.nix
+++ b/pkgs/applications/video/mpv/scripts/evafast.nix
@@ -19,7 +19,7 @@ buildLua {
   passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
-    description = "Seeking and Hybrid fastforwarding like VHS";
+    description = "Seeking and hybrid fastforwarding like VHS";
     homepage = "https://github.com/po5/evafast";
     license = licenses.unfree; # no explicit licensing information available
     maintainers = with lib.maintainers; [ purrpurrn ];
