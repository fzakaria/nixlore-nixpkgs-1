From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] python3Packages.pyopenssl: 26.4.0 -> 26.5.1
Date: Thu, 10 Dec 2026 21:06:03 +0000
Message-ID: <600497.patch.90f399e0f614@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/90f399e0f614f51e83ed85ccda2492b80ebe9a3b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210603.GrcJYfOTxQIp9-QWeqSySjhWlPByty9IRfqtnS2i88I@z>

changelog: https://github.com/pyca/pyopenssl/blob/26.5.1/CHANGELOG.rst
diff: https://github.com/pyca/pyopenssl/compare/26.4.0...26.5.1
---
 pkgs/development/python-modules/pyopenssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index d5ea67b40864..ad6fa7f34498 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pyopenssl";
-  version = "26.4.0";
+  version = "26.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "pyopenssl";
     tag = version;
-    hash = "sha256-ZWlY/dnOs5bDt7VSM6Juyr/I34WHSu2UemvzGmrDfio=";
+    hash = "sha256-hVlVeNZD8V6hJTJ4JPhIKZHr5x73PcPHBzL8g5yb6FE=";
   };
 
   outputs = [
