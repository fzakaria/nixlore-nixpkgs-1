From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interactive-html-bom: 2.9.0 -> 2.10.0
Date: Sat, 12 Apr 2025 10:35:35 +0000
Message-ID: <398113.patch.b5d1714bc1f7@nixpkgs.nixlore.dev>
In-Reply-To: <398113@nixpkgs.nixlore.dev>
References: <398113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398113/commits/b5d1714bc1f73be50ec97818b72286cb4c2b9aec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index a4eaac2c705d..527f3ad89002 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "interactive-html-bom";
-  version = "2.9.0";
+  version = "2.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openscopeproject";
     repo = "InteractiveHtmlBom";
     tag = "v${version}";
-    hash = "sha256-jUHEI0dWMFPQlXei3+0m1ruHzpG1hcRnxptNOXzXDqQ=";
+    hash = "sha256-o7GWdAFFK3zK0fc7aTSwOsd/c4uPg3cJfR0SXbl2RW8=";
   };
 
   build-system = [ python3Packages.hatchling ];
@@ -43,7 +43,7 @@ python3Packages.buildPythonApplication rec {
     description = "Interactive HTML BOM generation for KiCad, EasyEDA, Eagle, Fusion360 and Allegro PCB designer";
     homepage = "https://github.com/openscopeproject/InteractiveHtmlBom/";
     license = lib.licenses.mit;
-    changelog = "https://github.com/openscopeproject/InteractiveHtmlBom/releases/tag/v${version}";
+    changelog = "https://github.com/openscopeproject/InteractiveHtmlBom/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [ wuyoli ];
     mainProgram = "generate_interactive_bom";
   };
