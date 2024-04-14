From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] python312Packages.manifestoo: rename typer's optional dependencies
Date: Sun, 14 Apr 2024 20:25:18 +0000
Message-ID: <304105.patch.a2f8e285c721@nixpkgs.nixlore.dev>
In-Reply-To: <304105@nixpkgs.nixlore.dev>
References: <304105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304105/commits/a2f8e285c721662387fbe6b5c52ea1a7d1792c69
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manifestoo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/manifestoo/default.nix b/pkgs/development/python-modules/manifestoo/default.nix
index 63383eb76ee0..f811824f1f19 100644
--- a/pkgs/development/python-modules/manifestoo/default.nix
+++ b/pkgs/development/python-modules/manifestoo/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     textual
     typer
   ]
-  ++ typer.passthru.optional-dependencies.all
+  ++ typer.passthru.optional-dependencies.standard
   ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
   passthru.updateScript = nix-update-script { };
