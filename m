From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.dvc: 3.25.0 -> 3.26.0
Date: Sun, 15 Oct 2023 08:30:55 +0000
Message-ID: <261171.patch.c914912446b5@nixpkgs.nixlore.dev>
In-Reply-To: <261171@nixpkgs.nixlore.dev>
References: <261171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261171/commits/c914912446b5ac0f7b775fd7af5f116ce6a9e5b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/dvc/compare/refs/tags/3.25.0...3.26.0

Changelog: https://github.com/iterative/dvc/releases/tag/3.26.0
---
 pkgs/development/python-modules/dvc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
index d8f3db5fd8de..08d944b66553 100644
--- a/pkgs/development/python-modules/dvc/default.nix
+++ b/pkgs/development/python-modules/dvc/default.nix
@@ -55,14 +55,14 @@
 
 buildPythonPackage rec {
   pname = "dvc";
-  version = "3.25.0";
+  version = "3.26.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "iterative";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-h84j83DPq/bvGSjA/i8fnJmuFfDg3c2dr2OgvC2/46s=";
+    hash = "sha256-IpruRtlWZkkcuF7jpuDPzGM00gJ7y48rMU3mY2NjWV8=";
   };
 
   pythonRelaxDeps = [
