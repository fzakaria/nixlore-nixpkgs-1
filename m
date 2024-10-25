From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aioairzone-cloud: 0.6.7 -> 0.6.8
Date: Fri, 25 Oct 2024 22:19:21 +0000
Message-ID: <351282.patch.eb54466be225@nixpkgs.nixlore.dev>
In-Reply-To: <351282@nixpkgs.nixlore.dev>
References: <351282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351282/commits/eb54466be22573c34a54ef10d99b493f0028a771
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/aioairzone-cloud/compare/refs/tags/0.6.7...0.6.8

Changelog: https://github.com/Noltari/aioairzone-cloud/releases/tag/0.6.8
---
 pkgs/development/python-modules/aioairzone-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone-cloud/default.nix b/pkgs/development/python-modules/aioairzone-cloud/default.nix
index 5e5499e2bcaa..cf33a58f8114 100644
--- a/pkgs/development/python-modules/aioairzone-cloud/default.nix
+++ b/pkgs/development/python-modules/aioairzone-cloud/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "aioairzone-cloud";
-  version = "0.6.7";
+  version = "0.6.8";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "Noltari";
     repo = "aioairzone-cloud";
     rev = "refs/tags/${version}";
-    hash = "sha256-6M80Qm5stk3wsZ55wcrJc8Y/TDd5zLWwiOhKj+5FQHs=";
+    hash = "sha256-vjN1xImbeFm/0kvwtVIp5Bs5/fB4no4DW+fRUxF1C34=";
   };
 
   build-system = [ setuptools ];
