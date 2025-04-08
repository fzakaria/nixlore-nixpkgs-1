From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/44] vscode-extensions.saoudrizwan.claude-dev: 3.8.6 -> 3.9.2
Date: Tue, 08 Apr 2025 02:46:05 +0000
Message-ID: <396986.patch.7311f8d3e885@nixpkgs.nixlore.dev>
In-Reply-To: <396986@nixpkgs.nixlore.dev>
References: <396986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396986/commits/7311f8d3e8857b5cc602e195f72125b0adbde112
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/saoudrizwan.claude-dev/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
index 19686b60827a..86bb5c49f123 100644
--- a/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/saoudrizwan.claude-dev/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "claude-dev";
     publisher = "saoudrizwan";
-    version = "3.8.6";
-    hash = "sha256-JqrzMZoAlBcBfQPWJn+c0PW5ScWclstg5BDPyntN3co=";
+    version = "3.9.2";
+    hash = "sha256-InlftUHtOHEszgtjPl7H6V0PkyHUEZ6MqyZTbFtjA+k=";
   };
 
   meta = {
