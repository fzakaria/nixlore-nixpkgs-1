From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.gradio-client: 1.8.0 -> 1.10.0
Date: Mon, 24 Mar 2025 00:09:58 +0000
Message-ID: <392559.patch.a5d7225e517e@nixpkgs.nixlore.dev>
In-Reply-To: <392559@nixpkgs.nixlore.dev>
References: <392559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392559/commits/a5d7225e517ea92f73644932ab5af90c62025200
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gradio-app/gradio/releases/tag/gradio_client@1.10.0
---
 pkgs/development/python-modules/gradio/client.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index 66de63888b23..e58dd2fc42a0 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.8.0";
+  version = "1.10.0";
   pyproject = true;
 
   # no tests on pypi
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     # not to be confused with @gradio/client@${version}
     tag = "gradio_client@${version}";
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-Z/+oY2fURVE+KpQtXrpdOGlq9tmiovFqzYm7dq/QFCI=";
+    hash = "sha256-6sfY8a6CCfkczsF4yvjOuUZOcyiXx1zK7pUHUtYMq/Q=";
   };
 
   sourceRoot = "${src.name}/client/python";
