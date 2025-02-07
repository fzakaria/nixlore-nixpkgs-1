From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pw: 2.7.0 -> 2.7.1
Date: Fri, 07 Feb 2025 11:35:24 +0000
Message-ID: <380058.patch.f8acbc6ee23b@nixpkgs.nixlore.dev>
In-Reply-To: <380058@nixpkgs.nixlore.dev>
References: <380058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380058/commits/f8acbc6ee23be8fbb79ecd525aa51c84c5176991
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-pw/package.nix b/pkgs/by-name/gi/git-pw/package.nix
index a7f3f866e067..ba2a02d6c000 100644
--- a/pkgs/by-name/gi/git-pw/package.nix
+++ b/pkgs/by-name/gi/git-pw/package.nix
@@ -9,7 +9,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "git-pw";
-  version = "2.7.0";
+  version = "2.7.1";
   format = "pyproject";
 
   PBR_VERSION = version;
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "getpatchwork";
     repo = "git-pw";
     tag = version;
-    hash = "sha256-y5qbvhuT+tjXvIFgCrM7RIPF6zhCkMu+/qByValrEXE=";
+    hash = "sha256-Ce+Nc2NZ42dIpeLg8OutD8ONxj1XRiNodGbTWlkK9qw=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
