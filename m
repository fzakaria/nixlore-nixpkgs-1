From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/61] python313Packages.aiodiscover: 2.2.0 -> 2.6.1
Date: Sun, 02 Mar 2025 20:03:25 +0000
Message-ID: <386461.patch.8033eebe36fc@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/8033eebe36fc6a3fe507d6ea9145f8ab86d777e1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: Bluetooth-Devices/aiodiscover@refs/tags/v2.2.0...v2.6.1

Changelog: https://github.com/bdraco/aiodiscover/releases/tag/v2.6.1
---
 pkgs/development/python-modules/aiodiscover/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiodiscover/default.nix b/pkgs/development/python-modules/aiodiscover/default.nix
index 4c2e2d5f47eb..b3155fb04232 100644
--- a/pkgs/development/python-modules/aiodiscover/default.nix
+++ b/pkgs/development/python-modules/aiodiscover/default.nix
@@ -18,16 +18,16 @@
 
 buildPythonPackage rec {
   pname = "aiodiscover";
-  version = "2.2.0";
+  version = "2.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "aiodiscover";
     tag = "v${version}";
-    hash = "sha256-A12YeNIm9Pv4zpzaejTk8VvLzKLHxZV2EzVpchLX1k8=";
+    hash = "sha256-dgmRgokHDw0ooxD8Ksxb8QKeAdUhYj/WO85EC57MeNg=";
   };
 
   build-system = [ poetry-core ];
