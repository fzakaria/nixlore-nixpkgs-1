From: "Leonardo Cecchi" <leonardo.cecchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leo-editor: use pyqt6
Date: Fri, 16 Aug 2024 07:47:24 +0000
Message-ID: <335052.patch.e9709b1bb1ee@nixpkgs.nixlore.dev>
In-Reply-To: <335052@nixpkgs.nixlore.dev>
References: <335052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335052/commits/e9709b1bb1eeae14ed8ccb571234334074ece9cc
X-GitHub-Login: leonardoce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonardo Cecchi <leonardo.cecchi@gmail.com>
---
 pkgs/applications/editors/leo-editor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
index 1aa995d88051..de4cd6e26dfe 100644
--- a/pkgs/applications/editors/leo-editor/default.nix
+++ b/pkgs/applications/editors/leo-editor/default.nix
@@ -14,7 +14,7 @@ mkDerivation rec {
   dontBuild = true;
 
   nativeBuildInputs = [ wrapQtAppsHook makeWrapper python3 ];
-  propagatedBuildInputs = with python3.pkgs; [ pyqt5 docutils ];
+  propagatedBuildInputs = with python3.pkgs; [ pyqt6 docutils ];
 
   desktopItem = makeDesktopItem {
     name = "leo-editor";
