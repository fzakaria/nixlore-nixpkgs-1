From: "Tobias" <20247528+Tobi34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.github.copilot-chat: 0.13.2024022301 -> 0.14.2024032901
Date: Sun, 21 Apr 2024 20:56:06 +0000
Message-ID: <305830.patch.0eae1a3a3523@nixpkgs.nixlore.dev>
In-Reply-To: <305830@nixpkgs.nixlore.dev>
References: <305830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305830/commits/0eae1a3a352371934acfc20ac9b15484864aab28
X-GitHub-Login: Tobi34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 5cf2b7b53d06..54f1568c6c7a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1773,8 +1773,8 @@ let
         mktplcRef = {
           publisher = "github";
           name = "copilot-chat";
-          version = "0.13.2024022301"; # compatible with vscode >= 1.87
-          hash = "sha256-WdojLEdrg6iqTH/cNPEWb6VEfk+gIHh2M5GHrAURjy8=";
+          version = "0.14.2024032901";  # compatible with vscode 1.88.1
+          hash = "sha256-+6N7IGO5j0wP5Zg8CwapHeKGWiZzc43VM4jCtqJDJIQ=";
         };
         meta = {
           description = "GitHub Copilot Chat is a companion extension to GitHub Copilot that houses experimental chat features";
