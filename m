From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dotenv: 1.0.1 -> 1.1.0
Date: Tue, 25 Mar 2025 16:27:55 +0000
Message-ID: <393124.patch.bf5816a4b36b@nixpkgs.nixlore.dev>
In-Reply-To: <393124@nixpkgs.nixlore.dev>
References: <393124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393124/commits/bf5816a4b36b7764d05ce351eec4303dd7e2dab5
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/theskumar/python-dotenv/releases/tag/v1.1.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/python-dotenv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
index 30b817686a65..0f387a2591d3 100644
--- a/pkgs/development/python-modules/python-dotenv/default.nix
+++ b/pkgs/development/python-modules/python-dotenv/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "python-dotenv";
-  version = "1.0.1";
+  version = "1.1.0";
   format = "setuptools";
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4yTukKAj2AjxlZxGvLwERGoQztJ3eD3G7gmYfDfsEMo=";
+    hash = "sha256-QfkLxvXxd/tB9T6HZm2zYgJQEOso9goByRQ7+jOistU=";
   };
 
   propagatedBuildInputs = [ click ];
