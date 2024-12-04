From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.argos-translate-files: 1.1.4 -> 1.2.0
Date: Wed, 04 Dec 2024 07:05:31 +0000
Message-ID: <361677.patch.36a29f37f265@nixpkgs.nixlore.dev>
In-Reply-To: <361677@nixpkgs.nixlore.dev>
References: <361677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361677/commits/36a29f37f265093803aca2fb17e6b1fe5b78b4bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/argos-translate-files/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/argos-translate-files/default.nix b/pkgs/development/python-modules/argos-translate-files/default.nix
index 86d269ce76a2..be863989ac97 100644
--- a/pkgs/development/python-modules/argos-translate-files/default.nix
+++ b/pkgs/development/python-modules/argos-translate-files/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "argos-translate-files";
-  version = "1.1.4";
+  version = "1.2.0";
 
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YSTqqd+Kv2QVlAjA0lf4IRx7rJ1DmvB0JIReBv3yZcM=";
+    hash = "sha256-vIwZ2jdrBXtz6gG+Zfgqq6HVfdzmQf7nLqCDaQZT4js=";
   };
 
   propagatedBuildInputs = [
