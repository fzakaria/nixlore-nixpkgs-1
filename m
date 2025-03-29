From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.finetuning-scheduler: 2.5.0 -> 2.5.1
Date: Sat, 29 Mar 2025 00:17:19 +0000
Message-ID: <394144.patch.180241ac2669@nixpkgs.nixlore.dev>
In-Reply-To: <394144@nixpkgs.nixlore.dev>
References: <394144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394144/commits/180241ac26698795560c9d59e2bd5c2033b14a51
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speediedan/finetuning-scheduler/compare/refs/tags/v2.5.0...v2.5.1

Changelog: https://github.com/speediedan/finetuning-scheduler/blob/v2.5.1/CHANGELOG.md
---
 .../python-modules/finetuning-scheduler/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index c0993799ae9d..ce1d1f858a30 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "finetuning-scheduler";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "speediedan";
     repo = "finetuning-scheduler";
     tag = "v${version}";
-    hash = "sha256-neeSATQwAaYN1QGBUXphqqJp9lP3HG2OH4aLdt1cOho=";
+    hash = "sha256-+jt+if9aAbEd2XDMC7RpZmJpm4VUEZMt5xoLOP/esMg=";
   };
 
   build-system = [ setuptools ];
@@ -68,7 +68,7 @@ buildPythonPackage rec {
   meta = {
     description = "PyTorch Lightning extension for foundation model experimentation with flexible fine-tuning schedules";
     homepage = "https://finetuning-scheduler.readthedocs.io";
-    changelog = "https://github.com/speediedan/finetuning-scheduler/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/speediedan/finetuning-scheduler/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
     badPlatforms = [
