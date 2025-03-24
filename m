From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.gradio-client: 1.7.2 -> 1.8.0
Date: Mon, 24 Mar 2025 00:09:55 +0000
Message-ID: <392559.patch.30873459e2f3@nixpkgs.nixlore.dev>
In-Reply-To: <392559@nixpkgs.nixlore.dev>
References: <392559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392559/commits/30873459e2f3df6f6f8ecc3fd23ca06ef4e6fef1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gradio-app/gradio/releases/tag/gradio_client@1.8.0
---
 pkgs/development/python-modules/gradio/client.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index ae0f5f94e01f..66de63888b23 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.7.2";
+  version = "1.8.0";
   pyproject = true;
 
   # no tests on pypi
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     # not to be confused with @gradio/client@${version}
     tag = "gradio_client@${version}";
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-9hEls6f3aBNg7W2RGhu68mJSGlUScpNqMGsdHxTGyRY=";
+    hash = "sha256-Z/+oY2fURVE+KpQtXrpdOGlq9tmiovFqzYm7dq/QFCI=";
   };
 
   sourceRoot = "${src.name}/client/python";
