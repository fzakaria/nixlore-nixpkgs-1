From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.switchbot-api: 2.2.1 -> 2.3.1
Date: Mon, 13 Jan 2025 08:20:02 +0000
Message-ID: <373385.patch.cd8a8726da5b@nixpkgs.nixlore.dev>
In-Reply-To: <373385@nixpkgs.nixlore.dev>
References: <373385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373385/commits/cd8a8726da5b3dbbd7d2cd717f6922c89b419bf9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SeraphicCorp/py-switchbot-api/compare/refs/tags/v2.2.1...v2.3.1

Changelog: https://github.com/SeraphicCorp/py-switchbot-api/releases/tag/v2.3.1
---
 pkgs/development/python-modules/switchbot-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/switchbot-api/default.nix b/pkgs/development/python-modules/switchbot-api/default.nix
index c628a5b8094c..85f302b3ffeb 100644
--- a/pkgs/development/python-modules/switchbot-api/default.nix
+++ b/pkgs/development/python-modules/switchbot-api/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "switchbot-api";
-  version = "2.2.1";
+  version = "2.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "SeraphicCorp";
     repo = "py-switchbot-api";
     tag = "v${version}";
-    hash = "sha256-jpm01wDVLgGr5SMaevxiYGfv8tVa1ibRtcHkEK3yb58=";
+    hash = "sha256-SVVFz+8LjPOJNjEREkKE4yyrDPE5Gf5qKY3ftsx3SyI=";
   };
 
   build-system = [ poetry-core ];
