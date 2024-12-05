From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python312Packages.nbclient: 0.10.0 -> 0.10.1
Date: Thu, 05 Dec 2024 14:28:28 +0000
Message-ID: <362093.patch.5640bd1ddbf3@nixpkgs.nixlore.dev>
In-Reply-To: <362093@nixpkgs.nixlore.dev>
References: <362093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362093/commits/5640bd1ddbf33a37a55e08aa4091e10680879c19
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter/nbclient/compare/refs/tags/v0.10.0...v0.10.1
---
 pkgs/development/python-modules/nbclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
index 105108d3ab6b..1eca5c89b12b 100644
--- a/pkgs/development/python-modules/nbclient/default.nix
+++ b/pkgs/development/python-modules/nbclient/default.nix
@@ -21,7 +21,7 @@
 let
   nbclient = buildPythonPackage rec {
     pname = "nbclient";
-    version = "0.10.0";
+    version = "0.10.1";
     format = "pyproject";
 
     disabled = pythonOlder "3.7";
@@ -30,7 +30,7 @@ let
       owner = "jupyter";
       repo = pname;
       rev = "refs/tags/v${version}";
-      hash = "sha256-8OLkpwX4Gpam9VSFUtNS41Ypxe4+2yN3ng6iVY9DSqY=";
+      hash = "sha256-FbsHN49ADUBQ3EEvxjkOknIZiIvUixv6DVIgNoMSG40=";
     };
 
     nativeBuildInputs = [ hatchling ];
