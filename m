From: "Yuchen He" <yuchenhe126@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.gffutils: enable pyproject
Date: Fri, 29 Mar 2024 09:59:41 +0000
Message-ID: <299954.patch.a2c1cea019f3@nixpkgs.nixlore.dev>
In-Reply-To: <299954@nixpkgs.nixlore.dev>
References: <299954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299954/commits/a2c1cea019f3d19a9710238c8d9d3ba991642760
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen He <yuchenhe126@gmail.com>
---
 pkgs/development/python-modules/gffutils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
index 1f685e0bc8f5..e9683a305d64 100644
--- a/pkgs/development/python-modules/gffutils/default.nix
+++ b/pkgs/development/python-modules/gffutils/default.nix
@@ -11,7 +11,7 @@ with python3.pkgs;
   buildPythonApplication rec {
     pname = "gffutils";
     version = "0.12.0";
-    #pyproject = true;
+    pyproject = true;
 
     src = fetchFromGitHub {
       owner = "daler";
