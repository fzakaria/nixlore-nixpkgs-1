From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] gaphor: 2.8.2 -> 2.26.0 Fix typo
Date: Sun, 02 Jun 2024 14:59:50 +0000
Message-ID: <316688.patch.350a44186ded@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/350a44186ded9081be12039f67d8c697331c46cf
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/better-exceptions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
index a522ccc7ac70..649bcf721fc1 100644
--- a/pkgs/development/python-modules/better-exceptions/default.nix
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonImportsCheck = [ "better-exceptions" ]
+  pythonImportsCheck = [ "better-exceptions" ];
 
   # As noted by @WolfangAukang, some check files need to be disabled because of various errors, same with some tests.
   # After disabling and running the build, no tests are collected.
