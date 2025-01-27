From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python313Packages.graphene: unpin pytest7
Date: Mon, 27 Jan 2025 09:03:38 +0000
Message-ID: <377253.patch.83578119da5e@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/83578119da5e5d15d520c64c62405d22286ae9d3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphene/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graphene/default.nix b/pkgs/development/python-modules/graphene/default.nix
index ccda491ae7e6..68e03c415e06 100644
--- a/pkgs/development/python-modules/graphene/default.nix
+++ b/pkgs/development/python-modules/graphene/default.nix
@@ -8,7 +8,7 @@
   pytest-asyncio,
   pytest-benchmark,
   pytest-mock,
-  pytest7CheckHook,
+  pytestCheckHook,
   pythonOlder,
   typing-extensions,
   python-dateutil,
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest7CheckHook
+    pytestCheckHook
     pytest-asyncio
     pytest-benchmark
     pytest-mock
