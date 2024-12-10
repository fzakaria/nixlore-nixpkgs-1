From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mizani: 0.13.0 -> 0.13.1
Date: Tue, 10 Dec 2024 17:22:05 +0000
Message-ID: <363988.patch.3e3caa5f733c@nixpkgs.nixlore.dev>
In-Reply-To: <363988@nixpkgs.nixlore.dev>
References: <363988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363988/commits/3e3caa5f733ca395dc58b5c032ec61262c5fd86f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/has2k1/mizani/compare/refs/tags/v0.13.0...v0.13.1

Changelog: https://github.com/has2k1/mizani/releases/tag/v0.13.1
---
 pkgs/development/python-modules/mizani/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 4e985885890a..1bee4a9f29fb 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "mizani";
-  version = "0.13.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = "mizani";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-UzedAhYGgGLOMUyZe3ew4a2gh1UgYHaLsIe9k85rOkg=";
+    tag = "v${version}";
+    hash = "sha256-3eEOkrF3Sn5ZETnxgc5spwHlbJAiDhkJkd5LwMl0QEY=";
   };
 
   build-system = [ setuptools-scm ];
