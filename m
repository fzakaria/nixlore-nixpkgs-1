From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mcp: 1.5.0 -> 1.6.0 Changelog: https://github.com/modelcontextprotocol/python-sdk/releases/tag/v1.6.0
Date: Tue, 08 Apr 2025 20:01:39 +0000
Message-ID: <397202.patch.bbebb7479d4d@nixpkgs.nixlore.dev>
In-Reply-To: <397202@nixpkgs.nixlore.dev>
References: <397202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397202/commits/bbebb7479d4d5bb2c16296b4f9c43c4ce8c00370
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 654a284178f8..55780ebe8ab9 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "mcp";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-Z2NN6k4mD6NixDON1MUOELpBZW9JvMvFErcCbFPdg2o=";
+    hash = "sha256-APm3x4tcDbp8D2ygW43wFyP0llJ6fXZiINHRYShp9ZY=";
   };
 
   postPatch = ''
