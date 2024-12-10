From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.craft-parts: 2.1.3 -> 2.1.4
Date: Tue, 10 Dec 2024 17:46:30 +0000
Message-ID: <363994.patch.778e494d9eb1@nixpkgs.nixlore.dev>
In-Reply-To: <363994@nixpkgs.nixlore.dev>
References: <363994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363994/commits/778e494d9eb13e5e9270181ffb46c11ba3ff5258
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/craft-parts/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index 2edba40f9465..bececc2a50de 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -9,7 +9,6 @@
   pyyaml,
   requests,
   requests-unixsocket,
-  urllib3,
   pytestCheckHook,
   pytest-check,
   pytest-mock,
@@ -25,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "craft-parts";
-  version = "2.1.3";
+  version = "2.1.4";
 
   pyproject = true;
 
@@ -33,7 +32,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-parts";
     rev = "refs/tags/${version}";
-    hash = "sha256-ouvl4mIDIWHWp84E1I41g/XnP22kCV55CqsVLit5yb4=";
+    hash = "sha256-z0Om1/0Y6fDFHXB0GKFelmYwNwTH7loTtRjXtmjsjkY=";
   };
 
   patches = [ ./bash-path.patch ];
@@ -53,7 +52,6 @@ buildPythonPackage rec {
     pyyaml
     requests
     requests-unixsocket
-    urllib3
   ];
 
   pythonImportsCheck = [ "craft_parts" ];
