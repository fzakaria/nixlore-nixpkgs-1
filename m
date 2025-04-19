From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pybotvac: 0.0.26 -> 0.0.27
Date: Sat, 19 Apr 2025 10:39:10 +0000
Message-ID: <400033.patch.160322816309@nixpkgs.nixlore.dev>
In-Reply-To: <400033@nixpkgs.nixlore.dev>
References: <400033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400033/commits/1603228163090350b8c843e5de0746e374cd6f52
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stianaske/pybotvac/releases/tag/v0.0.27
---
 pkgs/development/python-modules/pybotvac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybotvac/default.nix b/pkgs/development/python-modules/pybotvac/default.nix
index d9556fc098c9..e79bcdc48403 100644
--- a/pkgs/development/python-modules/pybotvac/default.nix
+++ b/pkgs/development/python-modules/pybotvac/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pybotvac";
-  version = "0.0.26";
+  version = "0.0.27";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dUYbVDCQU8rKu7y70rdIS1+kXDTysmr7tI1C7HRF5rc=";
+    hash = "sha256-viMklBbC8KAh6cCuWs5nSbBF0BwVkPXV3Z2ydj08d9c=";
   };
 
   postPatch = ''
