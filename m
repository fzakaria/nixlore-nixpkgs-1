From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.diagrams: 0.24.2 -> 0.24.4
Date: Sun, 23 Mar 2025 13:15:59 +0000
Message-ID: <392370.patch.3cc37317e3b5@nixpkgs.nixlore.dev>
In-Reply-To: <392370@nixpkgs.nixlore.dev>
References: <392370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392370/commits/3cc37317e3b5e4fabc07aa8d29a263fc1075bd3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mingrammer/diagrams/compare/refs/tags/v0.24.2...v0.24.4

Changelog: https://github.com/mingrammer/diagrams/releases/tag/v0.24.4
---
 pkgs/development/python-modules/diagrams/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
index 0656a8de12a5..42868a730d70 100644
--- a/pkgs/development/python-modules/diagrams/default.nix
+++ b/pkgs/development/python-modules/diagrams/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "diagrams";
-  version = "0.24.2";
+  version = "0.24.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "mingrammer";
     repo = "diagrams";
     tag = "v${version}";
-    hash = "sha256-xdc8qHvLKy5QV/1c87o7H/VhitUhpH/+VgqBHn2a8lg=";
+    hash = "sha256-N4JGrtgLgGUayFR6/xTf3GZEZjtxC/4De3ZCfRZbi6M=";
   };
 
   patches = [
