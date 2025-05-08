From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.langchain-chroma: 0.2.2 -> 0.2.3
Date: Thu, 08 May 2025 23:21:28 +0000
Message-ID: <405408.patch.0698ec4f184f@nixpkgs.nixlore.dev>
In-Reply-To: <405408@nixpkgs.nixlore.dev>
References: <405408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405408/commits/0698ec4f184f77b360e07a40e7433784bd748380
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-chroma%3D%3D0.2.3

diff: https://github.com/langchain-ai/langchain/compare/langchain-chroma%3D%3D0.2.2...langchain-chroma%3D%3D0.2.3
---
 .../development/python-modules/langchain-chroma/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index bbb07eb7e686..b6fc144cc255 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-chroma";
-  version = "0.2.2";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-chroma==${version}";
-    hash = "sha256-GFDaUA0E25YDHYLwrpsAuOiBWFvHByl61XhwK5NmJbg=";
+    hash = "sha256-6WOViBKXZ844g2M6pYohHsXnzJiWbTNgj9EjN+z+B+4=";
   };
 
   sourceRoot = "${src.name}/libs/partners/chroma";
@@ -59,7 +59,7 @@ buildPythonPackage rec {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "^langchain-chroma==([0-9.]+)$"
+      "langchain-chroma==([0-9.]+)"
     ];
   };
 
