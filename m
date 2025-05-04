From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.atlassian-python-api: 3.41.21 -> 4.0.4
Date: Sun, 04 May 2025 13:25:37 +0000
Message-ID: <404118.patch.75d912f07c95@nixpkgs.nixlore.dev>
In-Reply-To: <404118@nixpkgs.nixlore.dev>
References: <404118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404118/commits/75d912f07c956617fb9e31dc3484f45e1c77259f
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atlassian-python-api/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atlassian-python-api/default.nix b/pkgs/development/python-modules/atlassian-python-api/default.nix
index a59a996f52ee..5f1192f21c1a 100644
--- a/pkgs/development/python-modules/atlassian-python-api/default.nix
+++ b/pkgs/development/python-modules/atlassian-python-api/default.nix
@@ -11,13 +11,14 @@
   requests-kerberos,
   requests-oauthlib,
   six,
+  typing-extensions,
   pytestCheckHook,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "atlassian-python-api";
-  version = "3.41.21";
+  version = "4.0.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -26,7 +27,7 @@ buildPythonPackage rec {
     owner = "atlassian-api";
     repo = "atlassian-python-api";
     tag = version;
-    hash = "sha256-m8B6t9tTlef8cdsh/wnsc0iyNLsB0RYjUhq/bA9MeII=";
+    hash = "sha256-iF4gjF/5QbdjJKCWMdElc+gdIy2+D7TV6gpoPZsTv14=";
   };
 
   dependencies = [
@@ -39,6 +40,7 @@ buildPythonPackage rec {
     requests-kerberos
     requests-oauthlib
     six
+    typing-extensions
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
