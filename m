From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix
Date: Wed, 18 Oct 2023 19:58:05 +0000
Message-ID: <261899.patch.f87771c84c9b@nixpkgs.nixlore.dev>
In-Reply-To: <261899@nixpkgs.nixlore.dev>
References: <261899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261899/commits/f87771c84c9b176303fafacf8783b60d197ef3b9
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leonardo Eugênio <lelgenio@disroot.org>
---
 .../python-modules/mkdocs-monorepo-plugin/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix b/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix
index a81f92c5182c..fb84e6af2787 100644
--- a/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-monorepo-plugin/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "Build multiple documentation folders in a single Mkdocs.";
+    description = "Build multiple documentation folders in a single Mkdocs";
     homepage = "https://github.com/backstage/mkdocs-monorepo-plugin";
     license = licenses.asl20;
     maintainers = with maintainers; [ anthr76 ];
