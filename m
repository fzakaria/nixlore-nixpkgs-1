From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sse-starlette: 2.3.3 -> 2.3.4
Date: Tue, 06 May 2025 09:08:41 +0000
Message-ID: <404591.patch.1483a66efa5f@nixpkgs.nixlore.dev>
In-Reply-To: <404591@nixpkgs.nixlore.dev>
References: <404591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404591/commits/1483a66efa5f8bcdb75f8868a9e16f219f8327e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sysid/sse-starlette/compare/refs/tags/v2.3.3...refs/tags/v2.3.4

Changelog: https://github.com/sysid/sse-starlette/blob/v2.3.4/CHANGELOG.md
---
 pkgs/development/python-modules/sse-starlette/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sse-starlette/default.nix b/pkgs/development/python-modules/sse-starlette/default.nix
index 2cea19d5da08..c6e5ffe19094 100644
--- a/pkgs/development/python-modules/sse-starlette/default.nix
+++ b/pkgs/development/python-modules/sse-starlette/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "sse-starlette";
-  version = "2.3.3";
+  version = "2.3.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "sysid";
     repo = "sse-starlette";
     tag = "v${version}";
-    hash = "sha256-dflXjMOFBnQI794iK8o55oFxpuuBP+26suOZzqzLD/Q=";
+    hash = "sha256-d/hll2WkeVqiV+wCt0txfj8SEf4wuvvtTnLaQp8ZQ80=";
   };
 
   build-system = [ setuptools ];
