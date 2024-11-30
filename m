From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdformat: 0.7.18 -> 0.7.19
Date: Sat, 30 Nov 2024 12:46:58 +0000
Message-ID: <360409.patch.8b3d16a807d9@nixpkgs.nixlore.dev>
In-Reply-To: <360409@nixpkgs.nixlore.dev>
References: <360409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360409/commits/8b3d16a807d9aa63b0ad73d015fe687ae220623e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/executablebooks/mdformat/blob/0.7.19/docs/users/changelog.md
---
 pkgs/development/python-modules/mdformat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mdformat/default.nix b/pkgs/development/python-modules/mdformat/default.nix
index 29f62b9f6893..3998c6e7de4c 100644
--- a/pkgs/development/python-modules/mdformat/default.nix
+++ b/pkgs/development/python-modules/mdformat/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "mdformat";
-  version = "0.7.18";
+  version = "0.7.19";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
