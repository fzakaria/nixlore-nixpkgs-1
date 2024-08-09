From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.finetuning-scheduler: 2.3.3 -> 2.4.0
Date: Fri, 09 Aug 2024 10:12:12 +0000
Message-ID: <333415.patch.eff5dec62ab9@nixpkgs.nixlore.dev>
In-Reply-To: <333415@nixpkgs.nixlore.dev>
References: <333415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333415/commits/eff5dec62ab9895346b77818a00f7cc70aea89fe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speediedan/finetuning-scheduler/compare/refs/tags/v2.3.3...v2.4.0

Changelog: https://github.com/speediedan/finetuning-scheduler/blob/refs/tags/v2.4.0/CHANGELOG.md
---
 .../python-modules/finetuning-scheduler/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index d4a2752c8ea3..0ff7318f0bb3 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "finetuning-scheduler";
-  version = "2.3.3";
+  version = "2.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "speediedan";
     repo = "finetuning-scheduler";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Nci+NcfcaZV3NH3MTCyr8PwPdDykJTdq8+CmtngWdiM=";
+    hash = "sha256-uSFGZseSJv519LpaddO6yP6AsIMZutEA0Y7Yr+mEWTQ=";
   };
 
   build-system = [ setuptools ];
