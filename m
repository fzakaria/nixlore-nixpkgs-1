From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.asteval: 0.9.31 -> 0.9.32
Date: Sat, 20 Apr 2024 10:26:26 +0000
Message-ID: <305517.patch.db1732a6af7f@nixpkgs.nixlore.dev>
In-Reply-To: <305517@nixpkgs.nixlore.dev>
References: <305517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305517/commits/db1732a6af7f7cf87c307d32c6577b45eb95fc65
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lmfit/asteval/compare/refs/tags/0.9.31...0.9.32

Changelog: https://github.com/lmfit/asteval/releases/tag/0.9.32
---
 pkgs/development/python-modules/asteval/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asteval/default.nix b/pkgs/development/python-modules/asteval/default.nix
index e9cec51c3728..866f6f378d51 100644
--- a/pkgs/development/python-modules/asteval/default.nix
+++ b/pkgs/development/python-modules/asteval/default.nix
@@ -8,16 +8,16 @@
 
 buildPythonPackage rec {
   pname = "asteval";
-  version = "0.9.31";
+  version = "0.9.32";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "lmfit";
     repo = "asteval";
     rev = "refs/tags/${version}";
-    hash = "sha256-XIRDm/loZOOPQ7UO/XAo86TzhtHHRrnWFU7MNI4f1vM=";
+    hash = "sha256-3eML5lEKEUlp3Fwdgvk31an83x8no5ichskKvzYJDsE=";
   };
 
   postPatch = ''
