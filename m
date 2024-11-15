From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tk: 8.6.13 -> 8.6.15
Date: Fri, 15 Nov 2024 00:50:28 +0000
Message-ID: <356047.patch.6b1b1d7eecd5@nixpkgs.nixlore.dev>
In-Reply-To: <356047@nixpkgs.nixlore.dev>
References: <356047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356047/commits/6b1b1d7eecd594c1b036d0b55be6f645c79f2b04
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9ef95e543da2d911eaccad23ee673bde3caee4e)
---
 pkgs/development/libraries/tk/8.6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tk/8.6.nix b/pkgs/development/libraries/tk/8.6.nix
index c8f4efa7f7ac..84028762dbba 100644
--- a/pkgs/development/libraries/tk/8.6.nix
+++ b/pkgs/development/libraries/tk/8.6.nix
@@ -8,7 +8,7 @@ callPackage ./generic.nix (args // {
 
   src = fetchurl {
     url = "mirror://sourceforge/tcl/tk${tcl.version}-src.tar.gz";
-    sha256 = "sha256-LmX6BpojNlRAo8VsVWuGc7XjKig4ANjZslfj9YTOBnU=";
+    sha256 = "sha256-VQlp81N5+VKzAg86t7ndW/0Rwe98m3xqdfXEmsp5P+w=";
   };
 
   patches = [
