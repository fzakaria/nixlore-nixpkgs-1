From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyplaato: 0.0.18 -> 0.0.19
Date: Sat, 16 Nov 2024 10:33:21 +0000
Message-ID: <356437.patch.f6a0a258c799@nixpkgs.nixlore.dev>
In-Reply-To: <356437@nixpkgs.nixlore.dev>
References: <356437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356437/commits/f6a0a258c7990aeaae4b4a1458a6822295a8fa77
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyplaato/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyplaato/default.nix b/pkgs/development/python-modules/pyplaato/default.nix
index a2457396a9ad..35a3136c9edc 100644
--- a/pkgs/development/python-modules/pyplaato/default.nix
+++ b/pkgs/development/python-modules/pyplaato/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyplaato";
-  version = "0.0.18";
+  version = "0.0.19";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HZF3Yxb/dTQSVzTkdAbfeD1Zyf8jFHoF3nt6OcdCnAM=";
+    hash = "sha256-hu45sofG7QiWZVCE1JrZZMBXWmQ/v0sK8QJlN+VBe+U=";
   };
 
   propagatedBuildInputs = [
