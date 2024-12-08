From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docify: 1.0.0 -> 1.1.0
Date: Sun, 08 Dec 2024 05:44:35 +0000
Message-ID: <363067.patch.bf8e6d88441a@nixpkgs.nixlore.dev>
In-Reply-To: <363067@nixpkgs.nixlore.dev>
References: <363067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363067/commits/bf8e6d88441af29f31a0db95677c956bec3aed33
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AThePeanut4/docify/compare/refs/tags/v1.0.0...v1.1.0

Changelog: https://github.com/AThePeanut4/docify/releases/tag/v1.1.0
---
 pkgs/by-name/do/docify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docify/package.nix b/pkgs/by-name/do/docify/package.nix
index 5d9991752c4c..5207dce0caa8 100644
--- a/pkgs/by-name/do/docify/package.nix
+++ b/pkgs/by-name/do/docify/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "docify";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AThePeanut4";
     repo = "docify";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pt35Kw0kaZsIGTutXPhjdp8czGtWrSUFWMV3NyFQ/NM=";
+    hash = "sha256-pENahqprTf6weP6qi9CyeQPdNOqr9c/q7j6GO9Lq3N4=";
   };
 
   build-system = with python3Packages; [
