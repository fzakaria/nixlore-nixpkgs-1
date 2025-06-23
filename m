From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.jwt: 1.3.1 -> 1.4.0
Date: Mon, 23 Jun 2025 13:50:52 +0000
Message-ID: <419270.patch.c79710eb5b27@nixpkgs.nixlore.dev>
In-Reply-To: <419270@nixpkgs.nixlore.dev>
References: <419270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419270/commits/c79710eb5b275c08a637af55ce4dc2595f2984de
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jwt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jwt/default.nix b/pkgs/development/python-modules/jwt/default.nix
index 2da80c7e183c..8f2b623ccca6 100644
--- a/pkgs/development/python-modules/jwt/default.nix
+++ b/pkgs/development/python-modules/jwt/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "jwt";
-  version = "1.3.1";
+  version = "1.4.0";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
@@ -19,8 +19,8 @@ buildPythonPackage rec {
     inherit version;
     owner = "GehirnInc";
     repo = "python-jwt";
-    rev = "v${version}";
-    hash = "sha256-N1J8yBVX/O+92cRp+q2gA2cFsd+C7JjUR9jo0VGoINg=";
+    tag = "v${version}";
+    hash = "sha256-Cv64SmhkETm8mx1Kj5u0WZpCPjPNvC+KS6/XaMzxCho=";
   };
 
   postPatch = ''
