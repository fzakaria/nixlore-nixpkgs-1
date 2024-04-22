From: "Daviddcc" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix : No module named 'pkg_resources'
Date: Mon, 22 Apr 2024 10:15:57 +0000
Message-ID: <305964.patch.a998d61bb4c7@nixpkgs.nixlore.dev>
In-Reply-To: <305964@nixpkgs.nixlore.dev>
References: <305964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305964/commits/a998d61bb4c718e488b1e415c74836d547a1aa34
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypiserver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index 83cf132ed5c6..6a032ea9350f 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pip
+    setuptools
   ];
 
   passthru.optional-dependencies = {
