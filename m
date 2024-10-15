From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mdformat: 0.7.17 -> 0.7.18
Date: Tue, 15 Oct 2024 15:23:02 +0000
Message-ID: <348809.patch.9a2bd0328a08@nixpkgs.nixlore.dev>
In-Reply-To: <348809@nixpkgs.nixlore.dev>
References: <348809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348809/commits/9a2bd0328a087704c00bf96a4ee4007ecb3b5d67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/executablebooks/mdformat/compare/refs/tags/0.7.17...0.7.18

Changelog: https://github.com/executablebooks/mdformat/blob/0.7.18/docs/users/changelog.md
---
 pkgs/development/python-modules/mdformat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat/default.nix b/pkgs/development/python-modules/mdformat/default.nix
index 28df80388d87..6cfd287304a6 100644
--- a/pkgs/development/python-modules/mdformat/default.nix
+++ b/pkgs/development/python-modules/mdformat/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "mdformat";
-  version = "0.7.17";
+  version = "0.7.18";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "executablebooks";
     repo = "mdformat";
     rev = "refs/tags/${version}";
-    hash = "sha256-umtfbhN6sDR/rFr1LwmJ21Ph9bK1Qq43bmMVzGCPD5s=";
+    hash = "sha256-t2yx8cIq8es3XOc2nbHPKjUUium5+RPZuD8oNWZxVV0=";
   };
 
   nativeBuildInputs = [ setuptools ];
