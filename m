From: =?utf-8?q?Laure=CE=B7t?= <laurent@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.catppuccin.catppuccin-vsc-icons: 0.12.0 -> 0.30.0
Date: Thu, 21 Dec 2023 10:40:52 +0000
Message-ID: <275798.patch.f92f8af47fd0@nixpkgs.nixlore.dev>
In-Reply-To: <275798@nixpkgs.nixlore.dev>
References: <275798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275798/commits/f92f8af47fd049cca9ad8d67ed3547ce37d74542
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index eb5052d20bd4..48ef1c1ccc1a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -602,8 +602,8 @@ let
           mktplcRef = {
             name = "catppuccin-vsc-icons";
             publisher = "catppuccin";
-            version = "0.12.0";
-            sha256 = "sha256-i47tY6DSVtV8Yf6AgZ6njqfhaUFGEpgbRcBF70l2Xe0=";
+            version = "0.30.0";
+            sha256 = "sha256-D8pQ6qKjGLvAU59Q4X966RlxTb5AQNqBTrCY0meguQw=";
           };
           meta = {
             description = "Soothing pastel icon theme for VSCode";
