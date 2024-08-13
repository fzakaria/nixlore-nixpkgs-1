From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pdoc3: add meta.mainProgram
Date: Tue, 13 Aug 2024 11:29:56 +0000
Message-ID: <334364.patch.febbe99e7834@nixpkgs.nixlore.dev>
In-Reply-To: <334364@nixpkgs.nixlore.dev>
References: <334364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334364/commits/febbe99e783477dc62a10748af0b15a7fd76b743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdoc3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
index cbdbf7464236..72604e5af492 100644
--- a/pkgs/development/python-modules/pdoc3/default.nix
+++ b/pkgs/development/python-modules/pdoc3/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
     description = "Auto-generate API documentation for Python projects";
     homepage = "https://pdoc3.github.io/pdoc/";
     license = lib.licenses.agpl3Plus;
+    mainProgram = "pdoc";
     maintainers = with lib.maintainers; [ catern ];
   };
 }
