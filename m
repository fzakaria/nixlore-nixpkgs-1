From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiosseclient: 0.1.7 -> 0.1.8
Date: Sun, 09 Mar 2025 21:06:56 +0000
Message-ID: <388530.patch.93d80e6cf951@nixpkgs.nixlore.dev>
In-Reply-To: <388530@nixpkgs.nixlore.dev>
References: <388530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388530/commits/93d80e6cf9519d864c7eb077a4db2f644d60ea26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ebraminio/aiosseclient/compare/refs/tags/0.1.7...0.1.8

Changelog: https://github.com/ebraminio/aiosseclient/releases/tag/0.1.8
---
 pkgs/development/python-modules/aiosseclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosseclient/default.nix b/pkgs/development/python-modules/aiosseclient/default.nix
index 743899d52e6e..600accaa3024 100644
--- a/pkgs/development/python-modules/aiosseclient/default.nix
+++ b/pkgs/development/python-modules/aiosseclient/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiosseclient";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ebraminio";
     repo = "aiosseclient";
     tag = version;
-    hash = "sha256-Z14Wl/M1FFq9HcLgzhsC/wfqamdwBcqHcOketFg5f+U=";
+    hash = "sha256-ynWqRQsCuog8myNleJDdp+omyujmNB1Ys7O6gU2AaUc=";
   };
 
   build-system = [ setuptools ];
