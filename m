From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] vscode-extensions.cweijan.vscode-database-client2: 8.2.5 -> 8.2.7
Date: Sat, 26 Apr 2025 21:42:20 +0000
Message-ID: <402141.patch.5d169e1d257b@nixpkgs.nixlore.dev>
In-Reply-To: <402141@nixpkgs.nixlore.dev>
References: <402141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402141/commits/5d169e1d257b3d8d34dc4bf5ddc9b00cc55800d7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index bba1c503cc20..e6948096e5a4 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1178,8 +1178,8 @@ let
         mktplcRef = {
           name = "vscode-database-client2";
           publisher = "cweijan";
-          version = "8.2.5";
-          hash = "sha256-t6+LLLGuh67cuvGzv9+ic7AFqQU+bxDc6UByJM0OF7s=";
+          version = "8.2.7";
+          hash = "sha256-RH+nqLiT5atyTC9WMFpY5ARTolK8+d1VZJY8oHK1G7E=";
         };
         meta = {
           description = "Database Client For Visual Studio Code";
