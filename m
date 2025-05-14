From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.ciscoconfparse2: 0.8.7 -> 0.8.9
Date: Wed, 14 May 2025 18:42:31 +0000
Message-ID: <407109.patch.44dae1360ea2@nixpkgs.nixlore.dev>
In-Reply-To: <407109@nixpkgs.nixlore.dev>
References: <407109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407109/commits/44dae1360ea251b2b68c7ccd6ac5bed8a42b4dfb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpenning/ciscoconfparse2/compare/refs/tags/0.8.7...refs/tags/0.8.9

Changelog: https://github.com/mpenning/ciscoconfparse2/blob/0.8.9/CHANGES.md
---
 pkgs/development/python-modules/ciscoconfparse2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ciscoconfparse2/default.nix b/pkgs/development/python-modules/ciscoconfparse2/default.nix
index 99186c91a851..0beee03d1456 100644
--- a/pkgs/development/python-modules/ciscoconfparse2/default.nix
+++ b/pkgs/development/python-modules/ciscoconfparse2/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "ciscoconfparse2";
-  version = "0.8.7";
+  version = "0.8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mpenning";
     repo = "ciscoconfparse2";
     tag = version;
-    hash = "sha256-8LyGta+b18mSWbdwmnOmgbjyHmQi0dehABTXKs0RloI=";
+    hash = "sha256-d5o5x0q9oDICxBPrq2b8Sbkier+mHmZAxhrS6OTnFHM=";
   };
 
   pythonRelaxDeps = [
