From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pw: 2.6.0 -> 2.7.0
Date: Wed, 27 Nov 2024 12:02:37 +0000
Message-ID: <359560.patch.09dbeb21f149@nixpkgs.nixlore.dev>
In-Reply-To: <359560@nixpkgs.nixlore.dev>
References: <359560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359560/commits/09dbeb21f149ae194f5149c47dc827ff6c6f58df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-pw/package.nix b/pkgs/by-name/gi/git-pw/package.nix
index 121a9e33a06c..e5e7bfb2113a 100644
--- a/pkgs/by-name/gi/git-pw/package.nix
+++ b/pkgs/by-name/gi/git-pw/package.nix
@@ -8,7 +8,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "git-pw";
-  version = "2.6.0";
+  version = "2.7.0";
   format = "pyproject";
 
   PBR_VERSION = version;
@@ -16,8 +16,8 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "getpatchwork";
     repo = "git-pw";
-    rev = version;
-    hash = "sha256-3IiFU6qGI2MDTBOLQ2qyT5keUMNTNG3sxhtGR3bkIBc=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-y5qbvhuT+tjXvIFgCrM7RIPF6zhCkMu+/qByValrEXE=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
