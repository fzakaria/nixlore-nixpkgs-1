From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.mrjob: depends on standard-pipes
Date: Fri, 17 Jan 2025 22:57:26 +0000
Message-ID: <374665.patch.eac6cd05b23e@nixpkgs.nixlore.dev>
In-Reply-To: <374665@nixpkgs.nixlore.dev>
References: <374665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374665/commits/eac6cd05b23e8cb6a7d7c152076604beea786593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mrjob/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mrjob/default.nix b/pkgs/development/python-modules/mrjob/default.nix
index eff03dc9e076..1fd83fe21a89 100644
--- a/pkgs/development/python-modules/mrjob/default.nix
+++ b/pkgs/development/python-modules/mrjob/default.nix
@@ -10,6 +10,7 @@
   # propagates
   distutils,
   pyyaml,
+  standard-pipes,
 
   # optionals
   boto3,
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   dependencies = [
     distutils
     pyyaml
+    standard-pipes
   ];
 
   optional-dependencies = {
