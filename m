From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cohere: 5.13.6 -> 5.13.8
Date: Mon, 20 Jan 2025 01:16:13 +0000
Message-ID: <375206.patch.ac71b2bb5f20@nixpkgs.nixlore.dev>
In-Reply-To: <375206@nixpkgs.nixlore.dev>
References: <375206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375206/commits/ac71b2bb5f2096f3975ac533288a7d1c01859738
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.13.6 doesn't build due to an error with the pyproject.toml file. But,
5.13.8 does build.
---
 pkgs/development/python-modules/cohere/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index 9de8a9a62e8b..4b74c0352d76 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "cohere";
-  version = "5.13.6";
+  version = "5.13.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cohere-ai";
     repo = "cohere-python";
     tag = version;
-    hash = "sha256-LfEHyZT/x8cIXN9eMpMTVoY22uPNaBCMfw5Y9rI7WGk=";
+    hash = "sha256-vwC2eF9JHAPHFM8c3xsJ1fLjqhWBJb2ztjlQDv48zM0";
   };
 
   build-system = [ poetry-core ];
