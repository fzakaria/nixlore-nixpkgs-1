From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.subarulink: 0.7.13 -> 0.7.14
Date: Tue, 08 Jul 2025 18:50:35 +0000
Message-ID: <423560.patch.79d411387e1b@nixpkgs.nixlore.dev>
In-Reply-To: <423560@nixpkgs.nixlore.dev>
References: <423560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423560/commits/79d411387e1bdb66dc79ae54e93a6f9d9ae9b00f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/G-Two/subarulink/compare/refs/tags/v0.7.13...refs/tags/v0.7.14

Changelog: https://github.com/G-Two/subarulink/releases/tag/v0.7.14
---
 pkgs/development/python-modules/subarulink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
index fc0e7c9d8ece..f3cc6894c09d 100644
--- a/pkgs/development/python-modules/subarulink/default.nix
+++ b/pkgs/development/python-modules/subarulink/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "subarulink";
-  version = "0.7.13";
+  version = "0.7.14";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "G-Two";
     repo = "subarulink";
     tag = "v${version}";
-    hash = "sha256-R6d9BaQDFSobiIsbI1I/eUaJt0VUU2ELdWU9xDyhuFc=";
+    hash = "sha256-iZWDi7vT1AQI7WbGOQZw2gE+3ht4YKnHO58ALrUGfIg=";
   };
 
   build-system = [ setuptools ];
