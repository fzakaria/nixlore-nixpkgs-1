From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sendgrid: 6.11.0 -> 6.12.0
Date: Tue, 06 May 2025 09:09:16 +0000
Message-ID: <404593.patch.ab18ebdf6112@nixpkgs.nixlore.dev>
In-Reply-To: <404593@nixpkgs.nixlore.dev>
References: <404593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404593/commits/ab18ebdf611211be3b74db662def3c11e9a89359
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sendgrid/sendgrid-python/compare/refs/tags/6.11.0...refs/tags/6.12.0

Changelog: https://github.com/sendgrid/sendgrid-python/blob/6.12.0/CHANGELOG.md
---
 pkgs/development/python-modules/sendgrid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
index bed2259662e4..c1fd9ba3df60 100644
--- a/pkgs/development/python-modules/sendgrid/default.nix
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "sendgrid";
-  version = "6.11.0";
+  version = "6.12.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = pname;
     repo = "sendgrid-python";
     tag = version;
-    hash = "sha256-wcQLdU80pcyEplzL8lnehtToqYiTrX1n5TjmK5zturE=";
+    hash = "sha256-+1Tkue09C2qqCqN8lbseo2MzVbx+qDE/M/3r3Q6EXYE=";
   };
 
   propagatedBuildInputs = [
