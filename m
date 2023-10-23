From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] orange3: fix build
Date: Mon, 23 Oct 2023 01:55:06 +0000
Message-ID: <262852.patch.03eb6b98803d@nixpkgs.nixlore.dev>
In-Reply-To: <262852@nixpkgs.nixlore.dev>
References: <262852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262852/commits/03eb6b98803daa6365184c30fedb7d6334f2dff8
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/orange3/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
index da14f118c04d..c8939f01e939 100644
--- a/pkgs/development/python-modules/orange3/default.nix
+++ b/pkgs/development/python-modules/orange3/default.nix
@@ -45,7 +45,6 @@ let
   self = buildPythonPackage rec {
     pname = "orange3";
     version = "3.36.1";
-    format = "pyproject";
 
     disabled = pythonOlder "3.7";
 
