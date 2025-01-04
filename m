From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keba-kecontact: 4.2.1 -> 4.3.0
Date: Sat, 04 Jan 2025 21:40:50 +0000
Message-ID: <370980.patch.aa94e5e2c8ef@nixpkgs.nixlore.dev>
In-Reply-To: <370980@nixpkgs.nixlore.dev>
References: <370980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370980/commits/aa94e5e2c8efeab2217fc2338f687670480c751a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dannerph/keba-kecontact/compare/refs/tags/4.2.1...4.3.0

Changelog: https://github.com/dannerph/keba-kecontact/releases/tag/4.3.0
---
 pkgs/development/python-modules/keba-kecontact/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keba-kecontact/default.nix b/pkgs/development/python-modules/keba-kecontact/default.nix
index 6fabe34185ae..261f46f59756 100644
--- a/pkgs/development/python-modules/keba-kecontact/default.nix
+++ b/pkgs/development/python-modules/keba-kecontact/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "keba-kecontact";
-  version = "4.2.1";
+  version = "4.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "dannerph";
     repo = "keba-kecontact";
     tag = version;
-    hash = "sha256-2XWZt9H+1m4TX0C3cjEIlkrXp6BSArUsbLi+VKGDqhE=";
+    hash = "sha256-gIqHo+J/I4vqJCs/r3ZHo3kChefTRqpVmdw3r3y3Hzk=";
   };
 
   build-system = [ hatchling ];
