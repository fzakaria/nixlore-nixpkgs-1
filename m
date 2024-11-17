From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.readchar: 4.2.0 -> 4.2.1
Date: Sun, 17 Nov 2024 22:33:21 +0000
Message-ID: <356823.patch.acae8e9cc9bd@nixpkgs.nixlore.dev>
In-Reply-To: <356823@nixpkgs.nixlore.dev>
References: <356823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356823/commits/acae8e9cc9bd65e99a4796c8ec4d4061235fe98d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/readchar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/readchar/default.nix b/pkgs/development/python-modules/readchar/default.nix
index 29c4f5d0bd2d..ada2890edd82 100644
--- a/pkgs/development/python-modules/readchar/default.nix
+++ b/pkgs/development/python-modules/readchar/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "readchar";
-  version = "4.2.0";
+  version = "4.2.1";
   pyproject = true;
 
   # Don't use wheels on PyPI
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "magmax";
     repo = "python-${pname}";
     rev = "refs/tags/v${version}";
-    hash = "sha256-xha3bGuDYt4gLcK3x62ym+zCAQVyZjlV1HyKh8kHe64=";
+    hash = "sha256-r+dKGv0a7AU+Ef94AGCCJLQolLqTTxaNmqRQYkxk15s=";
   };
 
   postPatch = ''
