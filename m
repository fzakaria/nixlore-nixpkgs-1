From: "Ivan Bastrakov" <bastaynav@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vscode-icons-team.vscode-icons: 12.8.0 -> 12.9.0
Date: Sun, 20 Oct 2024 10:42:45 +0000
Message-ID: <349992.patch.ff9e913d0b44@nixpkgs.nixlore.dev>
In-Reply-To: <349992@nixpkgs.nixlore.dev>
References: <349992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349992/commits/ff9e913d0b44689d5acbca871fdc2c6fcf0beade
X-GitHub-Login: bastaynav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f8fc458aef28..09bb7116f0f8 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5194,8 +5194,8 @@ let
         mktplcRef = {
           name = "vscode-icons";
           publisher = "vscode-icons-team";
-          version = "12.8.0";
-          hash = "sha256-2+Wf0AL9C5xOQCjA9maMt/W/kviNuiyMfaOFDU82KxM=";
+          version = "12.9.0";
+          hash = "sha256-ULjZlbGcVbPiokfnx7d4z7cmVVEfy2d+SUch80rZRA4=";
         };
         meta = {
           description = "Bring real icons to your Visual Studio Code";
