From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaxtyping: 0.2.38 -> 0.3.0
Date: Tue, 18 Mar 2025 17:39:30 +0000
Message-ID: <391024.patch.6623f0fd04bd@nixpkgs.nixlore.dev>
In-Reply-To: <391024@nixpkgs.nixlore.dev>
References: <391024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391024/commits/6623f0fd04bd6462f1a93a15399adab46adf6460
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jaxtyping/compare/refs/tags/v0.2.38...v0.3.0

Changelog: https://github.com/patrick-kidger/jaxtyping/releases/tag/v0.3.0
---
 pkgs/development/python-modules/jaxtyping/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index 35e9c56adc2d..351acbd4e318 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -23,14 +23,14 @@
 let
   self = buildPythonPackage rec {
     pname = "jaxtyping";
-    version = "0.2.38";
+    version = "0.3.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "google";
       repo = "jaxtyping";
       tag = "v${version}";
-      hash = "sha256-AK0c4HCM8ExDBdnQ0y6qSNTHTF5rD6kC+OjiJtW5Mkg=";
+      hash = "sha256-sMJvkqlg7lNtyo7j+eD7aWrds71XwqO2VWDVsO4r4Mk=";
     };
 
     build-system = [ hatchling ];
