From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] cdist: drop explicitly added pythonImportsCheckHook
Date: Sat, 28 Sep 2024 17:23:17 +0000
Message-ID: <345146.patch.24524c1cf38f@nixpkgs.nixlore.dev>
In-Reply-To: <345146@nixpkgs.nixlore.dev>
References: <345146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345146/commits/24524c1cf38fdb016b0917771bbd8c2acd6a5060
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/cdist/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/admin/cdist/default.nix b/pkgs/tools/admin/cdist/default.nix
index 8467605727c9..a84eeb4a1a27 100644
--- a/pkgs/tools/admin/cdist/default.nix
+++ b/pkgs/tools/admin/cdist/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonApplication
 , fetchFromGitea
-, pythonImportsCheckHook
 , six
 , sphinxHook
 , sphinx-rtd-theme
@@ -21,7 +20,6 @@ buildPythonApplication rec {
   };
 
   nativeBuildInputs = [
-    pythonImportsCheckHook
     six
     sphinxHook
     sphinx-rtd-theme
