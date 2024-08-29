From: "Burgess Chang" <bsc@brsvh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-git: 0.7.0 -> 0.8.0
Date: Thu, 29 Aug 2024 01:42:43 +0000
Message-ID: <338074.patch.2bfd9aaa04dd@nixpkgs.nixlore.dev>
In-Reply-To: <338074@nixpkgs.nixlore.dev>
References: <338074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338074/commits/2bfd9aaa04dd3873dfd49e66d924664f42f5800b
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Burgess Chang <bsc@brsvh.org>
---
 pkgs/development/guile-modules/guile-git/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
index d2f6e8e5b2cb..b91d13a63745 100644
--- a/pkgs/development/guile-modules/guile-git/default.nix
+++ b/pkgs/development/guile-modules/guile-git/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "guile-git";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitLab {
     owner = "guile-git";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-7xKs5Biq9HHOJbNILLU1oX8oPuEbti0uLMiobKz//bU=";
+    hash = "sha256-EZ2uGyk1K2YCl/U7EzTKri6CEe8CGDRy4pNRVjp7ZZY=";
   };
 
   strictDeps = true;
@@ -48,4 +48,3 @@ stdenv.mkDerivation rec {
     platforms = guile.meta.platforms;
   };
 }
-
