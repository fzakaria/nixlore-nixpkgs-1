From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.parallel-ssh: 2.13.0 -> 2.14.0
Date: Wed, 12 Feb 2025 21:14:22 +0000
Message-ID: <381547.patch.d38afbcf6015@nixpkgs.nixlore.dev>
In-Reply-To: <381547@nixpkgs.nixlore.dev>
References: <381547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381547/commits/d38afbcf6015b672d57c800f32a335eaf1fdca1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parallel-ssh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/parallel-ssh/default.nix b/pkgs/development/python-modules/parallel-ssh/default.nix
index 107d5548d9cf..cf73fe716fb8 100644
--- a/pkgs/development/python-modules/parallel-ssh/default.nix
+++ b/pkgs/development/python-modules/parallel-ssh/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "parallel-ssh";
-  version = "2.13.0";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "ParallelSSH";
     repo = "parallel-ssh";
     tag = version;
-    hash = "sha256-J/rwlJ9BOcENngIVz5cU+uA34hEEw7QsgsPnpNbbZbk=";
+    hash = "sha256-TeNQitaNVbK96Aui8OcKin2sHpF8VlMQmb5ODT2lQh4=";
   };
 
   build-system = [
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Asynchronous parallel SSH client library";
     homepage = "https://github.com/ParallelSSH/parallel-ssh";
-    changelog = "https://github.com/ParallelSSH/parallel-ssh/blob/${version}/Changelog.rst";
+    changelog = "https://github.com/ParallelSSH/parallel-ssh/blob/${src.tag}/Changelog.rst";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ infinidoge ];
   };
