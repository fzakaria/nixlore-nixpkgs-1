From: "Matthew Croughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/tinygrad/default.nix
Date: Fri, 03 Nov 2023 12:28:50 +0000
Message-ID: <265216.patch.6b94c3f644a5@nixpkgs.nixlore.dev>
In-Reply-To: <265216@nixpkgs.nixlore.dev>
References: <265216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265216/commits/6b94c3f644a5a715c80b19e3cb09472850221438
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/tinygrad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index ebcdedaf8085..95374a038498 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage rec {
   pname = "tinygrad";
   version = "0.7.0";
   pyproject = true;
+  
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "tinygrad";
