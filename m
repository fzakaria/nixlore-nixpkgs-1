From: "Yuto Oguchi" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] git-filter-repo: do not use pname as repo name
Date: Thu, 15 Feb 2024 09:39:14 +0000
Message-ID: <288999.patch.f3fbb9d016f3@nixpkgs.nixlore.dev>
In-Reply-To: <288999@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999/commits/f3fbb9d016f3c3a0360fc1f2d1f0a482bb19a9dd
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/git-filter-repo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index 2594781ae260..1cc7efe76e7b 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   docs = fetchFromGitHub {
     owner = "newren";
-    repo = pname;
+    repo = "git-filter-repo";
     rev = docs_version;
     hash = "sha256-Z/3w3Rguo8sfuc/OQ25eFbMfiOHjxQqPY6S32zuvoY4=";
   };
