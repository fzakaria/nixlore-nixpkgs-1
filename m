From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mkdocs-git-authors-plugin: drop support for python 3.7
Date: Sat, 07 Dec 2024 05:49:46 +0000
Message-ID: <362702.patch.86e0d389a86d@nixpkgs.nixlore.dev>
In-Reply-To: <362702@nixpkgs.nixlore.dev>
References: <362702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362702/commits/86e0d389a86d64d2d52230f72542ce51aa5e79be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 .../python-modules/mkdocs-git-authors-plugin/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix b/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix
index 3d9997d25a20..5b249d65626e 100644
--- a/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   version = "0.9.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "timvink";
