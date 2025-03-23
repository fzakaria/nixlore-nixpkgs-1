From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ciscoconfparse2: 0.8.6 -> 0.8.7
Date: Sun, 23 Mar 2025 11:12:49 +0000
Message-ID: <392343.patch.702a9593cbf3@nixpkgs.nixlore.dev>
In-Reply-To: <392343@nixpkgs.nixlore.dev>
References: <392343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392343/commits/702a9593cbf365ae19825c3aa96cd038c1c36994
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpenning/ciscoconfparse2/compare/refs/tags/0.8.6...0.8.7

Changelog: https://github.com/mpenning/ciscoconfparse2/blob/0.8.7/CHANGES.md
---
 pkgs/development/python-modules/ciscoconfparse2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ciscoconfparse2/default.nix b/pkgs/development/python-modules/ciscoconfparse2/default.nix
index 799f9f0cc700..99186c91a851 100644
--- a/pkgs/development/python-modules/ciscoconfparse2/default.nix
+++ b/pkgs/development/python-modules/ciscoconfparse2/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "ciscoconfparse2";
-  version = "0.8.6";
+  version = "0.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mpenning";
     repo = "ciscoconfparse2";
     tag = version;
-    hash = "sha256-ICv8H64aVC8Q/rl4lnSmBQ7CsaV3KtlIf/g3WZTJL9s=";
+    hash = "sha256-8LyGta+b18mSWbdwmnOmgbjyHmQi0dehABTXKs0RloI=";
   };
 
   pythonRelaxDeps = [
