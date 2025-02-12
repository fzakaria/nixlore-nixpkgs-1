From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ssh2-python: 1.1.2 -> 1.1.2.post1
Date: Wed, 12 Feb 2025 21:20:42 +0000
Message-ID: <381548.patch.9b55ba2caad8@nixpkgs.nixlore.dev>
In-Reply-To: <381548@nixpkgs.nixlore.dev>
References: <381548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381548/commits/9b55ba2caad82598a3fde2dec1422776005b7cdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssh2-python/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ssh2-python/default.nix b/pkgs/development/python-modules/ssh2-python/default.nix
index 275e0250810e..341f08480241 100644
--- a/pkgs/development/python-modules/ssh2-python/default.nix
+++ b/pkgs/development/python-modules/ssh2-python/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "ssh2-python";
-  version = "1.1.2";
+  version = "1.1.2.post1";
 
   src = fetchFromGitHub {
     owner = "ParallelSSH";
     repo = "ssh2-python";
     tag = version;
-    hash = "sha256-nNMe7BTHI4O9Ueyq2YxtHat4BrrtiWGFkKHwUu/NtkM=";
+    hash = "sha256-LHIj0lSAMJ+tUvIyMl0xT/i0N4U+HbiiD62WIXzboMU=";
   };
 
   build-system = [ setuptools ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings for libssh2 C library";
     homepage = "https://github.com/ParallelSSH/ssh2-python";
-    changelog = "https://github.com/ParallelSSH/ssh2-python/blob/${version}/Changelog.rst";
+    changelog = "https://github.com/ParallelSSH/ssh2-python/blob/${src.tag}/Changelog.rst";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ infinidoge ];
   };
