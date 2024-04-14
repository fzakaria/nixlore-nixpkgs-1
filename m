From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] dbx: rename typer's optional dependencies
Date: Sun, 14 Apr 2024 20:25:03 +0000
Message-ID: <304105.patch.92c9a86f432e@nixpkgs.nixlore.dev>
In-Reply-To: <304105@nixpkgs.nixlore.dev>
References: <304105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304105/commits/92c9a86f432e3a4ab9e79de93bed41ce5adeddef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/dbx/default.nix b/pkgs/applications/misc/dbx/default.nix
index 9dc19941a072..dd6c4a1880eb 100644
--- a/pkgs/applications/misc/dbx/default.nix
+++ b/pkgs/applications/misc/dbx/default.nix
@@ -52,7 +52,7 @@ python.pkgs.buildPythonApplication rec {
       typer
       watchdog
     ]
-    ++ typer.optional-dependencies.all;
+    ++ typer.optional-dependencies.standard;
 
   passthru.optional-dependencies = with python3.pkgs; {
     aws = [ boto3 ];
