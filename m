From: "Ivan Bastrakov" <bastaynav@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vscode-icons-team.vscode-icons: 12.9.0 -> 12.10.0
Date: Sun, 15 Dec 2024 08:59:18 +0000
Message-ID: <365316.patch.4568afbd9cd2@nixpkgs.nixlore.dev>
In-Reply-To: <365316@nixpkgs.nixlore.dev>
References: <365316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365316/commits/4568afbd9cd26fa35f8e5a4aa5dbdcf402d2f69f
X-GitHub-Login: bastaynav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index d3b8c866366a..b758406ada20 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5333,8 +5333,8 @@ let
         mktplcRef = {
           name = "vscode-icons";
           publisher = "vscode-icons-team";
-          version = "12.9.0";
-          hash = "sha256-ULjZlbGcVbPiokfnx7d4z7cmVVEfy2d+SUch80rZRA4=";
+          version = "12.10.0";
+          hash = "sha256-GNDLuszuJN3P0V25F4gm7yUJsFEQgFMMPMTFLWLIvSo=";
         };
         meta = {
           description = "Bring real icons to your Visual Studio Code";
