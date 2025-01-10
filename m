From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.python-homewizard-energy: 8.0.0 -> 8.1.0
Date: Fri, 10 Jan 2025 08:16:52 +0000
Message-ID: <372593.patch.180367c55e04@nixpkgs.nixlore.dev>
In-Reply-To: <372593@nixpkgs.nixlore.dev>
References: <372593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372593/commits/180367c55e04747bcd0f667dd249a0d7e6661247
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DCSBL/python-homewizard-energy/compare/refs/tags/v8.0.0...v8.1.0

Changelog: https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.1.0
---
 .../python-modules/python-homewizard-energy/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 8e8539949331..7b57224b3858 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "python-homewizard-energy";
-  version = "8.0.0";
+  version = "8.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "DCSBL";
     repo = "python-homewizard-energy";
     tag = "v${version}";
-    hash = "sha256-E4BJny6vTisNkd+Zqfax9GO8Vn0hjG/yt32kRStBe/k=";
+    hash = "sha256-e1UB9Hegnl4JR1fBQz9/caTeo82LGGQX4qETI0O9OLc=";
   };
 
   postPatch = ''
