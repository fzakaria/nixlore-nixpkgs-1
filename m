From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymc: 6.4.0 -> 6.5.0
Date: Tue, 08 Dec 2026 09:42:25 +0000
Message-ID: <599144.patch.e40612246ab5@nixpkgs.nixlore.dev>
In-Reply-To: <599144@nixpkgs.nixlore.dev>
References: <599144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599144/commits/e40612246ab5a9728179923ca8421fc38172f1ce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v6.4.0...v6.5.0

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v6.5.0
---
 pkgs/development/python-modules/pymc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index e94665d27b6c..86c374f4db42 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymc";
-  version = "6.4.0";
+  version = "6.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-81/9vKHsuK9MF2MquMxZZsHO7GKCIQpJwrPYyGz6ar0=";
+    hash = "sha256-+4GYI7nQFgRSzE+sqg0E4hr4B1Bqywk7+3YvwRDjRNM=";
   };
 
   build-system = [
