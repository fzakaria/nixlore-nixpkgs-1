From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.pyopenssl: 24.2.1 -> 24.3.0
Date: Tue, 03 Dec 2024 20:36:18 +0000
Message-ID: <361548.patch.4700074d7d3a@nixpkgs.nixlore.dev>
In-Reply-To: <361548@nixpkgs.nixlore.dev>
References: <361548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361548/commits/4700074d7d3acfa80840db9c12793de86ae9f9d7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyca/pyopenssl/blob/24.3.0/CHANGELOG.rst
---
 pkgs/development/python-modules/pyopenssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index 4d9ecb6152c2..ecb51cbebdda 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pyopenssl";
-  version = "24.2.1";
+  version = "24.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "pyopenssl";
     rev = "refs/tags/${version}";
-    hash = "sha256-/TQnDWdycN4hQ7ZGvBhMJEZVafmL+0wy9eJ8hC6rfio=";
+    hash = "sha256-otK7Y7Kb/l3QOErhAcuDHB/CKG9l1vH2BTnOieAWNc0=";
   };
 
   outputs = [
