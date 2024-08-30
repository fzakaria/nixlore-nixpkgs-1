From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiokafka: 0.10.0 -> 0.11.0
Date: Fri, 30 Aug 2024 18:44:15 +0000
Message-ID: <338449.patch.cc3e5f3563cc@nixpkgs.nixlore.dev>
In-Reply-To: <338449@nixpkgs.nixlore.dev>
References: <338449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338449/commits/cc3e5f3563cc426aaace52ca68882153296b87f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiokafka/compare/refs/tags/v0.10.0...v0.11.0

Changelog: https://github.com/aio-libs/aiokafka/releases/tag/v0.11.0
---
 pkgs/development/python-modules/aiokafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiokafka/default.nix b/pkgs/development/python-modules/aiokafka/default.nix
index d1d208b5f6d5..6044c069609b 100644
--- a/pkgs/development/python-modules/aiokafka/default.nix
+++ b/pkgs/development/python-modules/aiokafka/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "aiokafka";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "aiokafka";
     rev = "refs/tags/v${version}";
-    hash = "sha256-G9Q77nWUUW+hG/wm9z/S8gea4U1wHZdj7WdK2LsKBos=";
+    hash = "sha256-CeEPRCsf2SFI5J5FuQlCRRtlOPcCtRiGXJUIQOAbyCc=";
   };
 
   build-system = [
