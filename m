From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.phx-class-registry: 4.1.0 -> 5.0.0
Date: Sun, 08 Sep 2024 02:18:48 +0000
Message-ID: <340420.patch.a9c1dd2ac8bb@nixpkgs.nixlore.dev>
In-Reply-To: <340420@nixpkgs.nixlore.dev>
References: <340420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340420/commits/a9c1dd2ac8bbe6b11ff0bfd4e75909ac9dd46a06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/phx-class-registry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index 8843e0039ad8..bb38bdb2a118 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "class-registry";
-  version = "4.1.0";
+  version = "5.0.0";
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "todofixthis";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-kJbyUzyklVSvW6bBxTTTrY+WhfcV0GUf/+Pzyv+7sEA=";
+    hash = "sha256-E2gKRpTATRjM8Rj0XYwiIyHAgDBUGUo0B2WyDNaeCtY=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
