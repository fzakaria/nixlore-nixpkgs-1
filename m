From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.acres: 0.2.0 -> 0.3.0
Date: Wed, 26 Mar 2025 10:34:10 +0000
Message-ID: <393362.patch.f494b3a6f69a@nixpkgs.nixlore.dev>
In-Reply-To: <393362@nixpkgs.nixlore.dev>
References: <393362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393362/commits/f494b3a6f69af948967d2a0cbd87ac0de5a2ddd0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nipreps/acres/compare/refs/tags/0.2.0...0.3.0

Changelog: https://github.com/nipreps/acres/blob/0.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/acres/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/acres/default.nix b/pkgs/development/python-modules/acres/default.nix
index 666299b4dd31..d047470873ef 100644
--- a/pkgs/development/python-modules/acres/default.nix
+++ b/pkgs/development/python-modules/acres/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "acres";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nipreps";
     repo = "acres";
     tag = version;
-    hash = "sha256-DSDTOUNInLMR6C1P4NT+121sU+BYBLw67xRCtKobEaM=";
+    hash = "sha256-/OuQgi/17Pz9q2GX7MZftUJzod7M9Le4CPOROudFDfk=";
   };
 
   build-system = [
