From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.betterproto: fix tests
Date: Tue, 18 Mar 2025 20:34:13 +0000
Message-ID: <391072.patch.ec741890cd83@nixpkgs.nixlore.dev>
In-Reply-To: <391072@nixpkgs.nixlore.dev>
References: <391072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391072/commits/ec741890cd83e9e1041e9dcc244eab96f6f39438
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/betterproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
index 6eb47812b1df..5dc412400f05 100644
--- a/pkgs/development/python-modules/betterproto/default.nix
+++ b/pkgs/development/python-modules/betterproto/default.nix
@@ -12,7 +12,7 @@
   python,
   pydantic,
   pytest7CheckHook,
-  pytest-asyncio,
+  pytest-asyncio_0_21,
   pytest-mock,
   typing-extensions,
   tomlkit,
@@ -55,7 +55,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     grpcio-tools
     pydantic
-    pytest-asyncio
+    pytest-asyncio_0_21
     pytest-mock
     pytest7CheckHook
     tomlkit
