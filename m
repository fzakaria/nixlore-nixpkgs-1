From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.objexplore: add sigmanificient to maintainers
Date: Sat, 20 Jul 2024 16:56:03 +0000
Message-ID: <328700.patch.af0baa47c1fe@nixpkgs.nixlore.dev>
In-Reply-To: <328700@nixpkgs.nixlore.dev>
References: <328700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328700/commits/af0baa47c1fe4b725c0fd9e4933695cb924c7ff9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/objexplore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/objexplore/default.nix b/pkgs/development/python-modules/objexplore/default.nix
index 25e63a706c8f..cb92538340f6 100644
--- a/pkgs/development/python-modules/objexplore/default.nix
+++ b/pkgs/development/python-modules/objexplore/default.nix
@@ -54,6 +54,6 @@ buildPythonPackage rec {
     description = "Terminal UI to interactively inspect and explore Python objects";
     homepage = "https://github.com/kylepollina/objexplore";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pbsds ];
+    maintainers = with lib.maintainers; [ pbsds sigmanificient ];
   };
 }
