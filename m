From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-ocsf-models: 0.2.0 -> 0.3.0
Date: Thu, 06 Feb 2025 07:53:00 +0000
Message-ID: <379781.patch.f15e183478e7@nixpkgs.nixlore.dev>
In-Reply-To: <379781@nixpkgs.nixlore.dev>
References: <379781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379781/commits/f15e183478e7120c2774717c1258a9bfffd0ac6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/py-ocsf-models/compare/refs/tags/0.2.0...0.3.0

Changelog: https://github.com/prowler-cloud/py-ocsf-models/releases/tag/0.3.0
---
 pkgs/development/python-modules/py-ocsf-models/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-ocsf-models/default.nix b/pkgs/development/python-modules/py-ocsf-models/default.nix
index 9a1192f397d5..020b69ea24e5 100644
--- a/pkgs/development/python-modules/py-ocsf-models/default.nix
+++ b/pkgs/development/python-modules/py-ocsf-models/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "py-ocsf-models";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "prowler-cloud";
     repo = "py-ocsf-models";
     tag = version;
-    hash = "sha256-cFtWPO78KRh7IY+ePTzXpLPbZm+EtNvuJkhZZzKKjaA=";
+    hash = "sha256-lnUOSfmGt54PdlRJg4ylNv2Mq3YeoMQab6OaUWFtDL8=";
   };
 
   pythonRelaxDeps = true;
