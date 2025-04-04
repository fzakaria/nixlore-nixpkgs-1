From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drivelib: add google-auth and oauth2client to dependencies
Date: Fri, 04 Apr 2025 09:15:47 +0000
Message-ID: <395970.patch.379b72083275@nixpkgs.nixlore.dev>
In-Reply-To: <395970@nixpkgs.nixlore.dev>
References: <395970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395970/commits/379b72083275725e62c778fbaab85246e4e1fae8
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drivelib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/drivelib/default.nix b/pkgs/development/python-modules/drivelib/default.nix
index 0135ca72954c..1f4c5fb93415 100644
--- a/pkgs/development/python-modules/drivelib/default.nix
+++ b/pkgs/development/python-modules/drivelib/default.nix
@@ -4,8 +4,10 @@
   expiringdict,
   fetchPypi,
   google-api-python-client,
+  google-auth,
   google-auth-httplib2,
   google-auth-oauthlib,
+  oauth2client,
   pythonOlder,
   setuptools,
   versioneer,
@@ -36,8 +38,10 @@ buildPythonPackage rec {
   dependencies = [
     expiringdict
     google-api-python-client
+    google-auth
     google-auth-httplib2
     google-auth-oauthlib
+    oauth2client
   ];
 
   # Tests depend on a google auth token
