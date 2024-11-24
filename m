From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gradio: fix build
Date: Sun, 24 Nov 2024 05:37:50 +0000
Message-ID: <358629.patch.3a3d20957b22@nixpkgs.nixlore.dev>
In-Reply-To: <358629@nixpkgs.nixlore.dev>
References: <358629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358629/commits/3a3d20957b22c5e1fe29f59d3b7475153abd14ee
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64bd2c05f44fecafe5c51acf21640db5ac8d6250)
---
 pkgs/development/python-modules/gradio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 01b02bdc32f7..a9fe91656bec 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -87,6 +87,7 @@ buildPythonPackage rec {
     "tomlkit"
     "aiofiles"
     "markupsafe"
+    "pillow"
   ];
 
   pythonRemoveDeps = [
