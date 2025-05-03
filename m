From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.norfair: 2.2.0 -> 2.3.0
Date: Sat, 03 May 2025 22:46:24 +0000
Message-ID: <404017.patch.9a14f59c2444@nixpkgs.nixlore.dev>
In-Reply-To: <404017@nixpkgs.nixlore.dev>
References: <404017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404017/commits/9a14f59c2444050cd0b51fef90556b6a465b3277
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/norfair/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/norfair/default.nix b/pkgs/development/python-modules/norfair/default.nix
index 7624e396b9de..59b915746344 100644
--- a/pkgs/development/python-modules/norfair/default.nix
+++ b/pkgs/development/python-modules/norfair/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "norfair";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tryolabs";
     repo = "norfair";
-    rev = "v${version}";
-    hash = "sha256-aKB5TYSLW7FOXIy9u2hK7px6eEmIQdKPrhChKaU1uYs=";
+    tag = "v${version}";
+    hash = "sha256-3a9Z4mbmqmSnOD69RAcKSX6N7vdDU5F/xgsEURnzIR0=";
   };
 
   build-system = [ poetry-core ];
@@ -51,7 +51,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Lightweight Python library for adding real-time multi-object tracking to any detector";
-    changelog = "https://github.com/tryolabs/norfair/releases/tag/v${version}";
+    changelog = "https://github.com/tryolabs/norfair/releases/tag/${src.tag}";
     homepage = "https://github.com/tryolabs/norfair";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fleaz ];
