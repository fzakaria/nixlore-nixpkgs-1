From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.12.09 -> 2026.12.12
Date: Sat, 12 Dec 2026 12:56:05 +0000
Message-ID: <601332.patch.079cbbbd8706@nixpkgs.nixlore.dev>
In-Reply-To: <601332@nixpkgs.nixlore.dev>
References: <601332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601332/commits/079cbbbd870689efc62f2f93ab8aec7b8bf503f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.09...2026.12.12

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.12
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 3954eb44f04a..517cf45c1c5b 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.09";
+  version = "2026.12.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-yYJd24iEj0eo+6cy+XK4ZVtvJ9No1zMf3CG1j4fIWeA=";
+    hash = "sha256-OWTGMhXdAxpDbterEYeSRMTqHT97p+iUUegkMgzeliM=";
   };
 
   build-system = [ hatchling ];
