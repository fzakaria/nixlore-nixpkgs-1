From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.routeros-api: 0.18.1 -> 0.21.0
Date: Sun, 23 Mar 2025 20:10:17 +0000
Message-ID: <392499.patch.59c75047ba86@nixpkgs.nixlore.dev>
In-Reply-To: <392499@nixpkgs.nixlore.dev>
References: <392499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392499/commits/59c75047ba86c555cb29e510f04c0c192201191a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/socialwifi/routeros-api/compare/refs/tags/0.18.1...0.21.0

Changelog: https://github.com/socialwifi/RouterOS-api/blob/0.21.0/CHANGELOG.md
---
 pkgs/development/python-modules/routeros-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/routeros-api/default.nix b/pkgs/development/python-modules/routeros-api/default.nix
index 99bc0d1e4e0b..7d724a70bb2a 100644
--- a/pkgs/development/python-modules/routeros-api/default.nix
+++ b/pkgs/development/python-modules/routeros-api/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "routeros-api";
-  version = "0.18.1";
+  version = "0.21.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "socialwifi";
     repo = "routeros-api";
     tag = version;
-    hash = "sha256-6IpoByG3YhHh2dPS18ufaoI1vzTZBsZa9WNHS/fImrg=";
+    hash = "sha256-1g37fDB+/6bVwgtgE1YzGnUpDaLEfwDpQWoqjHgeeqk=";
   };
 
   build-system = [ setuptools ];
