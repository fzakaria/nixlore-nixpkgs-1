From: "Leonardo Cecchi" <leonardo.cecchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leo-editor: use pyqt6
Date: Thu, 22 Aug 2024 01:52:59 +0000
Message-ID: <336442.patch.d79014a6360b@nixpkgs.nixlore.dev>
In-Reply-To: <336442@nixpkgs.nixlore.dev>
References: <336442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336442/commits/d79014a6360b4daccd7ff0e5ce448a5017004ac1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonardo Cecchi <leonardo.cecchi@gmail.com>
(cherry picked from commit e9709b1bb1eeae14ed8ccb571234334074ece9cc)
---
 pkgs/applications/editors/leo-editor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
index 2f0bfcaef731..ed35994f874e 100644
--- a/pkgs/applications/editors/leo-editor/default.nix
+++ b/pkgs/applications/editors/leo-editor/default.nix
@@ -14,7 +14,7 @@ mkDerivation rec {
   dontBuild = true;
 
   nativeBuildInputs = [ wrapQtAppsHook makeWrapper python3 ];
-  propagatedBuildInputs = with python3.pkgs; [ pyqt5 docutils ];
+  propagatedBuildInputs = with python3.pkgs; [ pyqt6 docutils ];
 
   desktopItem = makeDesktopItem {
     name = "leo-editor";
