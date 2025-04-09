From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.celery-batches: 0.9 -> 0.10
Date: Wed, 09 Apr 2025 08:23:51 +0000
Message-ID: <397306.patch.a2b361d7e891@nixpkgs.nixlore.dev>
In-Reply-To: <397306@nixpkgs.nixlore.dev>
References: <397306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397306/commits/a2b361d7e8914b711cfa34c698b17cddd789d346
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery-batches/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/celery-batches/default.nix b/pkgs/development/python-modules/celery-batches/default.nix
index aeb6d86fd75c..7a6893fc0749 100644
--- a/pkgs/development/python-modules/celery-batches/default.nix
+++ b/pkgs/development/python-modules/celery-batches/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "celery-batches";
-  version = "0.9";
+  version = "0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clokep";
     repo = "celery-batches";
     tag = "v${version}";
-    hash = "sha256-w7k8VPtJf9VRB8lJC/ENk3kIMPITd+qRIXm1KrCktgc=";
+    hash = "sha256-9RpM2aC3F88fJBoW8FDd6IN8KlZN+6ESrZFak9j0eNk=";
   };
 
   build-system = [ setuptools ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = {
     description = "Allows processing of multiple Celery task requests together";
     homepage = "https://github.com/clokep/celery-batches";
-    changelog = "https://github.com/clokep/celery-batches/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/clokep/celery-batches/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ defelo ];
   };
