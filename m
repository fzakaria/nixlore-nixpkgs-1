From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python312Packages.spsdk: relax cryptography constraint
Date: Mon, 12 Aug 2024 21:35:39 +0000
Message-ID: <334241.patch.4dcefc1d28c3@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/4dcefc1d28c31541b0fdcccd1c11911870de8a8f
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index 3cdfc65811fe..26dfd177e285 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -49,6 +49,7 @@ buildPythonPackage rec {
   build-system = [ setuptools-scm ];
 
   pythonRelaxDeps = [
+    "cryptography"
     "requests"
     "packaging"
     "typing-extensions"
