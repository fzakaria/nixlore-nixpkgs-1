From: "Philipp Arras" <c@philipp-arras.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nifty8: 8.5.6 -> 8.5.7
Date: Sun, 30 Mar 2025 20:48:57 +0000
Message-ID: <394728.patch.314b75aafafa@nixpkgs.nixlore.dev>
In-Reply-To: <394728@nixpkgs.nixlore.dev>
References: <394728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394728/commits/314b75aafafa04aeee18454f691f65138b1f663d
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.mpcdf.mpg.de/ift/nifty/-/compare/v8.5.6..v8.5.7
Changelog: https://gitlab.mpcdf.mpg.de/ift/nifty/-/blob/v8.5.7/ChangeLog.md
---
 pkgs/development/python-modules/nifty8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index 2ffbde2ed8b2..d97ba353fca6 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "nifty8";
-  version = "8.5.6";
+  version = "8.5.7";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "ift";
     repo = "nifty";
     tag = "v${version}";
-    hash = "sha256-DQPCLRVl/UE1zv7nUZtPJa/sRwmAkHgrcDsxRa/ndX4=";
+    hash = "sha256-5KPmM1UaXnS/ZEsnyFyxvDk4Nc4m6AT5FDgmCG6U6YU=";
   };
 
   # nifty8.re is the jax-backed version of nifty8 (the regular one uses numpy).
