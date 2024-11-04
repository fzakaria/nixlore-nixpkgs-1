From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.charset-normalizer: 3.3.2 -> 3.4.0
Date: Mon, 04 Nov 2024 19:14:23 +0000
Message-ID: <353687.patch.ef8ec3e69b18@nixpkgs.nixlore.dev>
In-Reply-To: <353687@nixpkgs.nixlore.dev>
References: <353687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353687/commits/ef8ec3e69b183e25c0286811fb1cbf472e38a372
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Ousret/charset_normalizer/compare/refs/tags/3.3.2...3.4.0

Changelog: https://github.com/Ousret/charset_normalizer/blob/3.4.0/CHANGELOG.md
---
 .../development/python-modules/charset-normalizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 90abf29a7df7..f5fba37ba342 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "charset-normalizer";
-  version = "3.3.2";
+  version = "3.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.5";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "Ousret";
     repo = "charset_normalizer";
     rev = "refs/tags/${version}";
-    hash = "sha256-T9lnlS05Ogb2eLLHYWFnjBtRaB/OBqGWHQ/2WLunrNY=";
+    hash = "sha256-de6rg/e9RPfuO44+/Uipad75YqZQrnqiSPopfBNOFP8=";
   };
 
   postPatch = ''
