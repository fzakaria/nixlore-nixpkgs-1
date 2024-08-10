From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flask-restful: remove unused nose argument
Date: Sat, 10 Aug 2024 02:00:10 +0000
Message-ID: <333579.patch.6461ca79df81@nixpkgs.nixlore.dev>
In-Reply-To: <333579@nixpkgs.nixlore.dev>
References: <333579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333579/commits/6461ca79df813081cebfeb4c1f39a3229f2e771b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-restful/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-restful/default.nix b/pkgs/development/python-modules/flask-restful/default.nix
index fff1e2492f5b..ca27a3292c05 100644
--- a/pkgs/development/python-modules/flask-restful/default.nix
+++ b/pkgs/development/python-modules/flask-restful/default.nix
@@ -7,7 +7,6 @@
   flask,
   fetchpatch2,
   mock,
-  nose,
   pytestCheckHook,
   pythonOlder,
   pytz,
@@ -51,7 +50,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     blinker
     mock
-    nose
     pytestCheckHook
   ];
 
