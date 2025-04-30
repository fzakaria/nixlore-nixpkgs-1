From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-markdownx: 4.0.7 -> 4.0.9
Date: Wed, 30 Apr 2025 09:50:04 +0000
Message-ID: <403010.patch.497ff532d2ba@nixpkgs.nixlore.dev>
In-Reply-To: <403010@nixpkgs.nixlore.dev>
References: <403010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403010/commits/497ff532d2ba9a5ebbcbf850b342f06245ff2dc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-markdownx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-markdownx/default.nix b/pkgs/development/python-modules/django-markdownx/default.nix
index 5203c067e0bf..ad967e5dc014 100644
--- a/pkgs/development/python-modules/django-markdownx/default.nix
+++ b/pkgs/development/python-modules/django-markdownx/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "django-markdownx";
-  version = "4.0.7";
+  version = "4.0.9";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "neutronX";
     repo = "django-markdownx";
     tag = "v${version}";
-    hash = "sha256-FZPUlogVd3FMGeH1vfKHA3tXVps0ET+UCQJflpiV2lE=";
+    hash = "sha256-il9bXi8URq7mQMCyKl5ikHT4nH2R9ixMDHSpH8gfnVU=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Comprehensive Markdown plugin built for Django";
     homepage = "https://github.com/neutronX/django-markdownx/";
-    changelog = "https://github.com/neutronX/django-markdownx/releases/tag/v${version}";
+    changelog = "https://github.com/neutronX/django-markdownx/releases/tag/${src.tag}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ derdennisop ];
   };
