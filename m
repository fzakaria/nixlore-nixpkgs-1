From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.ciscoconfparse2: 0.8.9 -> 0.8.17
Date: Wed, 14 May 2025 18:42:32 +0000
Message-ID: <407109.patch.e96e5cfae60a@nixpkgs.nixlore.dev>
In-Reply-To: <407109@nixpkgs.nixlore.dev>
References: <407109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407109/commits/e96e5cfae60aff257a8a155aed5c5adf91b046f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpenning/ciscoconfparse2/compare/refs/tags/0.8.9...refs/tags/0.8.17

Changelog: https://github.com/mpenning/ciscoconfparse2/blob/0.8.17/CHANGES.md
---
 pkgs/development/python-modules/ciscoconfparse2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ciscoconfparse2/default.nix b/pkgs/development/python-modules/ciscoconfparse2/default.nix
index 0beee03d1456..218ca589ae61 100644
--- a/pkgs/development/python-modules/ciscoconfparse2/default.nix
+++ b/pkgs/development/python-modules/ciscoconfparse2/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "ciscoconfparse2";
-  version = "0.8.9";
+  version = "0.8.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mpenning";
     repo = "ciscoconfparse2";
     tag = version;
-    hash = "sha256-d5o5x0q9oDICxBPrq2b8Sbkier+mHmZAxhrS6OTnFHM=";
+    hash = "sha256-G6FR2v/FJE0ySpNXJ9603O16UjSqOkRB2+7xNoLBJAM=";
   };
 
   pythonRelaxDeps = [
