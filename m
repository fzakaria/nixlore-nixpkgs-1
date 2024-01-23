From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.anova-wifi: 0.10.3 -> 0.10.6
Date: Tue, 23 Jan 2024 16:59:44 +0000
Message-ID: <283263.patch.995eb247aefa@nixpkgs.nixlore.dev>
In-Reply-To: <283263@nixpkgs.nixlore.dev>
References: <283263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283263/commits/995eb247aefa184b6d50d6320ef90b202bb86fe6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lash-L/anova_wifi/compare/refs/tags/v0.10.3...v0.10.6

Changelog: https://github.com/Lash-L/anova_wifi/releases/tag/v0.10.6
---
 pkgs/development/python-modules/anova-wifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anova-wifi/default.nix b/pkgs/development/python-modules/anova-wifi/default.nix
index b6f885daf619..3aacbcf91d70 100644
--- a/pkgs/development/python-modules/anova-wifi/default.nix
+++ b/pkgs/development/python-modules/anova-wifi/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "anova-wifi";
-  version = "0.10.3";
+  version = "0.10.6";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "Lash-L";
     repo = "anova_wifi";
     rev = "refs/tags/v${version}";
-    hash = "sha256-tCmvp29KSCkc+g0w0odcB7vGjtDx6evac7XsHEF0syM=";
+    hash = "sha256-kiHJpmBwres7CECV9VZZDvdErEDvF6Y3vaqz0o+TMXU=";
   };
 
   postPatch = ''
