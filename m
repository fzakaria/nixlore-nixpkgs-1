From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.mkdocs-material: add mkdocs-rss-plugin
Date: Tue, 16 Apr 2024 05:25:38 +0000
Message-ID: <304443.patch.95ba2f132e4e@nixpkgs.nixlore.dev>
In-Reply-To: <304443@nixpkgs.nixlore.dev>
References: <304443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304443/commits/95ba2f132e4ea6e37f2f387590375e9a11ea8feb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-material/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index c812c9f3cbae..178ce7a1f429 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -25,6 +25,7 @@
 # optional-dependencies
 , mkdocs-minify-plugin
 , mkdocs-redirects
+, mkdocs-rss-plugin
 , mkdocs-git-revision-date-localized-plugin
 , pillow
 , cairosvg
@@ -69,7 +70,7 @@ buildPythonPackage rec {
     recommended = [
       mkdocs-minify-plugin
       mkdocs-redirects
-      # TODO: mkdocs-rss-plugin
+      mkdocs-rss-plugin
     ];
     git = [
       # TODO: gmkdocs-git-committers-plugin
