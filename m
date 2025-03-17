From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.shd101wyy.markdown-preview-enhanced: 0.8.15 -> 0.8.18
Date: Mon, 17 Mar 2025 22:03:50 +0000
Message-ID: <390786.patch.fa3fe52fa525@nixpkgs.nixlore.dev>
In-Reply-To: <390786@nixpkgs.nixlore.dev>
References: <390786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390786/commits/fa3fe52fa525f6a7fd15f930010d836095929bcb
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shd101wyy/vscode-markdown-preview-enhanced/releases/tag/0.8.18
https://github.com/shd101wyy/vscode-markdown-preview-enhanced/releases/tag/0.8.17
https://github.com/shd101wyy/vscode-markdown-preview-enhanced/releases/tag/0.8.16
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c6d88d118ab1..676abafbad2d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4407,8 +4407,8 @@ let
         mktplcRef = {
           publisher = "shd101wyy";
           name = "markdown-preview-enhanced";
-          version = "0.8.15";
-          hash = "sha256-aW2Ri73xIl/1q/Yoi5qg25fjx7l55QfXAn+M+JuoN+A=";
+          version = "0.8.18";
+          hash = "sha256-BHLFlhcIXm3mvmjDPu3fuzpJIGHQvT/RDBEE/QFoRvU=";
         };
         meta = {
           description = "Provides a live preview of markdown using either markdown-it or pandoc";
