From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python312Packages.libagent: provide backports-shutil-which
Date: Mon, 27 Jan 2025 09:04:08 +0000
Message-ID: <377253.patch.358f6053e1b5@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/358f6053e1b5690142bba011e96ba77ac3f67dfa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libagent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
index f46da3435892..aa83a42d08aa 100644
--- a/pkgs/development/python-modules/libagent/default.nix
+++ b/pkgs/development/python-modules/libagent/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  backports-shutil-which,
   bech32,
   buildPythonPackage,
   setuptools,
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   pythonRemoveDeps = [ "backports.shutil-which" ];
 
   dependencies = [
+    backports-shutil-which
     unidecode
     configargparse
     python-daemon
