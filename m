From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.nexusformat: 1.0.7 -> 1.0.8
Date: Tue, 01 Apr 2025 12:03:04 +0000
Message-ID: <395156.patch.0ea5a5d1c553@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/0ea5a5d1c5531fbe6281f3be41a0ad1c053bb16e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nexpy/nexusformat/releases/tag/v1.0.8

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/nexusformat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index ae685948c3a0..e0bdb75a6365 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "nexusformat";
-  version = "1.0.7";
+  version = "1.0.8";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SSS6LTOdqLTHNGpBRO7UELF9qJb/sG8EwrE/azxk7wM=";
+    hash = "sha256-zsIOnWgMbUaJl3tHnpQiF3+Qy48dwKDAvFlg6z8hW/M=";
   };
 
   build-system = [
