From: "Felix Kimmel" <91203390+TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vscode-extensions.hirse.vscode-ungit: init at 2.5.2
Date: Mon, 27 Jan 2025 09:10:03 +0000
Message-ID: <377255.patch.80a3cfce3177@nixpkgs.nixlore.dev>
In-Reply-To: <377255@nixpkgs.nixlore.dev>
References: <377255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377255/commits/80a3cfce3177f041fb7e1b0efcdcb7027ec65869
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b4c02b19d744..17681f58ce00 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2391,8 +2391,8 @@ let
           version = "2.5.2";
           hash = "sha256-0CFYL6rBecB8rNnk4IAtg03ZPdSJ9qxwnVdhdQedxsQ=";
         };
-        meta ={
-          description ="Ungit in Visual Studio Code.";
+        meta = {
+          description = "Ungit in Visual Studio Code.";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=Hirse.vscode-ungit";
           homepage = "https://github.com/hirse/vscode-ungit";
           license = lib.licenses.mit;
