From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.cdcs: 0.2.5 -> 0.2.6
Date: Thu, 26 Jun 2025 09:49:43 +0000
Message-ID: <420178.patch.0b9e21174140@nixpkgs.nixlore.dev>
In-Reply-To: <420178@nixpkgs.nixlore.dev>
References: <420178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420178/commits/0b9e211741402dd083684c3fe1a72abe050bb3ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usnistgov/pycdcs/compare/refs/tags/v0.2.5...refs/tags/v0.2.6

Changelog: https://github.com/usnistgov/pycdcs/releases/tag/v0.2.6
---
 pkgs/development/python-modules/cdcs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cdcs/default.nix b/pkgs/development/python-modules/cdcs/default.nix
index d5cada9d7e29..2db23ae82f9b 100644
--- a/pkgs/development/python-modules/cdcs/default.nix
+++ b/pkgs/development/python-modules/cdcs/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "cdcs";
-  version = "0.2.5";
+  version = "0.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "pycdcs";
     tag = "v${version}";
-    hash = "sha256-u3txoe8ZfofMqhDB1ZhNF0mq9fYgwotRguVUezhDvwk=";
+    hash = "sha256-P6fFL9yqnVbeUNBejnTcFowcf9xZP6XwheHwNUZKKlM=";
   };
 
   build-system = [ setuptools ];
