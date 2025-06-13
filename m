From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: 2.25.5 -> 2.25.9
Date: Fri, 13 Jun 2025 17:18:57 +0000
Message-ID: <416496.patch.ef61e3beb821@nixpkgs.nixlore.dev>
In-Reply-To: <416496@nixpkgs.nixlore.dev>
References: <416496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416496/commits/ef61e3beb821e29349f59c3f5cb4c640af71f047
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pdm-project/pdm/releases/tag/2.25.6
https://github.com/pdm-project/pdm/releases/tag/2.25.7
https://github.com/pdm-project/pdm/releases/tag/2.25.8
https://github.com/pdm-project/pdm/releases/tag/2.25.9

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/pd/pdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index c561562a50d8..d86f53b35b84 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -28,7 +28,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "pdm";
-  version = "2.25.5";
+  version = "2.25.9";
   pyproject = true;
 
   disabled = python.pkgs.pythonOlder "3.8";
@@ -37,7 +37,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "pdm-project";
     repo = "pdm";
     tag = version;
-    hash = "sha256-OXwtmcwRYRL9CZwAoJz9ID9oI3zz+5MkvU0vI5NjvEE=";
+    hash = "sha256-Oq3xOxP6huK9sppum9SFoKUsEZNmXdTuuhhy1UqAk/Q=";
   };
 
   pythonRelaxDeps = [ "hishel" ];
