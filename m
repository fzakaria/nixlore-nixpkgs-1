From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/89] python312Packages.rfc8785: 0.1.3 -> 0.1.4
Date: Thu, 26 Sep 2024 17:47:00 +0000
Message-ID: <344699.patch.58920639137e@nixpkgs.nixlore.dev>
In-Reply-To: <344699@nixpkgs.nixlore.dev>
References: <344699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344699/commits/58920639137e765c1dba49719fbf3fcbe7687db5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trailofbits/rfc8785.py/compare/refs/tags/v0.1.3...v0.1.4

Changelog: https://github.com/trailofbits/rfc8785.py/releases/tag/v0.1.4
---
 pkgs/development/python-modules/rfc8785/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rfc8785/default.nix b/pkgs/development/python-modules/rfc8785/default.nix
index c3505ebc460e..e4eb48964d08 100644
--- a/pkgs/development/python-modules/rfc8785/default.nix
+++ b/pkgs/development/python-modules/rfc8785/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "rfc8785";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "trailofbits";
     repo = "rfc8785.py";
     rev = "refs/tags/v${version}";
-    hash = "sha256-hMH//DpxgNoNLZJ8XL8SikcTfj0w0FvlBMfnPCkqzZ4=";
+    hash = "sha256-0Gze3voFXEhf13DuTuBWDbYPmqHXs0FSRn2NprFWoB8=";
   };
 
   build-system = [
