From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.gradio-client: 1.7.2 -> 1.10.0
Date: Wed, 07 May 2025 15:49:38 +0000
Message-ID: <404958.patch.c2f83f831d9f@nixpkgs.nixlore.dev>
In-Reply-To: <404958@nixpkgs.nixlore.dev>
References: <404958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404958/commits/c2f83f831d9f7263a8b3f8d2b1b72ad58745dd50
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/client.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index ae0f5f94e01f..e58dd2fc42a0 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.7.2";
+  version = "1.10.0";
   pyproject = true;
 
   # no tests on pypi
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     # not to be confused with @gradio/client@${version}
     tag = "gradio_client@${version}";
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-9hEls6f3aBNg7W2RGhu68mJSGlUScpNqMGsdHxTGyRY=";
+    hash = "sha256-6sfY8a6CCfkczsF4yvjOuUZOcyiXx1zK7pUHUtYMq/Q=";
   };
 
   sourceRoot = "${src.name}/client/python";
