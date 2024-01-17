From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.django-q: add missing setuptools dep
Date: Wed, 17 Jan 2024 01:27:47 +0000
Message-ID: <281435.patch.f5207ba6a340@nixpkgs.nixlore.dev>
In-Reply-To: <281435@nixpkgs.nixlore.dev>
References: <281435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281435/commits/f5207ba6a3407e2029dff70b9fa7b60fc9d7851c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-q/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-q/default.nix b/pkgs/development/python-modules/django-q/default.nix
index c6f9ec3bb53c..7ce4d4b6b7d9 100644
--- a/pkgs/development/python-modules/django-q/default.nix
+++ b/pkgs/development/python-modules/django-q/default.nix
@@ -16,6 +16,7 @@
 , pytestCheckHook
 , pythonOlder
 , redis
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -40,6 +41,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    setuptools
   ];
 
   propagatedBuildInputs = [
