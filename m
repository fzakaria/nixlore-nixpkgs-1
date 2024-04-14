From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] audiness: rename typer's optional dependencies
Date: Sun, 14 Apr 2024 20:25:06 +0000
Message-ID: <304105.patch.29d5caed1fc0@nixpkgs.nixlore.dev>
In-Reply-To: <304105@nixpkgs.nixlore.dev>
References: <304105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304105/commits/29d5caed1fc06e327d23fe90359c046154af902a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiness/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiness/package.nix b/pkgs/by-name/au/audiness/package.nix
index 06d3e4c49a94..76da1a6e7862 100644
--- a/pkgs/by-name/au/audiness/package.nix
+++ b/pkgs/by-name/au/audiness/package.nix
@@ -29,7 +29,7 @@ python3.pkgs.buildPythonApplication rec {
       typer
       validators
     ]
-    ++ typer.optional-dependencies.all;
+    ++ typer.optional-dependencies.standard;
 
   pythonImportsCheck = [ "audiness" ];
 
