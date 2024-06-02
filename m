From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] gaphor: 2.8.2 -> 2.26.0 Import should be for package name
Date: Sun, 02 Jun 2024 14:59:52 +0000
Message-ID: <316688.patch.62f735b8e168@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/62f735b8e1682215a5bc61ee79ba387b15bbf60e
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/better-exceptions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
index 64519b619ed6..06b5ea5acba5 100644
--- a/pkgs/development/python-modules/better-exceptions/default.nix
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonImportsCheck = [ "better-exceptions" ];
+  pythonImportsCheck = [ "better_exceptions" ];
 
   # As noted by @WolfangAukang, some check files need to be disabled because of various errors, same with some tests.
   # After disabling and running the build, no tests are collected.
