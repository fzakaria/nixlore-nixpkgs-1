From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaxopt: 0.8.4 -> 0.8.5
Date: Mon, 14 Apr 2025 18:54:47 +0000
Message-ID: <398640.patch.1308b9c5dcaf@nixpkgs.nixlore.dev>
In-Reply-To: <398640@nixpkgs.nixlore.dev>
References: <398640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398640/commits/1308b9c5dcaf405b20382a48e6e91503152d51e8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jaxopt/compare/refs/tags/jaxopt-v0.8.4...jaxopt-v0.8.5

Changelog: https://github.com/google/jaxopt/releases/tag/jaxopt-v0.8.5
---
 pkgs/development/python-modules/jaxopt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index 90dff56e0cf9..8a71974ec02f 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "jaxopt";
-  version = "0.8.4";
+  version = "0.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "jaxopt";
     tag = "jaxopt-v${version}";
-    hash = "sha256-StuI9Z9wRjuvjsGoQUkcjoKbR6hNkGmOcddUc18yO3I=";
+    hash = "sha256-vPXrs8J81O+27w9P/fEFr7w4xClKb8T0IASD+iNhztQ=";
   };
 
   build-system = [ setuptools ];
