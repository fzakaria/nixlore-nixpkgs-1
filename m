From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gradio: fix build
Date: Sun, 17 Nov 2024 07:02:19 +0000
Message-ID: <356645.patch.64bd2c05f44f@nixpkgs.nixlore.dev>
In-Reply-To: <356645@nixpkgs.nixlore.dev>
References: <356645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356645/commits/64bd2c05f44fecafe5c51acf21640db5ac8d6250
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
