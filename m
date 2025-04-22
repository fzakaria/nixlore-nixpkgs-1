From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.neoteroi-mkdocs: 1.1.0 -> 1.1.1
Date: Tue, 22 Apr 2025 06:26:07 +0000
Message-ID: <400748.patch.8cf8920e0d1d@nixpkgs.nixlore.dev>
In-Reply-To: <400748@nixpkgs.nixlore.dev>
References: <400748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400748/commits/8cf8920e0d1da3e4174125fd483b3a26961dc3dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neoteroi-mkdocs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/neoteroi-mkdocs/default.nix b/pkgs/development/python-modules/neoteroi-mkdocs/default.nix
index 76b62a721fce..08e2bb45fab1 100644
--- a/pkgs/development/python-modules/neoteroi-mkdocs/default.nix
+++ b/pkgs/development/python-modules/neoteroi-mkdocs/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "neoteroi-mkdocs";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Neoteroi";
     repo = "mkdocs-plugins";
     tag = "v${version}";
-    hash = "sha256-qizF1Y3BUyr0ekoATJVa62q7gvpbMW3fIKViov2tFTI=";
+    hash = "sha256-EbhkhcH8sGxiwimg9dfmSSOJR7DYw7nfS3m1HUSH0vg=";
   };
 
   buildInputs = [ hatchling ];
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/Neoteroi/mkdocs-plugins";
     description = "Plugins for MkDocs";
-    changelog = "https://github.com/Neoteroi/mkdocs-plugins/releases/v${version}";
+    changelog = "https://github.com/Neoteroi/mkdocs-plugins/releases/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [
       aldoborrero
