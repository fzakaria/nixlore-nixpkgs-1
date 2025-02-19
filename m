From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiohttp-asyncmdnsresolver: 0.1.0 -> 0.1.1
Date: Wed, 19 Feb 2025 10:19:01 +0000
Message-ID: <383322.patch.565644f2f9e0@nixpkgs.nixlore.dev>
In-Reply-To: <383322@nixpkgs.nixlore.dev>
References: <383322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383322/commits/565644f2f9e0ae233785decf9833cdb6f5629743
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiohttp-asyncmdnsresolver/compare/v0.1.0...v0.1.1

Changelog: https://github.com/aio-libs/aiohttp-asyncmdnsresolver/blob/v0.1.1/CHANGES.rst
---
 .../python-modules/aiohttp-asyncmdnsresolver/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix b/pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix
index 19ae19352c2b..f20c0156768b 100644
--- a/pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix
+++ b/pkgs/development/python-modules/aiohttp-asyncmdnsresolver/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "aiohttp-asyncmdnsresolver";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "aiohttp-asyncmdnsresolver";
     rev = "v${version}";
-    hash = "sha256-z0m8dlzl6mglTOW9BwLbFcRjxcF14yz8+SE8SqjNu+c=";
+    hash = "sha256-gtB5vnlOVeAFACnhR5DIS5p3caZkOXrollXFINl/7hQ=";
   };
 
   build-system = [ setuptools ];
