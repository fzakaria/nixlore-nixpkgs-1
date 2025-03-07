From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiosseclient: 0.1.6 -> 0.1.7
Date: Fri, 07 Mar 2025 10:26:15 +0000
Message-ID: <387851.patch.1fe8d8fd87ac@nixpkgs.nixlore.dev>
In-Reply-To: <387851@nixpkgs.nixlore.dev>
References: <387851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387851/commits/1fe8d8fd87acdc77fd97d1238239695b74bffe94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ebraminio/aiosseclient/compare/refs/tags/0.1.6...0.1.7

Changelog: https://github.com/ebraminio/aiosseclient/releases/tag/0.1.7
---
 pkgs/development/python-modules/aiosseclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosseclient/default.nix b/pkgs/development/python-modules/aiosseclient/default.nix
index a4813e465254..743899d52e6e 100644
--- a/pkgs/development/python-modules/aiosseclient/default.nix
+++ b/pkgs/development/python-modules/aiosseclient/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiosseclient";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ebraminio";
     repo = "aiosseclient";
     tag = version;
-    hash = "sha256-jXDZPVkCTVwcz1TCiPRGJZkq2KeqOglAZNY//LmLuNg=";
+    hash = "sha256-Z14Wl/M1FFq9HcLgzhsC/wfqamdwBcqHcOketFg5f+U=";
   };
 
   build-system = [ setuptools ];
