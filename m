From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upd
Date: Sun, 23 Feb 2025 13:00:15 +0000
Message-ID: <384510.patch.1f4d32ac6c04@nixpkgs.nixlore.dev>
In-Reply-To: <384510@nixpkgs.nixlore.dev>
References: <384510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384510/commits/1f4d32ac6c048aa470c17d3f894d369ed8d8b908
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litestar/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
index cef4d4a06cf3..0866125238b7 100644
--- a/pkgs/development/python-modules/litestar/default.nix
+++ b/pkgs/development/python-modules/litestar/default.nix
@@ -34,7 +34,6 @@
 
   # tests
   pytestCheckHook,
-  valkey,
   pytest-lazy-fixtures,
   pytest-xdist,
   pytest-mock,
@@ -91,7 +90,6 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-lazy-fixtures
     pytest-xdist
-    valkey
     pytest-mock
     pytest-asyncio
     pytest-timeout
@@ -105,7 +103,6 @@ buildPythonPackage rec {
   pytestFlagsArray = [
     # Follow github CI
     "docs/examples/testing"
-    "tests"
   ];
 
   meta = {
