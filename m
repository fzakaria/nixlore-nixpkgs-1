From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.langchain-aws: 0.2.15 -> 0.2.22
Date: Thu, 01 May 2025 23:21:20 +0000
Message-ID: <403487.patch.02924ed59bf2@nixpkgs.nixlore.dev>
In-Reply-To: <403487@nixpkgs.nixlore.dev>
References: <403487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403487/commits/02924ed59bf23b1d55e4476a961b3bfcd6671aa4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/langchain-ai/langchain-aws/compare/langchain-aws==0.2.15...langchain-aws==0.2.22
---
 pkgs/development/python-modules/langchain-aws/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 28668989a89d..eb2f53bcb3f3 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -21,13 +21,13 @@
 
 buildPythonPackage rec {
   pname = "langchain-aws";
-  version = "0.2.15";
+  version = "0.2.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-aws";
-    tag = "v${version}";
+    tag = "langchain-aws==${version}";
     hash = "sha256-tEkwa+rpitGxstci754JH5HCqD7+WX0No6ielJJnbxk=";
   };
 
@@ -71,7 +71,7 @@ buildPythonPackage rec {
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "^langchain-aws==([0-9.]+)$"
+      "langchain-aws==([0-9.]+)"
     ];
   };
 
