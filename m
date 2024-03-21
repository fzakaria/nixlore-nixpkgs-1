From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] checkov: 3.2.39 -> 3.2.41
Date: Thu, 21 Mar 2024 15:30:47 +0000
Message-ID: <297745.patch.4f6c4742c5c8@nixpkgs.nixlore.dev>
In-Reply-To: <297745@nixpkgs.nixlore.dev>
References: <297745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297745/commits/4f6c4742c5c8b6daf9a9664d02eaf1049aa57be1
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.39...3.2.41

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.41
---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 0eeb59102c5b..ade8ac4dba95 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.39";
+  version = "3.2.41";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     rev = "refs/tags/${version}";
-    hash = "sha256-WjCTJKk5n0TPZHu56+PnMNj3tNYjDFSt+dMzbaApwXk=";
+    hash = "sha256-WKb282LhFjyuGKTJ+N28fi6QzCWrvRi5q6TYoiXnKSs=";
   };
 
   patches = [
